"""Matched lead-byte controls. New allocation, exact assembly, local controls."""
import generate as g
from plans import put,BASE,K,M
for op in ['read','pop']:
    for name in ('current','hot','late','hint','lea','nop','memory','double'):
        body=[]
        for i in range(0,256,64):
            normal=g.read('z',0,i) if op=='read' else g.pop('z',0,i)
            scalar='movzx r11d,BYTE PTR '+g.L(i)
            if name=='current':body.extend([scalar,normal])
            if name=='hot':body.extend([scalar.replace('rax','r10'),normal])
            if name=='late':body.extend([normal,scalar])
            if name=='hint':body.extend(['prefetcht0 '+g.L(i),normal])
            if name=='lea':body.extend(['lea r11,'+g.L(i),normal])
            if name=='nop':body.extend(['nop DWORD PTR '+g.L(i),normal])
            if name=='memory':body.extend([g.read('y',0,i),g.read('y',1,i+32),'vinserti64x4 zmm0,zmm0,ymm1,1'])
            if name=='memory' and op!='read':body.append('vpopcntb zmm0,zmm0')
            if name=='double':body.extend([g.read('z',1,i),normal])
            if op!='read':body.append(g.write('z',0,i))
        g.emit('lead_'+op+'_'+name,body,result=op,setup=['xor r10d,r10d'])
# All cases use the same input start, destination gap and page alignment.
# A separate pair at the start/end of each group would bias order. Use the
# runner's shuffled/reversed sequence, with 2 or 3 treatments per group.
rows=[]
for n in (256*K,4*M,64*M):
    for mode in ('read','pop'):
        for j,names in enumerate([['current','hot','late'],['hint','nop','lea'],['memory','double']]):
            rows.append((mode+'_'+str(j),n,0,BASE,max(n,16*M),['z_'+mode,'y_'+mode]+['lead_'+mode+'_'+x for x in names]))
put('leadbyte',rows)
g.save()
