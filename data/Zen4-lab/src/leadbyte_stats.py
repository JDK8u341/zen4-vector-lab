from stats import *
def table(seeds):
    all_data=many(*[f'leadbyte-{seed}' for seed in seeds])
    for (tag,n,start,gap),g in sorted(all_data.items()):
        mode=tag.split('_')[0]
        keys=sorted({v[2]for v in g})
        z='z_'+mode;y='y_'+mode
        for name in keys:
            other='lead_'+mode+'_hot' if tag.endswith('_0')else 'lead_'+mode+'_nop' if tag.endswith('_1')else 'lead_'+mode+'_double'
            r=rr(g,name,z)
            q=quantiles(r,n=4,method='inclusive')
            byseed=[med([v/g[s,rnd,z]for (s,rnd,k),v in g.items() if name==k and s==seed])for seed in seeds]
            diffs=rr(g,name,other)
            yield (n,mode,tag,name,len(r),speed(g,name),ratio(g,name,y),med(r),q[0],q[2],sum(x>1 for x in r),other,med(diffs),sum(x>1 for x in diffs),*byseed)
if __name__=='__main__':
    seeds=list(map(int,sys.argv[1:])) or list(range(181,185))
    rows=list(table(seeds))
    if len(seeds)==4:
        with open('leadbyte-results.csv','w',newline='')as f:
            w=csv.writer(f)
            w.writerow(['bytes','mode','group','kernel','samples','GB_s','vs_y','vs_z','p25','p75','wins_z','other','vs_other','wins_other',*['vs_z_'+str(seed)for seed in seeds]])
            w.writerows(rows)
    for n,mode,tag,name,count,gb,ry,rz,low,high,wins,other,ro,wo,*per in rows:
        if not name.startswith('lead_')and not(tag.endswith('_0') and name.startswith('y_')):continue
        if n!=64*M and not name.endswith(('current','hot')):continue
        print(f'{n//K:5} {name:18} {count:3} {gb:5.1f}',*[f'{z:.3f}' for z in (ry,rz,low,high)],wins,other.split('_')[-1],f'{ro:.3f}',wo,*[f'{v:.3f}'for v in per])
