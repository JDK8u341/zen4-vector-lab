"""Change body length, lead distance, load order and stride independently."""
from machine import *
def make(u,j,after,t,b,s=1):
    ins=[]
    for k in range(u):
        offset=str(s*64*k)
        lead='movzx r11d,BYTE PTR ['+('r10' if k==j and b else 'rdx')+'+rax+'+offset+']'
        main=('movzx r11d,BYTE PTR ' if t=='b' else 'vmovdqa64 zmm0,')+'[rcx+rax+'+offset+']'
        if after:ins.append(main)
        if k==j:ins+=['mov r10,rdx','test rax,r9','cmovz r10,rdx']
        ins.append(lead)
        if not after:ins.append(main)
    return loop(ins,u*s*64)
def conf(n):
    if n=='cadence':
        for u in [1,2,3,4,5,6,7,8,9,10,12,16]:
            for j in range(u):
                for after in range(2):
                    yield u,j,after,'z',1,range(5,13)
    if n=='step':
        for s in [1,2,3,4,5,8]:
            for after in range(2):
                for t in 'bz':
                    for j in (0,2):
                        yield 4,j,after,t,s,sorted(set(range(1,21))|{i*s+k for i in (7,8,9,10)for k in (-1,0,1)})
def tag(u,j,a,t,s):return f'{t}u{u:02}j{j:02}a{a}s{s}'
def build(n):
    funcs={}
    for u,j,a,t,s,d in conf(n):
        for b in (0,1):funcs[tag(u,j,a,t,s)+str(b)]=make(u,j,a,t,b,s)
    exe=kernels(n,funcs)
    bitcheck(exe,[(x,x[:-1]+'1')for x in funcs if x.endswith('0')])
    return exe
def spec(n):
    def design(i,jj,cpu,rng):
        for u,j,a,t,s,ds in conf(n):
            assert not 80640%(u*s)
            h=tag(u,j,a,t,s)
            p=64*((23*i+13*jj+9)%64)
            for d in ds:
                yield h+f'd{d:02}',5040,p,h+'0',d*64,h+'1',d*64,'trace',32
    return design
def report(n,platform):
    v=summary(n,platform)
    for r in v:
        t,u,j,a,s,d=re.fullmatch(r'(.)u(\d+)j(\d+)a(\d)s(\d+)d(\d+)',r['tag']).groups()
        r.update(t=t,u=int(u),j=int(j),a=int(a),s=int(s),d=int(d))
        if platform=='wsl':
            r['dl2']=(r['BallL2']-r['AallL2'])*r['s']
            r['dburst']=(r['Bl2burstL3']-r['Al2burstL3'])*r['s']
    save('result/'+n+'-detail-'+platform+'.csv',v)
    return v
if __name__=='__main__':
    n=sys.argv[1]
    if 'run'in sys.argv:run(build(n),n,spec(n),4)
    report(n,PLAT)
