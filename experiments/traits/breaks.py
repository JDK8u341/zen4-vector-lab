"""Vary only the previous writer of the destination of a zero-masked COMPRESS."""
from filter import *
from ref.events import sets
sets['sch']='ops ld st brmp'
def fn(u,v,t):return f'dep{u}e{v}{t}'
def generate(u,v,flip):
    # The source is always a fresh load. Use low or high register numbers.
    out=4 if not flip else 20
    pre=['xor eax,eax','vpbroadcastd zmm31,r9d','mov r9,rdx',f'vpxord zmm{out},zmm{out},zmm{out}']
    ins=[]
    for j in range(u):
        src=j+(16 if flip else 0)
        target=src if v=='same'else (24+j if v=='ring'else out)
        reg='zmm'+str(target)
        k=f'k{j+1}'
        ins += [f'vmovdqu32 zmm{src},[rcx+rax+{j*64}]',f'vpcmpud {k},zmm{src},zmm31,1',f'kmovw r11d,{k}']
        if v[:-1]in ('copy','zero','set','add','true'):
            dead=out+(1-int(v[-1]))
            ins += [dict(copy=f'vmovdqa32 zmm{dead},zmm31',zero=f'vpxord zmm{dead},zmm31,zmm31',
                         set=f'vpbroadcastd zmm{dead},r8d',add=f'vpaddd zmm{dead},zmm31,zmm31',
                         true=f'vpaddd zmm{dead},zmm{out},zmm31')[v[:-1]]]
        ins += [f'vpcompressd {reg}{{{k}}}{{z}},zmm{src}','pext r10d,r11d,r11d','popcnt r11d,r11d',
                'kmovw k5,r10d',f'vmovdqu32 [r9]{{k5}},{reg}','lea r9,[r9+r11*4]']
    return loop(ins,u*64,pre,('mov rax,r9','sub rax,rdx','shr rax,2','vzeroupper','ret'))
def pairs(u):
    yield 'reuse','same'
    if u>1:yield 'reuse','ring'
    for op in ('copy','zero','set','add','true'):
        yield op+'0',op+'1'
        if op!='true':yield 'reuse',op+'1'
def build():
    funcs={};bits=[]
    for u in [1,4]:
        for t in (0,1):
            for x,y in pairs(u):
                for v in (x,y):
                    funcs[fn(u,v,t)]=generate(u,v,t)
                if u==1 and x.endswith('0'):bits.append((fn(u,x,t),fn(u,y,t)))
    exe=kernels('breaks',funcs,patch=revise,flags=('-I.',))
    bitcheck(exe,bits)
    return exe
def design(i,j,cpu,rng):
    for u in [1,4]:
        for t in (0,1):
            for x,y in pairs(u):
                for d in [0,16,128,256]:
                    if d!=128 and (t or u!=1 or x=='reuse'and y!='same'):continue
                    yield f'{u}_{t}_{x}_{y}_{d}',256,0,fn(u,x,t),d,fn(u,y,t),d,'sch',48
def report(plat):
    rr=summary('breaks',plat)
    for x in rr:
        u,t,a,b,d=x['tag'].split('_')
        x.update(u=int(u),high=int(t),aa=a,bb=b,rank=int(d))
    save('result/breaks-detail-'+plat+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'run'in sys.argv:
        os.environ['ZEN4_SHAPE']='r'
        run(build(),'breaks',design,6,seed=599333)
    if 'build'in sys.argv:build()
    else:report(PLAT)
