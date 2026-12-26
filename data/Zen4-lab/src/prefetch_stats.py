from stats import *
def test(seeds):
    ds=many(*[f'prefetch-{i}'for i in seeds])
    data={}
    for (tag,n,start,gap),g in sorted(ds.items()):
        for k in sorted({c[2]for c in g}):
            mode='pop' if 'pop' in k else 'fill' if 'fill' in k else 'read'
            ref='y_'+mode
            den='y_'+k[2:] if k.startswith('z_') else 'y_pop' if mode=='pop' else ref
            # The hint denominator has the same address-safety code, without hints.
            nop=k[:2]+mode+'_src0' if k[:2] in ['z_','y_'] and any(s in k for s in ['_src','_both','_dst']) else k
            ratios=rr(g,k,den)
            byrun=[med([v/g[s,r,den] for (s,r,fn),v in g.items() if fn==k and s==seed]) for seed in seeds]
            q=quantiles(ratios,n=4,method='inclusive')
            data[n,k]=(len(ratios),speed(g,k),ref,ratio(g,k,ref),den,med(ratios),q[0],q[2],nop,ratio(g,k,nop),*byrun)
    return data
if __name__=='__main__':
    seeds=list(map(int,sys.argv[1:])) or list(range(161,165))
    a=test(seeds)
    if len(seeds)==4:
        with open('prefetch-results.csv','w',newline='')as f:
            w=csv.writer(f)
            w.writerow(['bytes','kernel','samples','footprint_GB_s','reference','vs_ymm','matched','vs_matched','p25','p75','nohint','vs_nohint',*['vs_matched_'+str(i)for i in seeds]])
            for k,v in a.items():w.writerow([*k,*v])
    for n in [256*K,4*M,64*M]:
        print(n,'MB/s*1e3 Y, Z | paired Z/Y / Yv0 Zv0 | Z/Y by run')
        for m in ['read','pop','fill','nt_pop','read_u1','read_u16','read_rev','pop_u1','pop_u16']+[m+'_src'+str(x)for m in ['read','pop']for x in [0,4,8,16,32,64,128,256]]+['pop_'+tag+str(x)for tag in ['dst','both']for x in [16,32,64]]:
            y,z=a[n,'y_'+m],a[n,'z_'+m]
            print(f'{m:13} {y[1]:5.1f} {z[1]:5.1f}',*(f'{v:.3f}'for v in (z[5],y[9],z[9],*z[10:])))
        for k in ('yz_pop','zy_pop','probe_x4','probe_byte','probe_lo','probe_hi','probe_z2','probe_evex','probe_highfirst'):
            rec=a[n,k];print(k,*(f'{v:.3f}'for v in [rec[1],rec[3],*rec[10:]]))
