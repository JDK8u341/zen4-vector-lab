"""Separate a 17-load program-order interval from a gap of eight cache lines.
H reads outside the stream at two fixed L1-hot addresses, 64 KiB past its end.
A computes that same address with LEA, using a seven/eight-byte encoding.
1 = B H Z: at L=5, the matching Z is 3*5+2 loads after B.
2 = B Z H H: at L=4, the matching Z is 4*4+1 loads after B.
Here B means the byte load (not A/B side), Z means the main load.
All padding sits outside the CMOV chain. Full 14-instruction core body retained.
"""
from pathlib import Path
import subprocess as sp,sys,os,random,json
from audit import raw,delta,parse
from events import codes
from tabulate import read,write,groups,median
from matched import samples,blocks
patterns={'1':'BPZ','2':'BZPP','3':'BZP','4':'PBZ','5':'BPPZ'}
def emit():
    head=['.intel_syntax noprefix','.text']
    ns=[]
    for width in ['z','b']:
        for kind,pattern in patterns.items():
            for fill in 'ha':
                for bit in (0,1):
                    name='pad'+width+kind+fill+str(bit);ns.append(name)
                    head+=['.p2align 12','.globl '+name,'#ifndef _WIN32','.type '+name+',@function','#endif',name+':',
                           '    xor eax,eax','    mov r9d,4095','    .p2align 6','.L'+name+':']
                    for slot in range(4):
                        extra=0
                        addr=f'[rcx+rax+{64*slot}]'
                        for op in pattern:
                            if op=='B':
                                if slot==2:head+=['    mov r10,rdx','    test rax,r9','    cmovz r10,rdx']
                                reg='r10'if bit and slot==2 else 'rdx'
                                head.append('    movzx r11d,BYTE PTR ['+reg+'+rax+'+str(64*slot)+']')
                            elif op=='Z':
                                head.append('    '+('vmovdqa64 zmm0,'if width=='z'else 'movzx r11d,BYTE PTR ')+addr)
                            else:
                                # MOV R11,[RCX+R8+disp32], LEA R11,[RCX+R8+disp32].
                                # Both are eight bytes and write the same unused register.
                                head.append('    '+('mov r11,QWORD PTR ' if fill=='h'else 'lea r11,')+'[rcx+r8+'+str(65536+extra*64)+']')
                                extra+=1
                    head+=['    add rax,256','    cmp rax,r8','    jb .L'+name,'    vzeroupper','    ret','#ifndef _WIN32','.size '+name+',.-'+name,'#endif']
    head+=['#ifndef _WIN32','.section .note.GNU-stack,"",@progbits','#endif']
    return '\n'.join(head)+'\n',ns
def build():
    root=Path('spacing-build');root.mkdir(exist_ok=True)
    src,ns=emit()
    (root/'padding.S').write_text(src)
    (root/'loops.inc').write_text(Path('loops.inc').read_text()+''.join('K('+n+')\n'for n in ns))
    for fn in ('measure.c','phase.c'):(root/fn).write_text(Path(fn).read_text())
    win=os.name=='nt'
    exe=root/('padding.exe' if win else 'padding')
    sp.run(['gcc','-std=gnu11','-O3','-mtune=generic','-Wall','-Wextra',str(root/('phase.c'if win else 'measure.c')),'loops.S',str(root/'padding.S'),'-o',str(exe)],check=True)
    dump=parse(sp.check_output(['objdump','-dw','-Mintel',str(exe)],text=True))
    result={};docs=[]
    for nm in ns:
        z=dump[nm]
        docs.append(nm+'\n')
        for addr,c,op in z:docs.append(f' +{addr-z[0][0]:03x} {c.hex(" "):<36s} {op}\n')
        changes=patterns[nm[4]].count('P')*4
        if nm.endswith('0'):
            dd=delta(raw(z),raw(dump[nm[:-1]+'1']))
            assert len(dd)==1 and dd[0][1:]==(68,69)
            result[nm]=dict(REX=dd[0][0])
        if nm[5]=='h':
            diff=delta(raw(z),raw(dump[nm[:5]+'a'+nm[6]]))
            assert len(diff)==changes and all(a==0x8b and b==0x8d for i,a,b in diff),diff
            if nm.endswith('0'):result[nm]['MOV_LEA']=[i for i,a,b in diff]
        assert sum(z[0][0]+64<=a and not op.startswith(('ret','vzeroupper')) for a,b,op in z)==14+changes
    dest='win'if win else'linux'
    (root/(dest+'.txt')).write_text(''.join(docs))
    (root/(dest+'.json')).write_text(json.dumps(result,indent=1))
    print('validated',len(ns),'functions and matching MOV/LEA offsets',flush=True)
    return exe
def name(width,pattern,fill):return 'pad'+width+pattern+fill
def linux(candidate):
    seq=[(name(w,n,kind),L,'trace')for w in ['z','b']for n in patterns for kind in 'ha'for L in range(2,13)]
    seq +=[('orig2',l,'trace')for l in range(2,13)]
    seq +=[(name('z',n,k),l,'check')for n in ('1','2')for k in 'ha'for l in (4,5,8)]
    dest=Path('self');dest.mkdir(exist_ok=True)
    for m,c in enumerate([8,2,4,6,10,0]):
        rng=random.Random(41731+m);order=[]
        for j in range(8):
            ix=list(range(len(seq)));rng.shuffle(ix)
            for i in ix:
                nm,L,g=seq[i];d=L*64
                ev=','.join('%x'%e for e in codes(g))
                order.append(f'{nm}L{L}:{m}:{j} 4096 {(m*11+j*13)%64} {nm}0 {d} {nm}1 {d} {g} {ev} 48 {(m+j+i)%2}')
        p=dest/f'spacing_{m}.plan'
        if p.exists():raise FileExistsError(p)
        p.write_text('\n'.join(order)+'\n')
        with p.with_suffix('.csv').open('wb')as out:
            sp.run([str(candidate),str(c),'4096',str(p)],stdout=out,check=True)
        print(m,c,len(order),flush=True)
    write(dest/'spacing-blocks.csv',blocks(list(samples(dest,'spacing'))))
def phaseplan(test,cpu,rep):
    seq=[('orig2',8)]
    for n,k in [('1',5),('2',4)]:
        for fill in 'ha':
            for L in ([k,8]if test=='spacing'else [8]):
                seq.append((name('z',n,fill),L))
    ix=list(range(len(seq)));random.Random(772+rep).shuffle(ix)
    for i in ix:
        nm,L=seq[i]
        for j in range(4):
            b=int(j in (1,2))^((rep+i)%2)
            yield f'{nm}L{L}:{rep}:{j}:{b} 4096 {(11*rep+6)%64} {nm}{b} {64*L} 161'
def windows(exe):
    import native
    from align import get,paired
    native.schedule=phaseplan
    for m,cpu in enumerate([4,8,2,10,0,14,6,12]):
        for kind in (['spacing','padload']if m%2==0 else ['padload','spacing']):
            native.run('native',kind,'trace'if kind=='spacing' else 'check',cpu,m,str(exe))
    z=get('native')
    write('native/plateaux.csv',z);write('native/pairs.csv',paired(z))
def report():
    output=[]
    for platform,rows in [('WSL',read('self/spacing-blocks.csv')),('uProf',[v for v in read('native/pairs.csv')if v['test']in ('spacing','padload')])]:
        for (tag,g),z in sorted(groups(rows,'tag group').items()):
            key,L=tag.split('L');L=int(L)
            patt='BZ'if key=='orig2' else patterns[key[4]]
            load=patt if key.endswith('h')else patt.replace('P','')
            interval=L*len(load)+load.index('Z')-load.index('B')
            r=dict(src=platform,tag=tag,group=g,code=key,L=L,pattern=patt,interval=interval,n=len(z))
            for k in ['rate','speed','Acyc','Bcyc','AallL2','BallL2','Al2burstL3','Bl2burstL3','Ald','Bld','Aops','Bops']:
                v=[x for x in z if x.get(k,'')!='']
                if v:r[k]=median(v,k)
            output.append(r)
            if platform=='uProf':print(tag,g,interval,*(round(r[x],3)for x in ['rate','AallL2','BallL2','Ald','Bld'] if x in r))
    for (key,),z in sorted(groups([r for r in output if r['group']=='trace'and r['src']=='WSL'],'code').items()):
        if key.startswith('padb'):continue
        print(key,' '.join(f"{r['L']}:{r['rate']:.2f}/{r['BallL2']-r['AallL2']:+.2f}"for r in sorted(z,key=lambda v:v['L']) if r['L'] in [4,5,7,8,9]))
    write('results/spacing.csv',output)
if __name__=='__main__':
    if 'run' in sys.argv:(windows if os.name=='nt' else linux)(build())
    if 'summary'in sys.argv:report()
