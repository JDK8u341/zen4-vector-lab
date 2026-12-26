"""Standalone byte-sum A/B runs. Each toolchain compiles its own executable."""
import subprocess as sp,sys
from pathlib import Path
def build(label):
    cc={'g':'g++','c':'clang++'}[label]
    def run(*args):sp.run([cc,'-O3','-std=c++17',*args],check=True)
    obj=label+'_auto_base.o'
    run('-march=znver4','-DID='+label+'_auto_base','-c','auto_kernels.cpp','-o',obj)
    other=label+'_sum.o'
    run('-DID='+label,'-c','sum_wrapper.cpp','-o',other)
    Path('auto_entries.inc').write_text(''.join(f'AUTO({label}_{f},bytesum)\n'for f in ('sumy','sumz','auto_base_bytesum')),encoding='ascii')
    with open(label+'-sum-assembly.txt','w',encoding='utf-8')as f:
        for file in (obj,other):
            f.write(sp.check_output(['llvm-objdump','-d','--no-show-raw-insn','--x86-asm-syntax=intel',file],text=True))
    run('-DAUTO_API','-mxsave','-mtune=znver4','-D_CRT_SECURE_NO_WARNINGS','pairs.cpp','read.S',obj,other,'-lpsapi','-o','byte'+label+'.exe')
if __name__=='__main__':
    for label in sys.argv[1:] or ['g','c']:build(label)
