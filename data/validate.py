from pair import *
import importlib
def test(n,build=True):
    if build:importlib.import_module(n).build()
    out=Path('bin')/('verify_'+n+XT)
    dest=Path('bin')/(n+'_src')
    cmd('gcc','-std=gnu11','-O2','-fno-tree-vectorize','-Wall','-Wextra','-I.', '-I'+str(dest),'-DCHECK_'+('MIX' if n in ('blend','forms')else n.upper()),'verify.c',Path('bin')/(n+'.S'),'-o',out)
    print(n,PLAT,flush=True)
    cmd(out)
if __name__=='__main__':
    for n in (sys.argv[1:] or ['blend','forms','pack']):test(n)
