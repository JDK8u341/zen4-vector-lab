"""Stable selection by unsigned threshold. Branching, compaction and mask patterns."""
from machine import *
from ref.events import sets,events
events['st']=0x229
sets['mask']='br brmp ld st'
shapes='urbg'
levels=[0,1,4,8,16,32,64,96,128,192,224,240,252,255,256]
def revise(src):
    return (src.replace('static size_t limit;','static size_t limit;\n#include "filter_data.h"')
      .replace('size_t bytes=(size_t)kib*1024','size_t bytes=(size_t)kib*2048')
      .replace('base+=PADDING;',"""base+=PADDING;
      const char* sh=getenv("ZEN4_SHAPE");mask_fill(base,limit,sh?*sh:'r');""")
      .replace('p+(soft?512:delta);','p+limit+4096;')
      .replace('soft?(size_t)(p+delta):4095;', 'mask_threshold(delta);')
      .replace('const int soft=!strncmp(name,"pf",2);','')
      .replace('    guard=sum;','    if(sum!=passes*(n/4)*delta/256){fprintf(stderr,"bad output count\\n");exit(13);}\n    guard=sum;'))
def generate(w,mode,unroll=4):
    step=32 if w=='y'else 64
    vr=w+'mm'
    pre=['xor eax,eax','mov r10,rdx',f'vpbroadcastd {vr}31,r9d']
    ops=[]
    for j in range(unroll):
        ops += [f'vmovdqu32 {vr}{j},[rcx+rax+{j*step}]',f'vpcmpud k{j+1},{vr}{j},{vr}31,1']
    for j in range(unroll):
        z=f'{vr}{j}';m='{k'+str(j+1)+'}'
        ops+=[f'kmovw r11d,k{j+1}']
        if mode in 'sf':ops+=['test r11d,r11d',f'jz @loop_{j}']
        if mode=='f':
            ops += ['cmp r11d,'+str((1<<(step//4))-1), f'jne @loop_p{j}', f'vmovdqu32 [rdx],{z}',f'add rdx,{step}',f'jmp @loop_{j}', f'@loop_p{j}:']
        if mode=='o':ops+=[f'vpcompressd {vr}4{m}{{z}},{z}',f'vmovdqu32 [rdx],{vr}4']
        else:ops+=[f'vpcompressd [rdx]{m},{z}']
        ops+=['popcnt r11d,r11d','lea rdx,[rdx+r11*4]']
        if mode in 'sf':ops+=[f'@loop_{j}:']
    return loop(ops,step*unroll,pre,('sub rdx,r10','mov rax,rdx','shr rax,2','vzeroupper','ret'))
def build():
    fs={'sel'+w+m:generate(w,m) for w in 'yz'for m in 'nsof'}
    return kernels('filter',fs,patch=revise,flags=('-I.',))
def design(i,j,cpu,rng):
    for k,m in [(16,16),(256,24),(4096,24)]:
        for d in levels:
            for h in ('znys','znyn','znzs','znzo','znzf','ynyo','ynys'):
                if h=='znys':continue
                if k!=256 and (h.startswith('y')or d not in (0,4,16,64,128,240,256)):continue
                if W and (k!=256 or h.startswith('y')):continue
                yield f'{h}_{k}_{d:03}',k,0,'sel'+h[:2],d,'sel'+h[2:],d,'mask',m
def report(platform):
    allrows=[]
    for shape in shapes:
        rr=summary('filter'+shape,platform)
        for r in rr:
            a,k,d=r['tag'].split('_')
            r.update(kind=shape,vs=a,rank=int(d))
            allrows.append(r)
    save('result/filter-detail-'+platform+'.csv',allrows)
    return allrows
if __name__=='__main__':
    if 'run'in sys.argv:
        exe=build()
        for j,shape in enumerate(shapes):
            os.environ['ZEN4_SHAPE']=shape
            run(exe,'filter'+shape,design,5 if W else 4,seed=7283+101*j)
    if 'build'in sys.argv:build()
    else:report(PLAT)
