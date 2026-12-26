# Optional research search: can 6 three-input LUTs combine three 2-bit line counts?
# This script does not provide an optimality proof. All cases are time bounded.
import z3 as z,sys,itertools as it
def run(prefix,nd,sec,enc=(0,1,2,3)):
    n=7
    nodes=list(range(n+nd))
    rows={}
    for x,y,w,a in it.product(range(4),range(4),range(4),range(2)):
        if (y==0 and a)or(y==3 and not a):continue
        m=sum(((enc[t]>>j)&1)<<(3*j+i)for i,t in enumerate((x,y,w))for j in range(2))|(a<<6)
        rows[m]=int(x+y+w==3 or (a and x+y+w==4))
    nr=len(rows);M=(1<<nr)-1
    bv=lambda n:z.BitVecVal(n,nr)
    cols=[bv(sum(((m>>j)&1)<<k for k,m in enumerate(rows)))for j in range(n)]
    target=bv(sum(w<<k for k,w in enumerate(rows.values())))
    s=z.SolverFor('QF_BV');s.set(timeout=sec*1000)
    inputs=[];luts=[]
    for g in range(n,n+nd):
        lut=[z.Bool(f'f{g}_{i}')for i in range(8)]
        if g!=n+nd-1:s.add(z.Not(lut[7]))
        luts.append(lut)
        sel=[];ports=[]
        for k in range(3):
            p=z.BitVec(f'p{g}_{k}',4);ports.append(p)
            s.add(z.ULT(p,g))
            if k:s.add(z.ULT(ports[-2],p))
            if g-n<len(prefix):s.add(p==prefix[g-n][k])
            v=z.BitVec(f'v{g}_{k}',nr)
            for i,val in enumerate(cols):s.add(z.Implies(p==i,v==val))
            sel.append(v)
        if inputs:
            prev=inputs[-1]
            s.add(z.Or(z.ULT(prev[2],ports[2]),z.And(prev[2]==ports[2],z.ULE(z.Concat(*prev[:2]),z.Concat(*ports[:2])))))
        inputs.append(ports)
        bits=[z.If(b,bv(M),bv(0))for b in lut]
        for u in sel[::-1]:bits=[(~u&x)|(u&y)for x,y in zip(bits[0::2],bits[1::2])]
        out=z.BitVec(f'out{g}',nr);s.add(out==bits[0]);cols.append(out)
    for i in range(n+nd-1):
        s.add(z.Or(*[p==i for g,row in enumerate(inputs,n) if g>i for p in row]))
    s.add(cols[-1]==target)
    t=s.check()
    print(prefix,enc,t,flush=True)
    if t==z.sat:
        m=s.model()
        for p,l in zip(inputs,luts):
            print([m[q].as_long()for q in p],hex(sum((1<<i) for i,b in enumerate(l)if z.is_true(m.eval(b)))),flush=True)
        return True
if __name__=='__main__':
    lo=(0,1,2);hi=(3,4,5)
    for p,t in [([lo,lo,hi,hi],5),([lo,lo,hi],12),([lo,hi,hi],12),([lo,hi],23),([lo,lo],15),([],50)]:
        if run(p,6,t):break
