from stats import *
def within(seed,label):
    data=read('within-'+str(seed))
    out=defaultdict(lambda:defaultdict(list))
    for (tag,n,start,gap),g in data.items():
        if not tag.startswith(label+'_'):continue
        p=start%4096
        q=(start+gap)%4096
        d=(q-p)%4096
        for k in set(c[2] for c in g):
            out[k][d].append(64/speed(g,k))
    return out
if __name__=='__main__':
    allv=[]
    for label in ['slow','neutral']:
        ds=[within(seed,label) for seed in (81,82,83,84)]
        print(label,'ns/pair at relative offsets 0 +64 +1024 +2048 +3072 -64; baseline, 5 highest')
        for k in sorted(ds[0]):
            combined={d:med([v for run in ds for v in run[k][d]]) for d in range(0,4096,64)}
            m=med(combined.values())
            print(f'{k:12}',*(f'{combined[x]:.3f}' for x in (0,64,1024,2048,3072,4032)),f'med={m:.3f}',*(f'{d}→{combined[d]:.2f}' for d in sorted(combined,key=combined.get,reverse=True)[:5]))
            for d,v in combined.items():allv.append([label,k,d,v])
    with open('within-results.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow(['layout','kernel','delta_mod_4096','ns_per_repetition']);w.writerows(allv)
