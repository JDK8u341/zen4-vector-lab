"""Extra instructions or extra loads on each line. Same disjoint buffers.
Budgeted throughput counts unique input bytes, not duplicate accesses.
"""
import generate as g
from plans import put,BASE,K,M
modes={
'read':['dup','early','late','tail','hot','nop','lea','hint','half','quarters','twolo','mix','otherreg'],
'pop':['dup','early','late','tail','hot','nop','lea','hint','half','mix'],
'nt_pop':['dup','early','late','hot','nop','half','mix']}
for mode,variants in modes.items():
    read=mode=='read'
    nt=mode.startswith('nt')
    for name in variants:
        seq=[]
        for i in range(0,256,64):
            rd=g.read('z',0,i) if read else g.pop('z',0,i)
            byte='movzx r11d,BYTE PTR '+g.L(i)
            if name=='dup':seq.extend([g.read('z',1,i),rd])
            if name=='early':seq.extend([byte,rd])
            if name=='late':seq.extend([rd,byte])
            if name=='tail':seq.extend([rd,'movzx r11d,BYTE PTR '+g.L(i+63)])
            if name=='hot':seq.extend(['movzx r11d,BYTE PTR [rcx]',rd])
            if name=='nop':seq.extend(['nop DWORD PTR '+g.L(i),rd])
            if name=='lea':seq.extend(['lea r11,'+g.L(i),rd])
            if name=='hint':seq.extend(['prefetcht0 '+g.L(i),rd])
            if name=='half':seq.extend([g.read('y',1,i),rd])
            if name=='otherreg':seq.append(g.read('z',i//64,i))
            if name=='quarters':seq.extend(g.read('x',j,i+16*j) for j in range(4))
            if name=='twolo':seq.extend(g.read('y',j,i) for j in range(2))
            if name=='mix':
                seq.extend([g.read('y',0,i),g.read('y',1,i+32),'vinserti64x4 zmm0,zmm0,ymm1,1'])
                if not read:seq.append('vpopcntb zmm0,zmm0')
            if not read:seq.append(g.write('z',0,i,'vmovntdq' if nt else None))
        g.emit(f'den_{mode}_{name}',seq,result='read' if read else 'pop',finish=['sfence'] if nt else [])
# Small groups: 1-3 treatments with local ZMM and YMM references.
rows=[]
for n in (256*K,4*M,64*M):
    for mode,names in modes.items():
        for j in range(0,len(names),3):
            methods=['z_'+mode,'y_'+mode]+[f'den_{mode}_{name}'for name in names[j:j+3]]
            rows.append((mode+'_'+str(j//3),n,0,BASE,max(n,16*M),methods))
put('density',rows)
g.save()
