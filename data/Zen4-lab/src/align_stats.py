from stats import *
def alignment():
    groups=defaultdict(list)
    for seed in range(131,135):
        for (tag,n,src,gap),g in read('align-'+str(seed)).items():
            groups[tag.split('_')[0],src%4096-1024,centered(gap)].append(g)
    data={}
    for key,gs in groups.items():
        assert len(gs)==4
        a,b,c=['unal_'+k for k in ['y','z','mix']]
        def val(fn):return med([x for g in gs for x in speeds(g,fn)])
        def relative(fn):return med([x for g in gs for x in rr(g,fn,a)])
        data[key]=[val(a),val(b),val(c),relative(b),relative(c)]
    return data
if __name__=='__main__':
    data=alignment()
    with open('align-results.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow('layout src_shift delta y_gbs z_gbs mixed_gbs z_over_y mix_over_y'.split())
        for key,row in sorted(data.items()):w.writerow([*key,*row])
    for layout in ('slow','neutral'):
        print('layout',layout)
        for d in [-64,-32,-1,0,1,2,8,16,31,32,33,48,62,63,64,65,66,80,95,96,97,112,127,128,129,160,191,192]:
            print(f'{d:4}',*(f'{v:5.2f}' for v in data[layout,0,d]))
        for k in ['z','mix']:
            ds=[-64,-1,0,1,16,32,63,64,65,96,128,192]
            print(k,'ratio to Y',ds)
            for a in [0,1,8,16,31,32,48,63]:
                print(f'{a:2}',*(f'{data[layout,a,d][3 if k=="z" else 4]:.2f}' for d in ds))
