"""Screen shift encodings in different instruction contexts."""
from machine import *
import blend
anchors={'count':'vpopcntd R,R','left':'vpsllvd R,R,S','shuffle':'vpshufb R,R,S','plus':'vpaddd R,R,S'}
forms={}
for op in ['sll','srl','sra','rol','ror']:
    for suf in ('wdq' if op.startswith('s') else 'dq'):
        forms[op+suf+'i']='vp'+op+suf+' R,R,5'
        forms[op+suf+'v']='vp'+op+'v'+suf+' R,R,S'
        if op.startswith('s'):forms[op+suf+'r']='vp'+op+suf+' R,R,xmm31'
forms.update(muld='vpmulld R,R,S',mull='vpmullw R,R,S',popd='vpopcntd R,R',
             vlzc='vplzcntd R,R', shlf='vpslldq R,R,2',shri='vpsrldq R,R,2',shiftd='vpshldd R,S,T,5',
             shiftv='vpshldvd R,S,T',vbx='vpmultishiftqb R,R,S')
def cases():
    for w in 'yz':
        for x in anchors:
            for y in forms:yield w,x,y
def build():
    saved=blend.ops.copy()
    blend.ops.update(anchors);blend.ops.update(forms)
    func={}
    for w,x,y in cases():
        for b in ('seq','mix'):
            ops=blend.body(x,y,w,b)
            ops[:4]=['mov eax,5','vpbroadcastd zmm30,eax','vpbroadcastq zmm31,rax']
            ops[3:3+20]=[f'vmovdqu64 zmm{r},[rcx+{i*64}]' for i,r in enumerate(blend.regs)]
            func[blend.mname(x,y,w,b)]=ops
    blend.ops.clear();blend.ops.update(saved)
    return kernels('forms',func)
def design(i,j,cpu,rng):
    for w,x,y in cases():
        yield f'{w}_{x}_{y}',4096,0,blend.mname(x,y,w,'seq'),0,blend.mname(x,y,w,'mix'),0,'check',12
if __name__=='__main__':
    if 'build'in sys.argv:build()
    if 'run'in sys.argv:run(build(),'forms',design,4)
    if 'build' not in sys.argv:summary('forms',PLAT)
