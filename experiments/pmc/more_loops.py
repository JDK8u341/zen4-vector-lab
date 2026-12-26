"""Additional loops for ordering, timing, meaningful results, and calibration."""
import itertools
def generate(emit,ld,vec):
    gate=['mov r10,rdx','test rax,r9','cmovz r10,rdx']
    # The same address multiset, order only. For fixed moves the displaced byte
    # operations for slots 2 and 3 use equal length disp32 encodings.
    for perm in itertools.permutations(range(4)):
        tag=''.join(str(j)for j in perm)
        for which in ('B','Z','P'):
            body=[]
            for j,k in enumerate(perm):
                if j==2:body+=gate
                body+=[ld('rdx',64*(k if which!='Z' else j)),vec(64*(k if which!='B'else j))]
            emit(f'perm{which}{tag}',body,['mov r9d,4095'])
    # Which of the four loads actually needs a dependency? Same instructions,
    # same live-in address for each individual pair. Delay does not chain iterations.
    for target in ('b','v'):
        for mode in ('mv','lea','imul'):
            for depth in ((1,2,3,4,6,8) if mode!='mv' else (1,)):
                for slot in range(4):
                    for bit in [0,1]:
                        body=[]
                        for j in range(4):
                            i=j*64
                            base='rdx' if target=='b'else 'rcx'
                            if j==slot:
                                body+=['mov r10,'+base]
                                body+=dict(mv=['mov r10,'+base],lea=['lea r10,[r10]'],imul=['imul r10,r10,1'])[mode]*depth
                            reg='r10'if j==slot and bit else base
                            body+=[ld(reg if target=='b'else 'rdx',i),vec(i,reg if target=='v'else 'rcx')]
                        emit(f'lag{target}{mode}{depth}_{slot}{bit}',body)
    # A single controlled value of an effective base across an entire unroll.
    # For all masks the instruction order, code length and virtual data are fixed.
    for sample in ['idx','stub']:
        for mask in range(16):
            body=[]
            setup=['mov r9d,4095'] if sample=='idx' else ['mov r9d,4095','mov r10,rdx']
            for j in range(4):
                i=64*j
                body+=gate if sample=='idx' else ['mov r11,rdx','test rax,r9','cmovz r11,rdx']
                body+=[ld('r10' if mask>>j&1 else 'rdx',i),vec(i)]
            emit(f'mask{sample}{mask:02}',body,setup)
    for pos in range(4):
        for op in ('prefetcht0','prefetcht1','lea','prefetchnta'):
            for delay in (0,1):
                body=[]
                for j in range(4):
                    i=j*64
                    # r9 contains the desired prefetch address in this family.
                    if j==pos:
                        body+=[('lea r11,'if op=='lea'else op+' ')+'[r9+rax]']
                    if j==2:body+=['mov r10,rdx','test rax,r8','cmovz r10,rdx']
                    body+=[ld('r10'if j==2 and delay else'rdx',i),vec(i)]
                emit(f'pf{op}{pos}{delay}',body)
    # Calibration. Equal spacing, single-line sample every 64 bytes, both aligned
    # and deliberately crossing by starting at +1 or +63. No unaligned aligned-move.
    variants={'byte':'movzx r11d,BYTE PTR ', 'qword':'mov r11,QWORD PTR ',
              'x':'vmovdqu xmm0,', 'y':'vmovdqu ymm0,', 'z':'vmovdqu64 zmm0,'}
    for name,insn in variants.items():
        emit(f'probe{name}',[insn+f'[rdx+rax+{i}]' for i in range(0,256,64)])
    # All data are read only. Constant output over sum of abs. differences.
    # Standard Windows ABI, vector temporaries below 6 or above 15.
    tail=['vpaddq zmm0,zmm0,zmm2','vpaddq zmm1,zmm1,zmm3','vpaddq zmm0,zmm0,zmm1',
        'vextracti64x4 ymm1,zmm0,1','vpaddq ymm0,ymm0,ymm1','vextracti128 xmm1,ymm0,1',
        'vpaddq xmm0,xmm0,xmm1','vpsrldq xmm1,xmm0,8','vpaddq xmm0,xmm0,xmm1','vmovq rax,xmm0','vzeroupper','ret']
    acc=[f'vpxord zmm{j},zmm{j},zmm{j}' for j in range(4)]
    for kind in ['sad','refbyte','sumprobe']:
        # sad: exact row SAD; refbyte: each 64B block vs the first sample
        # of its paired block; sumprobe: sum of main bytes plus sparse checksum.
        for style in ['far','near','t0','t1','t0x4','carry','perm','skip','lead','staged','revpairs',*[f'{j}{b}'for j in range(4)for b in (0,1)]]:
            if style=='carry' and kind!='sad':continue
            body=[]; setup=acc.copy(); finish=tail.copy()
            if kind=='sumprobe':
                setup+=['vpxord zmm5,zmm5,zmm5','xor r9d,r9d']
                finish.insert(-2,'add rax,r9')
            elif len(style)==2 and style.isdigit():setup+=['mov r9d,4095']
            if style=='carry':
                setup += [f'vmovdqu64 zmm{16+j},[rcx+{j*64}]' for j in range(8)]
            for j in ([0,1,3,2]if style=='perm'else [3,2,1,0] if style=='revpairs' else range(4)):
                i=j*64
                if style in ['t0','t1','t0x4'] and (j==0 or style=='t0x4'):
                    body.append(f'prefetch{style[:2]} [rcx+rax+{i+256}]')
                base='rdx'
                if style in (f'{j}0',f'{j}1'):
                    body += gate if kind!='sumprobe' else ['mov r10,rdx','test rax,r8','cmovz r10,rdx']
                    if style[-1]=='1':base='r10'
                a=f'[rcx+rax+{i}]'; b=f'[{base}+rax+{i}]'
                if kind=='sad':
                    x=f'vmovdqu64 zmm4,{b}';y=f'vmovdqu64 zmm5,{a}'
                    if style=='carry':
                        body+=[x,f'vpsadbw zmm5,zmm4,zmm{16+j}',f'vmovdqa64 zmm{16+j},zmm{20+j}',f'vmovdqa64 zmm{20+j},zmm4']
                    elif style=='skip':body+=[x,f'vpsadbw zmm5,zmm4,{a}']
                    elif style=='lead':body+=[y,f'vpsadbw zmm5,zmm5,{b}']
                    else:body+=([y,x] if style=='near' else [x,y])+['vpsadbw zmm5,zmm5,zmm4']
                    body+=[f'vpaddq zmm{j},zmm{j},zmm5']
                elif kind=='refbyte':
                    x=f'vpbroadcastb zmm4,BYTE PTR {b}';y=f'vmovdqu64 zmm5,{a}'
                    if style=='skip':body+=[x,f'vpsadbw zmm5,zmm4,{a}']
                    elif style=='lead':body+=[ld(base,i),'vpbroadcastb zmm4,r11d',f'vpsadbw zmm5,zmm4,{a}']
                    else:body+=([y,x] if style=='near'else [x,y])+['vpsadbw zmm5,zmm5,zmm4']
                    body+=[f'vpaddq zmm{j},zmm{j},zmm5']
                else:
                    x=[ld(base,i),'add r9,r11'];y=[f'vpsadbw zmm4,zmm5,{a}',f'vpaddq zmm{j},zmm{j},zmm4']
                    body+=(y+x if style=='near'else x+y if style=='lead'else [x[0],*y,x[1]])
            if style=='staged':
                if kind=='sumprobe':continue
                # All four near sources before all four distant ones.
                body=[f'vmovdqu64 zmm{16+i},[rcx+rax+{64*i}]' for i in range(4)]
                for j in range(4):
                    x='vmovdqu64 zmm4,' if kind=='sad'else 'vpbroadcastb zmm4,BYTE PTR '
                    body+=[x+f'[rdx+rax+{64*j}]',f'vpsadbw zmm5,zmm4,zmm{16+j}',f'vpaddq zmm{j},zmm{j},zmm5']
            emit(kind+style,body,setup,finish=finish)
