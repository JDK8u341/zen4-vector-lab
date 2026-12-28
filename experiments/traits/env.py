import platform
from pair import *
def take():
    name='bin/readcpu'+XT
    cmd('gcc','cpu.c','-O2','-o',name)
    x=sp.check_output([name]).decode().replace('\r','')
    print(x.strip())
    x+='\nOS: '+platform.system()+' '+platform.release()+' '+platform.version()+'\n'
    x+='Python: '+platform.python_version()+'\n'
    for exe in ['gcc','clang','objdump']:
        x+=sp.check_output([exe,'--version'],text=True).splitlines()[0]+'\n'
    Path('result/env-'+PLAT+'.txt').write_bytes(x.encode())
if __name__=='__main__':take()
