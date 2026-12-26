"""Extract only steady-state compiled loops, avoiding startup and remainder loops."""
from pathlib import Path
import re,json,sys
def kernels(path):
    ins=[]
    for line in Path(path).read_text(errors='ignore').splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s*((?:[0-9a-f]{2}\s+)+)\s*(\S.*)$',line)
        if not m:continue
        ins.append((int(m[1],16),bytes.fromhex(m[2]),m[3]))
    addr={a:j for j,(a,_,_) in enumerate(ins)}
    sections=[]
    for j,(a,_,op) in enumerate(ins):
        t=re.match(r'j(?:b|ne|a|nz|l|ae)\s+(?:0x)?([0-9a-f]+)',op)
        if not t:continue
        x=addr.get(int(t[1],16),-1)
        if x<0 or x>=j or j-x>230:continue
        span=ins[x:j+1]
        sad=sum(o.startswith('vpsadbw')and 'zmm' in o for _,_,o in span)
        ld=sum(o.startswith('movzx') and 'BYTE PTR' in o for _,_,o in span)
        if sad>=4 and ld>=4:
            data=[(a-span[0][0],b.hex(' '),op) for a,b,op in span]
            sections.append((sad,ld,len(span),data))
    if not sections:raise ValueError(path)
    return sorted(sections,key=lambda x:-x[0])
if __name__=='__main__':
    cfg={}
    for tag in ['app-cg','app-cc','app-cgu','app-ccu','transfer-gcc','transfer-clang']:
        s=kernels(tag+'.asm')
        print(tag,[(a,b,c)for a,b,c,_ in s])
        a,b,c,d=s[0]
        if tag.startswith('app-'):
            assert a==b
            cfg[tag[4:]]=c/a
        with open(tag+'-loop.txt','w')as f:
            for rel,bs,op in d:f.write(f' +{rel:04x}  {bs:<32s} {op}\n')
    Path('compiled_ip.py').write_text('perline='+repr(cfg)+'\n')
    print(cfg)
