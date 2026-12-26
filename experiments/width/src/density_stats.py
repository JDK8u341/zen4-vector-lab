from stats import *
def density(seeds):
    ds=many(*[f'density-{seed}' for seed in seeds])
    result=defaultdict(lambda: defaultdict(list))
    for (tag,n,start,gap),g in ds.items():
        mode=tag.rsplit('_',1)[0]
        for k in sorted(set(x[2] for x in g)):
            v=result[n,mode,k]
            v['y'].extend(rr(g,k,'y_'+mode))
            v['z'].extend(rr(g,k,'z_'+mode))
            v['speed'].extend(speeds(g,k))
            for (s,r,fn),speed0 in g.items():
                if fn==k:v[s].append(speed0/g[s,r,'z_'+mode])
    for key,d in sorted(result.items()):
        z=d['z']
        q=quantiles(z,n=4,method='inclusive')
        yield (*key,len(z),med(d['speed']),med(d['y']),med(z),q[0],q[2],sum(x>1 for x in z),*[med(d[seed]) for seed in seeds])
if __name__=='__main__':
    seeds=list(map(int,sys.argv[1:])) or list(range(171,175))
    data=list(density(seeds))
    if len(seeds)==4:
        with open('density-results.csv','w',newline='')as f:
            w=csv.writer(f)
            w.writerow(['bytes','mode','kernel','samples','footprint_GB_s','vs_y','vs_z','p25','p75','wins',*['vs_z_'+str(i)for i in seeds]])
            w.writerows(data)
    for n,mode,k,count,speed0,ry,rz,p25,p75,wins,*runs in data:
        if n==64*M:
            print(f'{k:23}',count,f'{speed0:.1f}',*[f'{v:.3f}'for v in [ry,rz,p25,p75]],wins,*[f'{v:.3f}'for v in runs])
