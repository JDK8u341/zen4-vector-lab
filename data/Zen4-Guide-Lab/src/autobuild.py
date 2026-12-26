"""Compile plain loops with 12 combinations of compiler/width/numerics.
The runtime stays at the normal target. The generated objects require Zen 4.
"""
import subprocess as sp,re,csv
from pathlib import Path
def build():
    objs=[];doubles=[];entries=[];code=[];matrix=[]
    def run(*args):sp.run(args,check=True)
    for label,cc in [('g','g++'),('c','clang++')]:
        version=sp.check_output([cc,'--version'],text=True).splitlines()[0]
        for width in ('auto','256','512'):
            for mode in ('base','fast'):
                key=f'{label}_{width}_{mode}'
                opts=['-O3','-std=c++17','-march=znver4','-DID='+key]
                if width!='auto':opts+=['-mprefer-vector-width='+width]
                ops=['squares']
                if mode=='fast':opts+=['-ffast-math','-DRELAXED']
                else:ops+=['pop64','bytesum']
                obj=key+'.o'
                run(cc,*opts,'-c','auto_kernels.cpp','-o',obj)
                objs.append(obj)
                doubles.append('D('+key+'_double)')
                asm=sp.check_output(['llvm-objdump','-d','--no-show-raw-insn','--x86-asm-syntax=intel',obj],text=True)
                code.append(version+'\n'+' '.join(opts)+'\n'+asm)
                for op in ops:
                    entries.append(f'AUTO({key}_{op},{op})')
                    body=asm.split('<'+key+'_'+('double'if op=='squares'else op)+'>:')[1].split('\n\n')[0]
                    widths=[len(re.findall(r'\b'+r+r'mm\d+\b',body)) for r in 'xyz']
                    interesting=' '.join(sorted({line.split()[1] for line in body.splitlines() if len(line.split())>=2 and re.search(r'popcnt|madd|vadd|vmul|vpadd|sad',line)}))
                    matrix.append([key,op,*widths,interesting])
    Path('auto_entries.inc').write_text('\n'.join(entries)+'\n',encoding='ascii')
    Path('auto_doubles.inc').write_text('\n'.join(doubles)+'\n',encoding='ascii')
    Path('auto-assembly.txt').write_text('\n'.join(code),encoding='utf-8')
    with open('auto-code.csv','w',newline='')as f:
        w=csv.writer(f)
        w.writerow('method operation xmm_mentions ymm_mentions zmm_mentions instructions'.split())
        w.writerows(matrix)
    # GCC timing driver. Only C-linkage leaf loops cross compiler families on Windows x64.
    run('g++','-std=c++17','-O3','-mxsave','-mtune=znver4','-DAUTO_API','-D_CRT_SECURE_NO_WARNINGS',
        'pairs.cpp','read.S',*objs,'-o','auto.exe','-lpsapi')
    run('g++','-std=c++17','-O3','rounding.cpp',*objs,'-o','rounding.exe')
    with open('rounding.csv','wb')as f:sp.run(['./rounding.exe'],stdout=f,check=True)
    print('Compiled',len(objs),'objects and verified numerical test execution.')
if __name__=='__main__':build()
