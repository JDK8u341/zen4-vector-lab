"""Verify archived bytes and each pair in the new Windows and Linux builds."""
from pathlib import Path
import hashlib,re,sys,json,subprocess as sp
def parse(t):
    out={};current=None
    for l in t.splitlines():
        m=re.match(r'^\s*([0-9a-f]+) <(\w+)>:',l)
        if m:
            current=m[2]
            out[current]=[]
        elif current:
            m=re.match(r'^\s*([0-9a-f]+):\s*((?:[0-9a-f]{2}\s+)+)\s*(\S.*)$',l)
            if m:
                out[current].append((int(m[1],16),bytes.fromhex(m[2]),m[3]))
                if m[3].startswith('ret'):current=None
    return out
def raw(x):return b''.join(i[1] for i in x)
def delta(a,b):
    assert len(a)==len(b)
    return [(k,x,y)for k,(x,y) in enumerate(zip(a,b))if x!=y]
def extract(asm):
    return parse(Path(asm).read_text(encoding='utf-8-sig',errors='ignore'))
def run(win,lin,ref):
    a,b,c=map(extract,(win,lin,ref))
    archived={}
    for v,l in [('orig',0),('alt',1)]:
        for j in range(4):
            for i in range(2):
                n=v+str(j)+str(i)
                old=c[f'equal_extra_{l}_{j}_{i}']
                assert raw(a[n])==raw(old) and raw(a[n])[64:]==raw(b[n])[64:],n
                archived[n]=hashlib.sha256(raw(old)).hexdigest()
    ns=re.findall(r'K\((\w+)\)',Path('loops.inc').read_text())
    info={}
    for n in ns:
        z=a[n];assert len(raw(z))==len(raw(b[n])),n
        assert z[-1][2].startswith('ret')
        branches=[i for i,(_,_,t)in enumerate(z)if t.startswith(('jb ','jnae '))]
        if not branches:continue
        j=branches[-1]
        dst=int(z[j][2].split()[1],16)
        start=next(i for i,x in enumerate(z)if x[0]==dst)
        off=dst-z[0][0]
        assert raw(z)[off:]==raw(b[n])[off:],n
        info[n]=dict(identical_padding=raw(z)==raw(b[n]),bytes=len(raw(z)),loop_offset=off,instructions=j-start+1,outer=len(z)-(j-start+1),
                     sha256=hashlib.sha256(raw(z)).hexdigest(),archived=n in archived)
        if re.fullmatch('((orig|alt|reverse|steady|or0|mov|imul|t0|t1)|(edge[a-z]+)|(delay[a-z]+[0-9]*))[0123]0',n):
            diff=delta(raw(z),raw(a[n[:-1]+'1']))
            assert len(diff)==1 and diff[0][1:]==(0x44,0x45)
            info[n]['single_bit_at']=diff[0][0]
    Path('sizes.py').write_text('inst='+str({k:v['instructions'] for k,v in info.items()})+'\nouter='+str({k:v['outer'] for k,v in info.items()})+'\n')
    Path('audit.json').write_text(json.dumps(info,indent=1))
    with open('disassembly.txt','w')as f:
        for n in ns:
            z=a[n];f.write(n+'\n')
            for addr,bs,ins in z:f.write(f' +{addr-z[0][0]:03x}  {bs.hex(" "):<36s} {ins}\n')
    print('verified',len(ns),'cross-target loop bodies;',len(archived),'archived;',sum('single_bit_at'in x for x in info.values()),'one-bit pairs')
    print(info['orig20'])
if __name__=='__main__':run(*sys.argv[1:4])
