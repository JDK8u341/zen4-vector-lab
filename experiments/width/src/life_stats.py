from stats import *
cpus={111:'gcc',112:'clang',113:'clang',114:'gcc'}
def get_life():
    data=defaultdict(dict)
    for seed in cpus:
        with open(f'life-{seed}.csv') as f:
            rows=list(csv.DictReader(f));assert len(rows)==1152
        for row in rows:
            n=int(row['bytes'])
            key=(cpus[seed],n,int(row['delta']))
            trial=(seed,int(row['round']),row['variant'])
            cells=int(row['width'])*int(row['height'])*int(row['generations'])
            val=cells*int(row['qpc_hz'])/int(row['ticks'])/1e9
            data[key][trial]=val
    return data
order=['rows_y','rows_z','rows_mix','cols_y','cols_z','cols_mix']
def aggregate_life():
    d=get_life()
    for c in ('gcc','clang','all'):
        for n in sorted({key[1] for key in d}):
            for extra in [0,64,512,2048,'all']:
                groups=[g for (comp,size,delta),g in d.items() if (c==comp or c=='all') and n==size and (extra=='all' or extra==delta)]
                for variant in order:
                    def relative(ref):return [x for g in groups for x in rr(g,variant,ref)]
                    sp=[v for g in groups for v in speeds(g,variant)]
                    r=relative(variant.split('_')[0]+'_y')
                    q=quantiles(r,n=4,method='inclusive')
                    yield (c,n,extra,variant,len(sp),med(sp),med(r),q[0],q[2],med(relative('rows_y')),med(relative('rows_'+variant.split('_')[1])))
if __name__=='__main__':
    with open('life-results.csv','w',newline='')as f:
        writer=csv.writer(f); writer.writerow('compiler bytes delta kernel n Gcells_s vs_same_ymm p25 p75 vs_rows_y vs_same_rows'.split())
        for row in aggregate_life():
            writer.writerow(row)
            c,n,d,v,count,gb,r,p25,p75,ry,rv=row
            if d=='all' and c in ('gcc','clang'):
                print(c,n//1024,v,*(f'{x:.2f}' for x in (gb,r,p25,p75,ry,rv)))
