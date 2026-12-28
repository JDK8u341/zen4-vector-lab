"""VEX vector sign masks vs AVX-512VL k masks. Same nominal byte width, mask and data."""
from machine import *
import wide
def revise(src):
    return (src.replace('size_t bytes=(size_t)kib*1024','size_t bytes=(size_t)kib*2048')
            .replace('p+(soft?512:delta);','p+limit+4096;')
            .replace('soft?(size_t)(p+delta):4095;', '(unsigned)delta;')
            .replace('const int soft=!strncmp(name,"pf",2);',''))
def gen(t,w,d,v):
    step=32 if w=='y'else 16
    fg=t in 'dq'
    s='d'if t in 'ds'else 'q'
    old=('vpmaskmov'+s) if fg else ('vmaskmovp'+('d'if t=='x'else t))
    new='vmovdqu'+('32'if s=='d'else '64') if fg else ('vmovup'+('d'if t=='x'else t))
    mask=w+'mm4';data=w+'mm5'
    prep=['xor eax,eax','kmovw k1,r9d',f'vpmovm2{s} {mask},k1',f'vmovdqu {data},[rcx+64]']
    ins=[]
    for j in range(4):
        base='rdx' if d=='s'else 'rcx'
        r=w+'mm'+str(j);p=f'[{base}+rax+{step*j}]'
        if d=='s':ins.append(f'{old} {p},{mask},{data}' if v=='a'else f'{new} {p}{{k1}},{data}')
        else:ins.append(f'{old} {r},{mask},{p}' if v=='a'else f'{new} {r}{{k1}}{{z}},{p}')
    store=[]if d=='s'else [f'vmovdqu [rdx+{j*step}],{w}mm{j}' for j in range(4)]
    return loop(ins,4*step,prep,(*store,'vzeroupper','ret'))
def params():
    for t in 'dqsx':
        for w in 'xy':
            for d in 'sl':
                # x denotes packed doubles here, to avoid duplicating integer dword.
                yield t,w,d
def name(t,w,d):return 'mv'+t+w+d
def build():
    fs={name(t,w,d)+v:gen(t,w,d,v)for t,w,d in params()for v in 'ab'}
    return kernels('maskmove',fs,patch=revise)
def design(i,j,cpu,rng):
    for t,w,d in params():
        n=(8 if w=='y' else 4)//(1 if t in 'ds' else 2)
        h=name(t,w,d)
        for m in sorted({0,1,(1<<n)-1,0x55&((1<<n)-1),1<<(n-1)}):
            for k in [8,256,4096]:
                if k!=8 and (t!='d' or w!='y' or m not in (0,85,255)):continue
                for pos in ([0,4,28,60] if t=='d' and w=='y'and k==8 else [0]):
                    yield f'{t}{w}{d}_{k}_{m}_{pos}',k,64*((i*23+j*7)%64)+pos,h+'a',m,h+'b',m,'micro',24 if d=='l' else 12
def report(platform):
    rr=summary('maskmove',platform)
    for r in rr:
        code,k,m,pos=r['tag'].split('_')
        r.update(t=code[0],w=code[1],direction=code[2],mask=int(m),pos=int(pos))
        if platform=='wsl':
            for x in 'AB':
                for z in ['ops','cyc','ld','st']:r[x+z+'V']=r[x+z]*(.5 if code[1]=='y'else .25)
    save('result/maskmove-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'maskmove',design,5,seed=970191)
    if 'build'in sys.argv:build()
    else:report(PLAT)
