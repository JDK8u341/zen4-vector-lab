"""Independent fixed-function ELF modules. Standard loader, no code patching.
A and B have the same exported symbol, layout and source text except for an operand.
Use the normal dynamic loader. Verify address reuse from actual measurements.
"""
from pathlib import Path
import subprocess as sp
from audit import parse,raw,delta
import json
import os
def compile_pairs():
    d=Path('place')
    d.mkdir(exist_ok=True)
    src=Path('loops.S').read_text()
    results={}
    for v in ['orig','reverse','steady','mov','or0','imul']:
        blobs=[]
        for bit in [0,1]:
            n=f'{v}2{bit}'
            body=src.split('\n'+n+':\n',1)[1].split('    ret\n',1)[0]+'    ret\n'
            body=body.replace('.L'+n,'.Ltarget')
            pad=('    nop\n' if v not in ['reverse','steady'] else '    .byte 0x66,0x0f,0x1f,0x84,0,0,0,0,0\n')
            pad+='    .byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0,0,0,0,0\n'*(5 if v not in ['reverse','steady']else 4)
            body=body.replace('    .p2align 6\n',pad)
            text='.intel_syntax noprefix\n.text\n.p2align 12\n.globl target\n.type target,@function\ntarget:\n'
            text+=body+'.size target,.-target\n.section .note.GNU-stack,"",@progbits\n'
            p=d/(n+'.S');p.write_text(text)
            q=d/(n+'.so')
            sp.run(['gcc','-fPIC','-shared','-nostdlib','-Wl,--build-id=none,-z,relro,-z,now',str(p),'-o',str(q)],check=True)
            dump=sp.check_output(['objdump','-dw','-Mintel',str(q)],text=True)
            Path(d/(n+'.asm')).write_text(dump)
            got=raw(parse(dump)['target'])
            if v=='orig':
                assert __import__('hashlib').sha256(got).hexdigest()==json.loads(Path('audit.json').read_text())[n]['sha256']
            blobs.append(q.read_bytes())
        diff=delta(*blobs)
        assert len(diff)==1 and diff[0][1:]==(68,69),(v,diff[:4])
        results[v]={'size':len(blobs[0]),'offset':diff[0][0],'A':68,'B':69}
    (d/'verified.json').write_text(json.dumps(results,indent=1))
    print('verified ELF images',results)
def plans():
    from events import codes
    import random
    base=Path('place')
    for j,c in enumerate([2,8,4,10,6,0]):
        rng=random.Random(112+j)
        rows=[]
        for k in range(14):
            order=['orig','reverse','steady','near','same','mov','or0','imul']
            rng.shuffle(order)
            for i,v in enumerate(order):
                d=511 if v=='near' else 512
                f='orig' if v in ('near','same')else v
                g=('trace','check','trace','sides')[k%4]
                ev=','.join('%x'%e for e in codes(g))
                end=int(v!='same')
                rows.append(f'{v}:{j}:{k} 4096 {(j*13+k*5)%64} {f}20 {d} {f}2{end} {d} {g} {ev} 96 {(j+i+k)%2}')
        plan=base/f'same_{j}.plan'
        plan.write_text('\n'.join(rows)+'\n')
        with plan.with_suffix('.csv').open('wb')as out:
            sp.run(['./placement',str(c),str(plan)],stdout=out,check=True)
        print(c,len(rows),flush=True)
if __name__=='__main__':
    compile_pairs()
    sp.run(['gcc','-std=gnu11','-Wall','-O3','placement.c','loops.S','-ldl','-o','placement'],check=True)
    if 'build' not in __import__('sys').argv:plans()
