from pair import *
import filter
def build(tool,merge=False):
    cxx={'gcc':'g++','clang':'clang++'}[tool]
    stem=('merge'if merge else 'select')+tool
    obj='bin/'+stem+'.o'
    flags=['-O3','-std=c++17','-march=znver3','-mavx512f','-mavx512bw','-mavx512vl','-mbmi2','-mpopcnt','-fno-exceptions','-fno-rtti']
    if W and tool=='clang':flags+=['--target=x86_64-w64-windows-gnu','-IC:/D/mingw64/x86_64-w64-mingw32/include']
    cmd(cxx,*flags,'-c','cppmerge.cpp'if merge else 'cppfilter.cpp','-o',obj)
    names=['orig20',*['cfzd'+v for v in ('meztrq' if merge else 'mezt')]]
    path=compile_(stem,extra=(obj,),symbols=names,patch=filter.revise,flags=('-I.',))
    verifier='bin/check'+stem+XT
    cmd('gcc','-std=gnu11','-O2','-fno-tree-vectorize','-I.','-Ibin/'+stem+'_src','-DCHECK_FILTER','verify.c',obj,'-o',verifier)
    cmd(verifier)
    cmd(cxx,*flags,'-c','test_filter.cpp','-o',obj+'.test.o')
    cmd('gcc',obj+'.test.o','-o',verifier)
    cmd(verifier)
    directory=Path('result')/'asm';directory.mkdir(exist_ok=True)
    text=sp.check_output(['objdump','-d','-M','intel','--no-show-raw-insn',obj],text=True)
    version=sp.check_output([cxx,'--version'],text=True).splitlines()[0]
    (directory/(stem+'-'+PLAT+'.txt')).write_bytes((version+'\n'+' '.join(flags)+'\n'+text).encode())
    rows=[]
    for h in names[1:]:
        s=text.split('<'+h+'>:',1)[1].split('\n\n',1)[0]
        ins=[l for l in s.splitlines()if 'vpcompressd'in l]
        stores=sum('['in l for l in ins)
        row=dict(name=h,tool=tool,platform=PLAT,version=version,memory=stores,reg=len(ins)-stores,bzhi=s.count('bzhi'),pext=s.count('pext'))
        if merge:
            operands=[re.findall(r'zmm\d+',line) for line in ins if '['not in line]
            row['same']=sum(len(o)==2 and o[0]==o[1]for o in operands)
            row['zero']=sum('{z}'in line for line in ins)
        rows.append(row)
    save('result/'+stem+'-audit-'+PLAT+'.csv',rows)
    return path
def design(i,j,cpu,rng):
    for k,m in [(16,4),(256,6),(4096,8),(65536,64)]:
        for d in [0,1,16,64,128,240,256]:
            for xy in ['me','ez','et','ee']:
                if k!=256 and d not in (16,128):continue
                if k!=256 and xy not in ('me','ez'):continue
                if W and xy=='ee'and d!=128:continue
                a,b=['cfzd'+v for v in xy]
                yield f'{xy}_{k}_{d:03}',k,0,a,d,b,d,'mask',m
def report(tool,platform):
    return summary('select'+tool,platform)
if __name__=='__main__':
    os.environ['ZEN4_SHAPE']='r'
    for tool in ['gcc','clang']:
        if 'build' in sys.argv:build(tool)
        if 'run'in sys.argv:run(build(tool),'select'+tool,design,4,seed=918972+(tool=='gcc'))
        if 'build'not in sys.argv:report(tool,PLAT)
