"""Ablate independent details of register compaction. Reuse the source SIMD reg and
mask, KMOV operand width, operation order, output address form, and unroll.
"""
from filter import *
from ref.events import sets
sets['sch']='ops ld st brmp'
def name(u,flags):return f'sch{u}e{flags:02}'
def gen(u,flags):
    z=['xor eax,eax','vpbroadcastd zmm31,r9d','xor r9d,r9d'if flags&16 else 'mov r9,rdx']
    x=[]
    for j in range(u):
        src=f'zmm{j}'
        dst=src if flags&1 else 'zmm4'
        h=f'k{j+1}'
        k=h if flags&2 else 'k5'
        p='r10d';c='r11d'
        x+=[f'vmovdqu32 {src},[rcx+rax+{64*j}]',f'vpcmpud {h},{src},zmm31,1',f'kmovw r11d,{h}',f'vpcompressd {dst}{{{h}}}{{z}},{src}']
        if flags&8:
            x+=['popcnt r10d,r11d','pext r11d,r11d,r11d'];p,c=c,p
        else:x+=['pext r10d,r11d,r11d','popcnt r11d,r11d']
        x+=[('kmovd 'if flags&4 else 'kmovw ')+k+','+p]
        addr='[rdx+r9*4]' if flags&16 else '[r9]'
        x += [f'vmovdqu32 {addr}{{{k}}},{dst}', f'add r9,{c[:-1]}'if flags&16 else f'lea r9,[r9+{c[:-1]}*4]']
    end=([]if flags&16 else ['sub r9,rdx','shr r9,2'])+['mov rax,r9','vzeroupper','ret']
    return loop(x,u*64,z,end)
def build():
    fs={name(u,f):gen(u,f)for f in range(32)for u in [1,2,4]}
    return kernels('schedule',fs,patch=revise,flags=('-I.',))
def design(i,j,cpu,rng):
    for u in (1,2,4):
        for f in range(32):
            yield f'{u}_{f:02}',256,0,name(1,16),128,name(u,f),128,'sch',48
def report(plat):
    v=summary('schedule',plat)
    for r in v:
        u,f=map(int,r['tag'].split('_'))
        r.update(u=u,flags=f)
    save('result/schedule-detail-'+plat+'.csv',v)
    data=[]
    for (u,),r in sorted(grouped(v,'u').items()):
        k='Bcyc' if plat=='wsl'else 'BGBs'
        vals={a['flags']:a[k]for a in r}
        for j,n in enumerate(['sameDst','sameK','kmovd','popFirst','index']):
            cmp=[(vals[f]/vals[f^(1<<j)])**(1 if plat=='wsl'else -1) for f in vals if not f&(1<<j)]
            data.append(dict(u=u,feature=n,min=min(cmp),median=M(cmp),max=max(cmp),wins=sum(v>1 for v in cmp)))
        print(plat,u,'best',sorted(vals.items(),key=lambda a:a[1],reverse=plat!='wsl')[:2], 'effect',*[round(x['median'],3)for x in data[-5:]])
    save('result/schedule-effect-'+plat+'.csv',data)
    return v
if __name__=='__main__':
    if 'run'in sys.argv:
        os.environ['ZEN4_SHAPE']='r'
        run(build(),'schedule',design,6,seed=127733)
    if 'build'in sys.argv:build()
    else:report(PLAT)
