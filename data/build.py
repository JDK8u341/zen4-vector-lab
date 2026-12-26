"""Build only inside the unpacked experiment directory. Never installs anything."""
from pathlib import Path
import os,sys,argparse,shutil,subprocess as sp
def main():
    p=argparse.ArgumentParser()
    p.add_argument('compiler',choices=['clang','gcc'])
    p.add_argument('--full',action='store_true',help='also build and run independent guard/board checks and example')
    p.add_argument('--cpu',type=int,help='run the short benchmark afterwards')
    p.add_argument('--max',action='store_true',help='use the Max implementation with an optional tiled path')
    options=p.parse_args()
    suffix='_max' if options.max else ''
    compiler=shutil.which('clang++' if options.compiler=='clang' else 'g++')
    if not compiler:sys.exit('C++ compiler not found')
    os.chdir(Path(__file__).resolve().parent)
    flags=['-std=c++17','-O3','-mtune=znver4','-fno-unroll-loops','-D_CRT_SECURE_NO_WARNINGS','-Wall','-Wextra']
    if not os.name=='nt':flags.remove('-mtune=znver4')
    def compile1(src,name):
        path=Path(name+'-'+options.compiler+('.exe'if os.name=='nt'else '')).resolve()
        print('Building',path.name,flush=True)
        sp.run([compiler,*flags,src+'.cpp','-o',str(path)],check=True)
        return path
    if options.full:
        for name in ('verify','example'):
            sp.run([str(compile1(name+suffix,name+suffix))],check=True)
    exe=compile1('bench'+suffix,'life'+suffix)
    if options.cpu is not None:sp.run([str(exe),str(options.cpu)],check=True)
if __name__=='__main__':main()
