"""Out-of-sample permutations, time of issue interventions, and width changes."""
def edge(emit,ld,vec):
    gate=['mov r10,rdx','test rax,r9','cmovz r10,rdx']
    for main in ['z','y','yhi','x','u','b','yy']:
        for order in ['before','after']:
            for j in (range(4) if main=='z' else [2]):
                for bit in [0,1]:
                    body=[]
                    for s in range(4):
                        i=s*64
                        a=f'[rcx+rax+{i}]'
                        v={'z':[vec(i)],'y':[f'vmovdqa ymm0,{a}'],'yhi':[f'vmovdqa ymm0,[rcx+rax+{i+32}]'],
                           'x':[f'vmovdqa xmm0,{a}'],'u':[f'mov r11,QWORD PTR {a}'],
                           'b':[ld('rcx',i)],'yy':[f'vmovdqa ymm0,{a}',f'vmovdqa ymm1,[rcx+rax+{i+32}]']}[main]
                        z=(gate if s==j else [])+[ld('r10' if s==j and bit else 'rdx',i)]
                        body+=v+z if order=='after'else z+v
                    emit(f'edge{main}{order}{j}{bit}',body,['mov r9d,4095'])
    for name,ops in {
        'flat':['mov r10,rdx','lea r10,[r10]','nop','nop'],
        'plus':['lea r10,[rdx+1]','lea r10,[r10-1]'],
        'plus3':['lea r10,[rdx+3]','lea r10,[r10-1]','lea r10,[r10-1]','lea r10,[r10-1]'],
        'add':['mov r10,rdx','add r10,0'],
        'add2':['mov r10,rdx','add r10,0','add r10,0'],
        'add4':['mov r10,rdx']+['add r10,0']*4,
        'add8':['mov r10,rdx']+['add r10,0']*8,
        'add16':['mov r10,rdx']+['add r10,0']*16,
        'orr':['mov r10,rdx','or r10,0'],
        'inx':['mov r10,rdx','test rax,r9','cmovz r10,rdx'],
        'flags':['mov r10,rdx','test r8,r9','cmovz r10,rdx'],
    }.items():
        for j in (0,2):
            for bit in (0,1):
                body=[]
                for s in range(4):
                    if j==s:body+=ops
                    body+=[ld('r10' if j==s and bit else'rdx',64*s),vec(64*s)]
                emit(f'delay{name}{j}{bit}',body,['mov r9d,4095'])
