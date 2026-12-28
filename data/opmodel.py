"""Predict event counts per SIMD instruction group, including fixed loop overhead."""
from pair import *
import functools
@functools.lru_cache(None)
def histogram(width,n):
    # Scalar reimplementation of wide_data.h's rank generator.
    state=12458273
    lo=[0]*256
    for u in range(262144//(width*256)):
        a=list(range(256))
        for j in range(255,0,-1):
            state^=(state<<13)&0xffffffff
            state^=state>>17
            state^=(state<<5)&0xffffffff
            k=state%(j+1)
            a[j],a[k]=a[k],a[j]
        for j in range(0,256,n):lo[min(a[j:j+n])]+=1
    return lo
def fit():
    out=[]
    for experiment in ['wide','narrow']:
        for r in load('result/'+experiment+'-detail-wsl.csv'):
            if r['vs'][1::2]!='me':continue
            tv=r['vs'][0];width=1<<'bwdq'.index(r['t'])
            nb={'x':16,'y':32,'z':64}[tv]
            n=nb//width;d=int(r['rank'])
            a=histogram(width,n)
            e=sum(a[:d])/sum(a)
            pred=dict(Ald=1+n+n*e,Ast=n+3+e,Aops=33.5+4*n+(4+3*n)*e,Bld=1,Bst=1+(tv=='z'),Bops=11.5+(tv=='z'))
            x=dict(tag=r['tag'],reg=tv,width=width,n=n,e=e,rank=d,rate=float(r['rate']))
            for k,v in pred.items():
                x[k]=float(r[k])*nb/64
                x[k+'Pred']=v;x[k+'Error']=x[k]-v
            out.append(x)
    save('result/compress-model.csv',out)
    for (w,),rows in sorted(grouped(out,'reg').items()):
        print(w,len(rows),'worst errors',[(k,round(max(abs(x[k+'Error']) for x in rows),4))for k in pred])
        print('fit',sum(all(abs(x[k+'Error'])<.25 for k in ('Ald','Ast','Aops'))for x in rows))
    return out
if __name__=='__main__':fit()
