"""Small x86-64 code generator. Win64 call ABI on both hosts."""
from pair import *
def emit(n,body,align=12):
    return f'''
.p2align {align}
.globl {n}
#ifdef _WIN32
.def {n}; .scl 2; .type 32; .endef
#else
.type {n},@function
#endif
{n}:
    '''+'\n    '.join(body).replace('@loop','.L'+n)+f'''
#ifndef _WIN32
.size {n},.-{n}
#endif
'''
def loop(ins,step,prep=('xor eax,eax','mov r9d,4095'),end=('vzeroupper','ret')):
    return [*prep,'.p2align 6','@loop:',*ins,'add rax,'+str(step),'cmp rax,r8','jb @loop',*end]
def kernels(stem,funcs,**kwargs):
    tab={'orig20':loop(['vmovdqu64 zmm0,[rcx+rax]'],64),**funcs}
    src=Path('bin')/(stem+'.S')
    src.write_bytes(('.intel_syntax noprefix\n.text\n'+''.join(emit(n,f) for n,f in tab.items())+
              '\n#ifndef _WIN32\n.section .note.GNU-stack,"",@progbits\n#endif\n').encode())
    return compile_(stem,extra=(src,),symbols=tab,**kwargs)
def extract(path,syms):
    # Includes NOP padding before the loop. Stop at RET to ignore trailing fill.
    raw=sp.check_output(['objdump','-d','-M','intel','--insn-width=20',str(path)],text=True)
    result={}; start={}; key=None
    for line in raw.splitlines():
        m=re.match(r'^\s*([a-f0-9]+) <([^>]+)>:',line)
        if m:
            key=m[2] if m[2] in syms else None
            if key:start[key]=int(m[1],16);result[key]=bytearray()
        elif key:
            k=line.strip().split('\t')
            if len(k)>=3:
                result[key]+=bytes.fromhex(k[1])
                if k[2].startswith('ret'):key=None
    assert set(result)==set(syms),set(syms)-set(result)
    return result,start
def bitcheck(path,pairs):
    pairs=list(pairs)
    raw,start=extract(path,{n for p in pairs for n in p})
    out=[]
    for a,b in pairs:
        assert start[a]%4096==start[b]%4096
        assert len(raw[a])==len(raw[b])
        delta=[(i,x,y)for i,(x,y)in enumerate(zip(raw[a],raw[b]))if x!=y]
        assert len(delta)==1 and (delta[0][1]^delta[0][2]).bit_count()==1,(a,b,delta)
        i,x,y=delta[0]
        out.append(dict(A=a,B=b,bytes=len(raw[a]),offset=i,old=hex(x),new=hex(y),bits=(x^y).bit_count()))
    save('result/'+path.stem+'-bits-'+PLAT+'.csv',out)
