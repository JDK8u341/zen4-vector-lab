from stats import *
def profiles():
    groups=defaultdict(list)
    for seed in range(71,75):
        with open(f'layout-{seed}.csv') as f:
            for r in csv.DictReader(f):
                y,z,c,tiny=map(int,[r['y64_ticks'],r['z64_ticks'],r['z0_ticks'],r['fixed0_ticks']])
                groups[r['experiment'],r['stage'],seed,int(r['sample'])].append([y/z,c/z,c/tiny,y/c])
    data=defaultdict(dict)
    for (typ,stage,seed,index),a in groups.items():
        assert len(a)==6
        data[typ,stage][seed,index]=tuple(med(q) for q in zip(*a))
    return data
def flags(series,idx=0,threshold=.25):
    return set(i for i,v in series.items() if v[idx]<threshold)
def stats(data,idx=0,cut=.25):
    rows=[]
    for (typ,stage),v in data.items():
        head=data[typ,'A' if typ=='shared' else 'original']
        ref=flags(head,idx,cut)
        cur=flags(v,idx,cut)
        matched=flags(v,2,cut)
        rows.append((typ,stage,len(v),len(ref),len(cur),len(ref&cur),len(cur-ref),len(ref-cur),len(matched),len(matched&cur),round(med([q[0] for q in v.values()]),4)))
    return rows
if __name__=='__main__':
    data=profiles()
    h='type stage pairs baseline slow retained new cleared tiny_slow both_slow median_ratio'.split()
    for cutoff in [.25,.45]:
        print('threshold',cutoff,*h)
        for row in stats(data,0,cutoff):print(*row)
    for seed in range(71,75):
        for (typ,stage),v in data.items():
            p=sorted(i for s,i in flags(v) if s==seed)
            if stage in ['A','B','original','repeat','renew1']:print(seed,typ,stage,p)
    with open('mapping-results.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow(h);w.writerows(stats(data))
