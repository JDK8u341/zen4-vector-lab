"""Extra controls for large arrays. Generate separately after plans.py/generate.py."""
import generate as g
from plans import put,BASE,K,M
variants=[]
def add(name,body,result,chunk=256,**kwargs):
    g.emit(name,body,size=chunk,result=result,**kwargs)
    variants.append(name)

# Every full-width version touches every byte. The footprint probes ending
# in lo/hi/byte cover the same lines, but consume only PART of each line.
for w in ('y','z'):
    for mode in ('read','pop'):
        for chunk in (64,1024):
            add(f'{w}_{mode}_u{chunk//64}',g.seq(w,mode,width=chunk),mode,chunk)
        # Same number of branch/control operations for every prefetch distance,
        # including the zero-distance (no hint) control. Prefetch addresses stay
        # inside each buffer. Final iterations reuse the current 256-byte group.
        for kind,distances in [('src',[0,4,8,16,32,64,128,256]),
                               ('dst',[16,32,64] if mode=='pop' else []),
                               ('both',[16,32,64] if mode=='pop' else [])]:
            for dist in distances:
                lines=[f'lea r11,[rax+{dist*64}]','cmp r11,r8','cmovae r11,rax']
                for i in range(0,256,64):
                    if dist and kind in ('src','both'):lines.append(f'prefetcht0 [rcx+r11+{i}]')
                    if dist and kind in ('dst','both'):lines.append(f'prefetcht0 [rdx+r11+{i}]')
                    for j in range(i,i+64,32 if w=='y' else 64):
                        if mode=='pop':lines.extend([g.pop(w,0,j),g.write(w,0,j)])
                        else:lines.append(g.read(w,0,j))
                add(f'{w}_{mode}_{kind}{dist}',lines,mode)
    add(w+'_read_rev',g.seq(w,'read',rev=True),'read',reverse=True)

for code in ('lo','hi','byte','x4','z2','evex','highfirst'):
    lines=[]
    for j in range(0,256,64):
        if code=='lo':lines.append(g.read('y',0,j))
        if code=='hi':lines.append(g.read('y',0,j+32))
        if code=='byte':lines.append('movzx r11d, BYTE PTR '+g.L(j))
        if code=='x4':lines.extend(g.read('x',0,j+i) for i in [0,16,32,48])
        if code=='z2':lines.extend([g.read('z',0,j),g.read('z',1,j)])
        if code=='evex':lines.extend(g.read('y',16,j+i) for i in [0,32])
        if code=='highfirst':lines.extend(g.read('y',0,j+i) for i in [32,0])
    add('probe_'+code,lines,'read')
# Fill and read+write control. The normal stores use unmodified, aligned addresses.
names='y_read z_read y_fill z_fill y_pop z_pop yz_pop zy_pop y_nt_pop z_nt_pop'.split()+variants
put('prefetch',[('aligned',n,0,BASE,max(16*M,n),names) for n in (256*K,4*M,64*M)])
g.save()
print(len(names),'prefetch variants per size')
