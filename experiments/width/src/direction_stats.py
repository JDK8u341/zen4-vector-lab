from stats import *
names=['app_y','app_z','app_mix','app_diry','app_dirz']
def getdirections(first=151):
    rows=defaultdict(list)
    for seed in range(first,first+4):
        data=read(f'direction-{seed}')
        for (tag,n,start,gap),group in data.items():
            if tag=='regular': a,d=start,gap-BASE
            else:a,d=start%4096-1024,centered(gap)
            rows[tag,n,a,d].append(group)
    for v in rows.values():assert len(v)==4
    return rows
def values(group):
    baseline='app_y'
    rates=[med([v for g in group for v in speeds(g,k)]) for k in names]
    r=[med([v for g in group for v in rr(g,k,baseline)])for k in names]
    vsz=med([v for g in group for v in rr(g,'app_dirz','app_z')])
    return r+[vsz]+rates
def summary(result):
    allkeys=sorted({key[:2] for key in result})
    for t,n in allkeys:
        rows=[r for k,r in result.items() if k[:2]==(t,n)]
        print(t,n,len(rows),'Z/Y SPLIT/Y DY/Y DZ/Y DZ/Z  |  GB/s Y,Z,Mix,DY,DZ')
        for q in (.05,.5,.95) if t=='slow_random' or t=='slow_aligned' else [.5]:
            print(q,*(f'{quantiles(a,n=100,method="inclusive")[int(q*100)-1]:.3f}'for a in list(zip(*rows))[1:]))
        if t.startswith('slow'):print('  abs. rates below 50% of Y (-/-) ',*[sum(r[j]<.5 for r in rows)for j in range(1,5)])
    for k in [('slow_aligned',2048,0,d) for d in [-64,0,64,128,512]]:
        print(k,*(round(a,3) for a in result[k]))
if __name__=='__main__':
    first=int(sys.argv[1]) if len(sys.argv)>1 else 151
    res={k:values(v) for k,v in getdirections(first).items()}
    summary(res)
    for group in ('aligned','edge','random'):
        ratios=[]
        for (tag,n,a,d),r in res.items():
            if tag!='slow_'+group:continue
            ref=res['neutral_'+group,n,a,d]
            ratios.append([x/y for x,y in zip(r[-5:],ref[-5:])])
        print(group,len(ratios),'slow/neutral',*names)
        print('below half:',*[sum(a<.50 for a in col) for col in zip(*ratios)])
        print('median:',*[round(med(col),4) for col in zip(*ratios)])
        print('min:',*[round(min(col),4) for col in zip(*ratios)])
    with open('direction-final.csv' if first==151 else 'direction-results.csv','w',newline='')as f:
        w=csv.writer(f); w.writerow(['tag','bytes','src_shift','delta',*[k+'_vs_y' for k in names],'directional_Z_vs_Z',*[k+'_GB_s' for k in names]])
        for k,r in sorted(res.items()):w.writerow([*k,*r])
