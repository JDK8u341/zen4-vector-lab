"""Inspect and benchmark unmodified C++ intrinsics with GCC and Clang."""
from pair import *
import pack
def build(tool):
    cxx={'gcc':'g++','clang':'clang++'}[tool]
    stem='cpp'+tool
    obj='bin/'+stem+'.o'
    flags=['-O3','-std=c++17','-march=znver3','-mavx512f','-mavx512bw','-mavx512vl','-mavx512vpopcntdq','-fno-exceptions','-fno-rtti']
    if W and tool=='clang':flags+=['--target=x86_64-w64-windows-gnu','-IC:/D/mingw64/x86_64-w64-mingw32/include']
    cmd(cxx,*flags,'-c','cpppack.cpp','-o',obj)
    names=['orig20',*['cpz'+f+m for f in 'pt' for m in 'rvi']]
    path=compile_(stem,extra=(obj,),symbols=names,patch=pack.revise)
    verifier='bin/check'+stem+XT
    cmd('gcc','-std=gnu11','-O2','-fno-tree-vectorize','-Ibin/'+stem+'_src','-DCHECK_PACK','verify.c',obj,'-o',verifier)
    cmd(verifier)
    directory=Path('result')/'asm';directory.mkdir(exist_ok=True)
    text=sp.check_output(['objdump','-d','-M','intel','--no-show-raw-insn',obj],text=True)
    version=sp.check_output([cxx,'--version'],text=True).splitlines()[0]
    (directory/(stem+'-'+PLAT+'.txt')).write_bytes((version+'\n'+' '.join(flags)+'\n'+text).encode())
    rows=[]
    for h in names[1:]:
        s=text.split('<'+h+'>:',1)[1].split('\n\n',1)[0]
        ins=re.findall(r':\s+(vpsllvd|vpslld|vpsrld|vpopcntd|vpbroadcastd)\s+([^\n]+)',s)
        fields=['lane'if op=='vpsllvd'else 'shared'if 'xmm'in args else 'imm'for op,args in ins if op.startswith('vpsll')]
        rows.append(dict(name=h,tool=tool,platform=PLAT,version=version,shared=fields.count('shared'),broadcast=fields.count('lane'),imm=fields.count('imm'),shifts=len(fields),srld=s.count('vpsrld'),pop=s.count('vpopcntd')))
    save('result/'+stem+'-audit-'+PLAT+'.csv',rows)
    return path
def design(i,j,cpu,rng):
    for f in 'pt':
        for k,m in ((4,48),(12,48),(20,48),(24,48),(32,48),(64,48),(256,48),(4096,48)):
            for xy in ['rv','ri','vi','rr']:
                a,b=['cpz'+f+v for v in xy]
                gap=64*(1+(i*17+j*11)%61)
                yield f'{f}_{xy}_{k}',k,64*((i*27+j*9)%64),a,gap,b,gap,'check',m
def report(tool,platform):
    return summary('cpp'+tool,platform)
if __name__=='__main__':
    for tool in ['gcc','clang']:
        if 'build' in sys.argv:build(tool)
        if 'run'in sys.argv:run(build(tool),'cpp'+tool,design,10,seed=91772+(tool=='gcc'))
        if 'build'not in sys.argv:report(tool,PLAT)
