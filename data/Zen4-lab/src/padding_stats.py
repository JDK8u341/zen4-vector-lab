from stats import *
def analyze(seeds):
    data=many(*[f'padding-{s}'for s in seeds])
    for (tag,n,start,gap),g in sorted(data.items()):
        count=int(tag[4:])
        prefix=f'pad_{n//M}_{count}_'
        for pad in sorted({int(c[-1].split('_')[-2])for c in g}):
            for width in 'yz':
                name=f'{prefix}{pad}_{width}'
                base=f'{prefix}0_{width}'
                ratios=rr(g,name,base)
                runs=[med([v/g[s,r,base] for (s,r,k),v in g.items() if k==name and s==seed])for seed in seeds]
                q=quantiles(ratios,n=4,method='inclusive')
                yield (n,count,n//count,pad,width,len(ratios),speed(g,name),med(ratios),q[0],q[2],sum(x>1 for x in ratios),*runs)
if __name__=='__main__':
    seeds=list(map(int,sys.argv[1:])) or list(range(201,205))
    rows=list(analyze(seeds))
    if len(seeds)==4:
        with open('padding-results.csv','w',newline='')as f:
            w=csv.writer(f)
            w.writerow(['bytes','rows','useful_row_B','pad_B','width','samples','GB_s','vs_zero','p25','p75','wins',*['vs_zero_'+str(i)for i in seeds]])
            w.writerows(rows)
    for n,count,b,pad,width,samples,rate,rel,p25,p75,wins,*runs in rows:
        print(n//M,count,pad,width,f'{rate:.2f}',f'{rel:.2f}',wins,*[f'{v:.2f}' for v in runs])
