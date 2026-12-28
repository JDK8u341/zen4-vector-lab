"""Use every requested field exactly once. Compare direct vs lookahead vs gated vs prefetch.

One record = 192 bytes. Add the 8 u64 in line 0, plus a byte (m) or 8 u64 (w)
in line 2, to a modular uint64 sum. Skip line 1. Prologue/tail for lookahead.
"""
from machine import *
def name(t,lag,variant):
    return f'rd{t}{lag}{variant}'
def generate(t,lag,v):
    assert 0<=lag<=4
    # rdx=p+128+lag*192. Finish N-4 main records in the unrolled loop.
    # Finish first lag secondary fields up front and last 4-lag at the end.
    def lead(base,off,j,idx=True):
        addr='['+base+('+rax' if idx else '')+'+'+str(off)+']'
        if t=='m':return ['movzx r11d,BYTE PTR '+addr]
        return [f'vpaddq zmm{16+j},zmm{16+j},'+addr]
    def tailadd():return ['add r9,r11'] if t=='m'else []
    def main(j):return [f'vpaddq zmm{j},zmm{j},[rcx+rax+{j*192}]']
    def inc(bound):return ['add rax,768','cmp rax,'+bound]
    pre=['xor eax,eax','xor r9d,r9d','sub r8,768']
    pre += [f'vpxord zmm{i},zmm{i},zmm{i}'for i in [0,1,2,3]+([16,17,18,19]if t=='w'else [])]
    for k in range(lag):pre+=lead('rcx',128+192*k,k,False)+tailadd()
    def body(gate,pf=0):
        z=[]
        for k in range(4):
            if pf:
                z+=[f'prefetcht0 [rcx+rax+{(pf+k)*192}]',f'prefetcht0 [rdx+rax+{(pf+k)*192}]']
            if k==2 and gate in 'ab':z+=['mov r10,rdx','test rax,4095','cmovz r10,rdx']
            z+=lead('r10' if k==2 and gate=='b'else 'rdx',k*192,k)+main(k)+tailadd()
        return z
    # For PF variants only prefetch within complete records. End with short non-PF loop.
    if v.startswith('p'):
        assert not lag
        ahead=int(v[1:]);assert ahead%4==0
        pre+=[f'cmp r8,{ahead*192}','jbe @loop_tail',f'lea r10,[r8-{ahead*192}]',
              '.p2align 7','@loop_pf:',*body('n',ahead),*inc('r10'),'jb @loop_pf','@loop_tail:']
    z=pre+['.p2align 7','@loop:']+body(v)+inc('r8')+['jb @loop']
    for j in range(4):z+=main(j)
    for j in range(4-lag):z+=lead('rdx',192*j,j)+tailadd()
    if t=='w':z += [f'vpaddq zmm{j},zmm{j},zmm{16+j}'for j in range(4)]
    return z+['vpaddq zmm0,zmm0,zmm2','vpaddq zmm1,zmm1,zmm3','vpaddq zmm0,zmm0,zmm1',
        'vextracti64x4 ymm4,zmm0,1','vpaddq ymm0,ymm0,ymm4','vextracti128 xmm4,ymm0,1',
        'vpaddq xmm0,xmm0,xmm4','vpsrldq xmm4,xmm0,8','vpaddq xmm0,xmm0,xmm4',
        'vmovq rax,xmm0','add rax,r9','vzeroupper','ret']
def functions():
    for t in 'mw':
        for lag in range(5):
            for mode in ['n','a','b']+(['p4','p8','p16','p32','p64'] if not lag else []):
                yield name(t,lag,mode),generate(t,lag,mode)
def build():
    fs=dict(functions())
    exe=kernels('record',fs)
    bitcheck(exe,[(x,x[:-1]+'b')for x in fs if x.endswith('a')])
    return exe
def task(t,c):
    return 'rd'+t+c,128+int(c[0])*192
def vs():
    for l in range(5):
        yield str(l)+'a',str(l)+'b'
        yield '0n',str(l)+'b'
        if l:yield '0n',str(l)+'n'
    for pd in [4,8,16,32,64]:yield '0n','0p'+str(pd)
    yield '0n','0n'
def design(i,j,cpu,rng):
    for t in 'mw':
        for a,b in vs():
            for k,m in [(5040,48),(64512,64)]:
                yield f'{t}_{a}_{b}_{k}',k,64*((i*23+j*7)%64),*task(t,a),*task(t,b),'diag',m
def report(platform):
    rr=summary('record',platform)
    for r in rr:
        t,a,b,k=r['tag'].split('_')
        r.update(t=t,x=a,y=b)
        for h in 'AB':
            r[h+'Useful']=r[h+'GBs']*(65 if t=='m' else 128)/192
            if platform=='wsl':
                r[h+'err']=r[h+'ins']*3/expected(r[h],int(k))-1
    save('result/record-detail-'+platform+'.csv',rr)
    return rr
def expected(fn,kib):
    n=kib*16//3
    mode=fn[4:]; t=fn[2]
    # Fixed overhead from scalar setup, vector clear, final 4 records and reductions.
    outer=3+(4 if t=='m'else 8)+(12 if t=='m' else 8+4)+13+9
    inner=(12 if t=='m'else 8)+3
    tot=outer+(inner+(3 if mode in ('a','b')else 0))*(n//4-1)
    if mode.startswith('p') and n>int(mode[1:])+4:tot+=3+8*(n//4-1-int(mode[1:])//4)
    return tot/n
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'record',design,8)
    if 'build'in sys.argv:build()
    else:report(PLAT)
