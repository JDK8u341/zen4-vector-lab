"""Audit the assembled address replay and the original compiler trace.
For the other experiments the generated read.S is the authoritative source.
Usage after building a GNU assembly binary and C++ adapter:
  python audit.py pairs.exe api-clang.exe
"""
from pathlib import Path
import re,subprocess,sys
def parse(text):
    return [(bytes.fromhex(m[1]),' '.join(m[2].split()))for m in re.finditer(
        r'(?m)^\s*[0-9a-f]+:((?: [0-9a-f]{2})+)\s+([a-z][^\n]*)$',text)]
def obj(file):
    if file.endswith('.asm'):return Path(file).read_text()
    return subprocess.check_output(['llvm-objdump','-d','--x86-asm-syntax=intel',file],encoding='utf-8')
def check(binary,clang=None):
    result=[]
    text=obj(binary)
    if clang:
        s=obj(clang)
        # Trace signature from C++ v1 (actual displacements), independent of label mangling.
        def norm(x):
            x=re.sub(r'0x[0-9a-f]+',lambda m:str(int(m[0],16)),x)
            return ' '.join(x.split()).split('#')[0].strip()
        def listing(x):
            return [norm(re.sub(r'^\s*[0-9a-f]+:\s*(?:[0-9a-f]{2}\s+)*','',l))for l in x.splitlines() if re.match(r'\s*[0-9a-f]+:',l)]
        prog=listing(s)
        ref=[norm(x)for x in Path('clang-loop.txt').read_text().splitlines()]
        def normalize_neg(x):
            return x.replace('18446744073709551360','-256').replace('4294967040','-256')
        found=0
        for i,op in enumerate(prog):
            if op!=ref[0]:continue
            actual=[normalize_neg(x)for x in prog[i:i+len(ref)]]
            if actual==ref:found+=1
            else:
                diff=[(a,b)for a,b in zip(actual,ref)if a!=b]
                if len(diff)<4:result.append('Nearby v1: '+str(diff))
        result.append('Exact v1 loop matches: '+str(found)+' (a different compiler build may differ)')
        if not found:result.append('No exact v1 match. Use the frozen trace for the displacement experiment.')
        # Extract compact groups of four loads from the fixed loop.
        loc=[(i,l)for i,l in enumerate(prog)if re.match(r'vmovupd zmm\d+, zmmword ptr \[rcx\]',l)]
        for i,l in loc:
            w=prog[i:i+13]
            if len([l for l in w if l.startswith('vfmadd')and 'zmm'in l])==4 and any(l.startswith('add rcx, 256') for l in w) and 'dec r8' not in w:
                result.append('Compact ZMM loop:\n'+'\n'.join(w[:12]))
                break
    for pre in ['replay_','loadplay_']:
        base=None
        for key in ['orig','seq','w4','w8','w16','minus','outlier','seq2','orig2']:
            fn=pre+key
            m=re.search('<'+fn+r'>:\s*\n(.*?\bret\b)',text,re.S)
            assert m,fn+' needs symbol table. Use the g++ build for the assembly replay.'
            instructions=parse(m[1])
            encoded=[];disps=[]
            for b,line in instructions:
                if line.startswith('vmovupd'):
                    assert len(b)==7 and b[0]==0x62 and 'rcx +' in line,(b,line)
                    disps.append(b[-1]-64)
                    b=b[:-1]+b'\0'
                encoded.append(b)
            assert sorted(disps)==list(range(32))
            if base is None:base=encoded
            assert base==encoded,fn
            assert instructions[-1][1]=='ret'
            assert sum(line.startswith('vfmadd')for _,line in instructions)==(32 if pre=='replay_'else 0)
            result.append(f'{fn} {sum(map(len,encoded))} bytes. line order '+','.join(map(str,disps)))
    result.append('After masking only the 32 verified disp8 bytes, all 9 function bodies in each family are identical.')
    for pad in range(0,64,8):
        for j in range(4):
            both=[]
            for path in ('free','linked'):
                name=f'link_{path}_{j}_{pad}'
                m=re.search(r'([0-9a-f]+) <'+name+r'>:\s*\n(.*?\bret\b)',text,re.S)
                assert m,name
                prog=parse(m[2])
                cut=next(i for i,(b,line) in enumerate(prog) if line in ['mov r11, rdx'] or line.startswith('movzx r11d'))
                pos=sum(len(b)for b,_ in prog[:cut])
                assert (int(m[1],16)+pos)%64==pad,(name,pos)
                both.append(prog)
            assert len(both[0])==len(both[1])
            diff=[(a,b)for a,b in zip(*both) if a[0]!=b[0]]
            assert len(diff)==1,(name,diff)
            ((code0,x),(code1,y))=diff[0]
            assert x.startswith('movzx r11d, byte ptr') and x.replace('rdx','r11')==y,(name,x,y)
            assert len(code0)==len(code1) and [a^b for a,b in zip(code0,code1)]==[1,0,0,0,1]+[0]*(len(code0)-5)
            result.append(f'link slot {j} entry +{pad:02} only REX.B and SIB base: {code0.hex()} -> {code1.hex()}')
    result.append('All 32 linked/free pairs differ by two bits each (register selector), with loop alignment verified.')
    for op in ('extra','sum','z'):
        for layout in range(2):
            for slot in range(4):
                pair=[];offsets=[]
                for j in [0,1]:
                    name=f'equal_{op}_{layout}_{slot}_{j}'
                    m=re.search(r'([0-9a-f]+) <'+name+r'>:\s*\n(.*?\bret\b)',text,re.S)
                    assert m,name
                    offsets.append(int(m[1],16)%4096)
                    pair.append(parse(m[2]))
                assert offsets[0]==offsets[1]==layout*576
                assert len(pair[0])==len(pair[1])
                diff=[(x,y)for x,y in zip(*pair)if x[0]!=y[0]]
                assert len(diff)==1
                ((b,x),(c,y))=diff[0]
                assert x.replace('rdx','r10')==y and len(b)==len(c)
                assert sum(bin(x^y).count("1")for x,y in zip(b,c))==1
                result.append(f'{op} layout {layout} slot {slot} entry mod 4096 = {offsets[0]}. {b.hex()} -> {c.hex()}')
    result.append('All 24 equal function pairs differ by one bit, matching 4 KiB offsets.')
    for form in ('index','pointer'):
        for slot in range(4):
            for target in ('direct','via'):
                pair=[]
                for choice in ('fixed','moving'):
                    name=f'flag_{form}_{slot}_{choice}_{target}'
                    m=re.search('<'+name+r'>:\s*\n(.*?\bret\b)',text,re.S)
                    assert m,name
                    pair.append(parse(m[1]))
                assert len(pair[0])==len(pair[1])
                diff=[(x,y)for x,y in zip(*pair)if x[0]!=y[0]]
                assert len(diff)==1
                ((b,x),(c,y))=diff[0]
                assert x=='test r8, r9' and y=='test '+('rax' if form=='index'else 'rcx')+', r9'
                assert len(b)==len(c)and sum(bin(i^j).count('1')for i,j in zip(b,c))==(1 if form=='index'else 2)
                result.append(f'flags {form} slot {slot} {target}: {b.hex()} -> {c.hex()}')
    result.append('All 16 TEST pairs differ only in one source register.')
    return '\n'.join(result)
if __name__=='__main__':print(check(*sys.argv[1:]))
