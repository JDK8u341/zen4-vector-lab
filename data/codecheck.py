"""Check executable code sections against the exact benchmark images used for timings."""
from pathlib import Path
import hashlib,struct,sys
def sections(file):
    b=Path(file).read_bytes()
    pos=struct.unpack_from('<I',b,60)[0]
    assert b[pos:pos+4]==b'PE\0\0'
    count=struct.unpack_from('<H',b,pos+6)[0]
    table=pos+24+struct.unpack_from('<H',b,pos+20)[0]
    out={}
    for n in range(count):
        k=table+n*40
        name=b[k:k+8].split(b'\0')[0].decode('ascii')
        size,loc=struct.unpack_from('<II',b,k+16)
        out[name]=hashlib.sha256(b[loc:loc+size]).hexdigest()
    return out
def verify(original,rebuilt):
    a=sections(original)
    b=sections(rebuilt)
    print(Path(original).name,Path(rebuilt).name)
    print('Original .text',a['.text'])
    print('Rebuilt  .text',b['.text'])
    if a['.text']!=b['.text']:raise ValueError('different program code')
    print('PE .text identical. Other changed sections',sorted(k for k,u in a.items() if b.get(k)!=u))
if __name__=='__main__':verify(*sys.argv[1:3])
