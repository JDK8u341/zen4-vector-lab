from stats import *
def compute(files):
    out=[]
    for seed in files:
        ds=read(f'natural-{seed}')
        for p in range(0,128,2):
            for d in [0,64,128,192,4160]:
                base=BASE+4096*(d//4096)
                g=ds['test',8192,p*4096,BASE+d]
                fixed=[ratio(ds['predict',2048,j*4096+1024,base],'tiny_zz','z_copy') for j in [p,p+1]]
                ns=sum(r<.25 for r in fixed)
                delta=d%4096
                rslow=.08*(delta//64) if delta else 1.0
                pred=2/(2-ns+ns/rslow)
                measured=[ratio(g,n,a) for n,a in [('z_copy','y_copy'),('z_pop','y_pop'),('join_mem','y_copy'),('yz_pop','y_pop'),('z_pop_rev','y_pop')]]
                out.append([seed,p,d,*fixed,ns,pred,*measured])
    return out
def describe(out):
    for ix in [0,64,128,192,4160,'primary']:
        rows=[r for r in out if (r[2]==ix or ix=='primary' and r[2] in (64,4160))]
        print(ix,len(rows),'predict/observed zcopy zpop splitcopy mixedpop reversepop')
        for k in range(3):
            a=[r[6:] for r in rows if r[5]==k]
            if a:print(k,len(a),*[f'{med(v):.4f}' for v in zip(*a)])
        print('MAE median',f'{med(abs(r[6]-r[7]) for r in rows):.4f}', 'class-table (TP,FP,FN,TN)',*[sum((r[6]<.4)==u and (r[7]<.4)==v for r in rows) for u,v in [(1,1),(1,0),(0,1),(0,0)]])
    for seed in sorted({r[0] for r in out}):
        a=[r for r in out if r[0]==seed and r[2] in (64,4160)]
        print(seed,*[sum((r[6]<.4)==u and (r[7]<.4)==v for r in a) for u,v in [(1,1),(1,0),(0,1),(0,0)]])
if __name__=='__main__':
    rows=compute([int(n) for n in sys.argv[1:]] or range(121,127))
    describe(rows)
    if not sys.argv[1:]:
        with open('natural-results.csv','w',newline='') as f:
            w=csv.writer(f);w.writerow('seed pair_index extra_B first_fixed second_fixed affected prediction copy_ratio pop_ratio join_ratio mix_pop_ratio rev_pop_ratio'.split());w.writerows(rows)
