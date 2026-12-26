from stats import *
def aggregate(names):
    ds=many(*names)
    stats={}
    for n in sorted({k[1] for k in ds}):
        groups={gap-BASE:group for (tag,length,start,gap),group in ds.items() if length==n}
        for d,sel in list((d,[group]) for d,group in groups.items())+[('all',list(groups.values()))]:
            for k in sorted({a[2] for a in sel[0]}):
                def combine(numer,denom):return [v for g in sel for v in rr(g,numer,denom)]
                def medianratio(denom):return med(combine(k,denom))
                v=[x for g in sel for x in speeds(g,k)]
                ref='y_pop' if 'pop' in k else 'y_read' if k.endswith('_read') else 'y_fill' if 'fill' in k else 'y_copy'
                r=combine(k,ref);q=quantiles(r,n=4,method='inclusive')
                stats[n//1024,d,k]=(len(v),med(v),ref,med(r),q[0],q[2],sum(z>1 for z in r))
    return stats
if __name__=='__main__':
    names=sys.argv[1:] or ['stream-'+str(i) for i in range(91,95)]
    f=aggregate(names)
    v=sorted({a[0] for a in f})
    print('KiB',v)
    for k in sorted({a[2] for a in f}):
        print(f'{k:13}',*(f'{f[n,"all",k][3]:.3f}' if (n,'all',k) in f else '     ' for n in v),*(f'{f[65536,d,k][1]:5.2f}' for d in (0,64,2048,4160,'all')))
    if len(names)==4:
        with open('stream-results.csv','w',newline='') as file:
            w=csv.writer(file);w.writerow(['KiB','extra_bytes','kernel','samples','median_GB_s','reference','median_ratio','p25','p75','wins'])
            for k,v in f.items():w.writerow([*k,*v])
