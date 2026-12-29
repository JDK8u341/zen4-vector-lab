from pathlib import Path
import subprocess as sp, re
Path("bin").mkdir(exist_ok=True)
flags=['clang++','-O3','-std=c++17','-fno-unroll-loops','-mtune=znver4','-D_CRT_SECURE_NO_WARNINGS']
objects=[]
lines=[]
for src in ['ymm','zmm','duel']:
    obj='bin/'+src+'.obj'
    extra=['-mprefer-vector-width=256','-mavx2','-mavx512f','-mavx512vl','-mavx512bw','-mavx512vbmi','-mgfni'] if src=='ymm' else []
    sp.run(flags+extra+['-c',src+'.cpp','-o',obj],check=True)
    objects.append(obj)
    for tool,arg in [('objdump','-Mintel'),('llvm-objdump','--x86-asm-syntax=intel')]:
        asm=sp.check_output([tool,arg,'--no-show-raw-insn','-d',obj]).decode(errors='replace').lower()
        nz=asm.count('zmmword')+len(re.findall(r'\bzmm\d+',asm))
        y,z=[len(re.findall(r'vpternlog[qd]\s+'+reg,asm))for reg in ('ymm','zmm')]
        msg=f'{src} {tool} YMM-ternary {y} ZMM-ternary {z} ZMM-operands {nz}'
        print(msg,flush=True);lines.append(msg)
        assert (src=='zmm' and z>0)or(src=='ymm' and y>0 and nz==0)or(src=='duel' and nz==0)
        if tool=='llvm-objdump':Path('bin/'+src+'.asm').write_text(asm,encoding='utf8')
Path('bin/audit.txt').write_text('\n'.join(lines)+'\n')
sp.run(['clang++',*objects,'-o','bin/duel.exe'],check=True)
for d in (0,1,64):sp.run(['bin/duel.exe','4','check','5162389','0',str(d)],check=True)
