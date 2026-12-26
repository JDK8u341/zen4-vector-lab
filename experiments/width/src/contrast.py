"""Independent check of the holdout using absolute throughput and fixed thresholds."""
from stats import *
def contrast(files,save=False):
    out=[]
    for name in files:
        data=read(name)
        for label in ('slow','neutral'):
            by={centered(gap):g for (tag,n,start,gap),g in data.items()if tag.startswith(label+'_')}
            if not by:continue
            for sign,way in [(1,'up'),(-1,'down')]:
                for op in ['copy','constant','pop']:
                    for k in [3,5,7,9,11,13,15]:
                        fn=f'{way}{k}_{op}'
                        expected=sign*k*64
                        r={d:ratio(g,fn,'y_copy') for d,g in by.items()}
                        gb={d:speed(g,fn) for d,g in by.items()}
                        out.append([name,label,way,op,k,expected,min(r,key=r.get),min(gb,key=gb.get),r[expected],gb[expected],gb[expected-64*sign],gb[expected+64*sign]])
    if save:
        with open('holdout-absolute.csv','w',newline='')as f:
            w=csv.writer(f);w.writerow('file cohort direction op k expected min_paired min_absolute predicted_ratio predicted_GBs before_GBs after_GBs'.split());w.writerows(out)
    for label in ('slow','neutral'):
        series=[r for r in out if r[1]==label]
        if not series:continue
        print(label,'N =',len(series),'matches paired/absolute =',*[sum(r[5]==r[i]for r in series)for i in [6,7]],'under 0.4x:',sum(r[8]<.4 for r in series))
        print('target ratio range',min(r[8] for r in series),max(r[8]for r in series),'GB/s before, target and after',*[round(med(r[i] for r in series),2)for i in (10,9,11)])
if __name__=='__main__':
    args=sys.argv[1:]
    contrast([s.removesuffix('.csv')for s in args] if args else ['holdout-'+str(i)for i in range(51,55)],not args)
