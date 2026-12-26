"""Check every neighborhood independently of CPU support and board indexing."""
def lut(a,b,c,mask):
    return (mask>>(4*a+2*b+c))&1
def inspect(mask):
    center=mask>>4&1
    n=(mask&~16).bit_count()
    expected=int(n==3 or n==2 and center)
    lines=[(mask>>(3*k)&7).bit_count() for k in range(3)]
    lo=[x&1 for x in lines];hi=[x>>1 for x in lines]
    for i,v in enumerate(lines):
        bits=[(mask>>(3*i+j))&1 for j in range(3)]
        assert (lut(*bits,0x96),lut(*bits,0xe8))==(v&1,v>>1)
    p=lut(*lo,0x96);u=lut(*lo,0x7e)
    q=lut(*hi,0x16);r=lut(hi[0],hi[2],p,0xe8)
    j=lut(u,q,r,0xc1)
    out=lut(center,p,j,0xa8)
    assert p==(sum(lo)&1) and u==int(0<sum(lo)<3)
    assert q==int(sum(hi)==1) and r==int(hi[0]+hi[2]+p>=2)
    assert j==int((u and q) or not (u or q or r))
    assert out==int((center or p) and j)
    L=lut(*lo,0x96);K=lut(*lo,0xe8);H=lut(*hi,0x96);C=lut(*hi,0xe8)
    assert L+2*(K+H)+4*C==sum(lines)
    a=lut(lut(lut(K,L,C,0x16),H,C,0x61),L,center,0xe0)
    b=lut(lut(lut(K,H,C,0x16),L,C,0x9e),L,center,0x0e)
    original=lut(L,lut(H,K,C,0x14),center&lut(H,K,C,0x42),0xca)
    # The exact six gates returned by search6.py, before polarity adjustment.
    rawp=lut(*lo,0x69)
    rawr=lut(hi[0],hi[2],rawp,0x2b)
    raw=lut(center,rawp,lut(u,q,rawr,0x3d),0x51)
    if not out==original==a==b==raw==expected:raise ValueError(mask)
    return (L,K,H,C,center),expected
if __name__=='__main__':
    states=[inspect(i)for i in range(512)]
    assert len(set(x[0]for x in states))==30
    assert sum(t for s,t in states)==140
    print('PASS. All 512 neighborhoods, 30 reachable count states, 140 live results. All five Boolean routes match B3/S23.')
