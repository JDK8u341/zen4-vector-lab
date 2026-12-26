from stats import *
def generate(seeds):
    ds=many(*[f'walk-{s}'for s in seeds])
    for (order,n,start,gap),g in sorted(ds.items()):
        prefix=f'walk_{n//M}_{order}_'
        for v in ['y','z','byte','hot','dup']:
            k=prefix+v
            ref=prefix+'z'
            ratios=rr(g,k,ref)
            q=quantiles(ratios,n=4,method='inclusive')
            byrun=[med([val/g[s,r,ref] for (s,r,fn),val in g.items() if fn==k and s==seed])for seed in seeds]
            yield (n,order,v,len(ratios),speed(g,k),ratio(g,k,prefix+'y'),med(ratios),q[0],q[2],sum(x>1 for x in ratios),*byrun)
if __name__=='__main__':
    seeds=list(map(int,sys.argv[1:])) or list(range(191,195))
    rows=list(generate(seeds))
    if len(seeds)==4:
        with open('walk-results.csv','w',newline='')as f:
            w=csv.writer(f)
            w.writerow(['bytes','order','kernel','samples','GB_s','vs_y','vs_z','p25','p75','wins_z',*['vs_z_'+str(seed)for seed in seeds]])
            w.writerows(rows)
    r={row[:3]:row[3:]for row in rows}
    for n in [4*M,64*M]:
        print(n//M,'MiB  GB/s Y,Z | Z/Y | byte,hot,dup vs Z | byte vs Z per run')
        for name in ['forward','back16','shuffle16','evenodd','stream2','stream4','stream8','stream16']:
            y,z,b,h,d=[r[n,name,v]for v in ['y','z','byte','hot','dup']]
            print(f'{name:10} {y[1]:5.1f} {z[1]:5.1f}',*[f'{x:.3f}' for x in [z[2],b[3],h[3],d[3],*b[7:]]])
