"""Compile and exercise the public example on this machine with both compilers."""
import subprocess as sp,sys
from pathlib import Path
def test(compilers):
    reports=[]
    for cc in compilers:
        reports.append(sp.check_output([cc,'--version'],text=True).splitlines()[0])
        for src in ('examples','boundary'):
            for flag in ([],['-DZ4GUIDE_TEST_SCALAR']):
                exe='check-header.exe'
                cmd=[cc,'-std=c++17','-O3','-Wall','-Wextra',*flag,src+'.cpp','-o',exe]
                sp.run(cmd,check=True)
                msg=sp.check_output(['./'+exe],text=True).strip()
                reports+=[' '.join(cmd),msg]
                print(src,cc,flag,msg.splitlines()[-1],flush=True)
    Path('header-tests.txt').write_text('\n'.join(reports)+'\n',encoding='utf-8')
if __name__=='__main__':test(sys.argv[1:]or['g++','clang++'])
