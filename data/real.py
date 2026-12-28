"""Stable u32 filter on identical values, order and exact prefix contract."""
from pair import *
import filter
def build(tool,tests=True,fair=False,bridge=False):
    cxx={'gcc':'g++','clang':'clang++'}[tool]
    stem=('bridge' if bridge else 'fair'if fair else 'real')+tool
    source='bridge.cpp' if bridge else 'fair.cpp' if fair else 'real.cpp'
    flags=['-O3','-std=c++17','-march=znver3','-fno-exceptions','-fno-rtti']
    if W and tool=='clang':flags+=['--target=x86_64-w64-windows-gnu','-IC:/D/mingw64/x86_64-w64-mingw32/include']
    legacy=['-DLEGACY','-mno-avx512f']
    features=['-mavx512f','-mavx512bw','-mavx512vl','-mavx512vbmi2','-mbmi2','-mpopcnt']
    obj=['bin/'+stem+str(i)+'.o'for i in range(2)]
    cmd(cxx,*flags,*legacy,'-c',source,'-o',obj[0])
    cmd(cxx,*flags,*features,'-c',source,'-o',obj[1])
    names=['orig20','selif','selav','selhw','selop','selbr']
    if bridge:names+=['selnk']
    if fair:names+=['selto','selts','selbu','selso','selvl']
    if bridge:
        from bridge import patch
        path=compile_(stem,extra=tuple(obj),symbols=names,patch=patch,flags=('-I.','-DOTHER_SEEDS'))
    else:path=compile_(stem,extra=tuple(obj),symbols=names,patch=filter.revise,flags=('-I.',))
    if tests:
        verifier='bin/check'+stem+XT
        cmd('gcc','-std=gnu11','-O2','-fno-tree-vectorize','-I.','-Ibin/'+stem+'_src','-DCHECK_FILTER','verify.c',*obj,'-o',verifier)
        cmd(verifier)
        cmd(cxx,*flags,*(legacy if fair else features),'-c','test_avx2.cpp' if fair else 'test_select.cpp','-o',obj[0]+'.test.o')
        cmd('gcc',obj[0]+'.test.o','-o',verifier)
        cmd(verifier)
    dest=Path('result')/'asm';dest.mkdir(exist_ok=True)
    code=sp.check_output(['objdump','-d','-M','intel','--no-show-raw-insn',*obj],text=True)
    ver=sp.check_output([cxx,'--version'],text=True).splitlines()[0]
    (dest/(stem+'-'+PLAT+'.txt')).write_bytes((ver+'\n'+' '.join(flags)+'\nlegacy: '+' '.join(legacy)+'\nwide: '+' '.join(features)+'\n'+code).encode())
    for h in names[1:]:
        s=code.split('<'+h+'>:',1)[1].split('\n\n')[0]
        if h in ('selav','selif'):assert 'zmm'not in s
        if h=='selav':assert 'vpermd' in s or 'vpermps'in s
        if h=='selop':assert 'vpcompressd' in s
    return path
def design(shape):
    def rows(i,j,cpu,rng):
        for k in ([16,256,4096,65536]if shape=='r'else [256,4096]):
            levels=([0,1,16,64,128,240,256] if shape=='r'else [16,128,240])if k==256 else [128]
            for d in levels:
                for ref in ['if','av','hw','br','op']:
                    if ref=='op'and (d!=128 or k!=256):continue
                    if shape!='r' and ref=='hw' and d!=128:continue
                    if ref=='br'and k==65536:continue
                    mb=max(k//1024,8 if ref in ('hw','if') else 32)
                    yield f'{ref}_{k}_{d:03}',k,0,'sel'+ref,d,'selop',d,'mask',mb
    return rows
def report(tool,platform):
    details=[]
    for s in 'rubg':
        for r in summary('real'+tool+s,platform):
            a,k,d=r['tag'].split('_')
            r.update(shape=s,against=a,rank=int(d),compiler=tool)
            details.append(r)
    save('result/real'+tool+'-detail-'+platform+'.csv',details)
    return details
if __name__=='__main__':
    for tool in ['gcc','clang']:
        if 'build'in sys.argv:build(tool)
        if 'run'in sys.argv:
            exe=build(tool)
            for s in 'rubg':
                os.environ['ZEN4_SHAPE']=s
                run(exe,'real'+tool+s,design(s),4,seed=581901+ord(s)*100+(tool=='gcc'))
        if 'build'not in sys.argv:report(tool,PLAT)
