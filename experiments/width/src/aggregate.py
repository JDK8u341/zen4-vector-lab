"""Paired medians for the width, schedule, two-line and prediction experiments."""
from stats import *
import json

def grouped(name,first,howmany=4):
    out=defaultdict(list)
    for i in range(first,first+howmany):
        for (tag,n,a,gap),g in read(f'{name}-{i}').items():
            out[tag.split('_')[0],centered(gap)].append(g)
    for ar in out.values():assert len(ar)==howmany, (name,len(ar))
    return out

def write_summary(name,first,output,fixed=False):
    results={}
    with open(output+'.csv','w',newline='')as f:
        w=csv.writer(f)
        w.writerow(['layout','delta_B','kernel','pairs','ns_per_repeat' if fixed else 'GB_s','ref','ratio','p25','p75','run1','run2','run3','run4'])
        for (tag,d),groups in sorted(grouped(name,first).items()):
            for k in sorted({key[2] for key in groups[0]}):
                if fixed and not k.startswith('tiny_'):continue
                ref='y_copy'
                values=[z for g in groups for z in rr(g,k,ref)]
                q=quantiles(values,n=4,method='inclusive')
                rates=med([64/speed(g,k) for g in groups]) if fixed else med([z for g in groups for z in speeds(g,k)])
                individual=[64/speed(g,k) if fixed else ratio(g,k,ref) for g in groups]
                w.writerow([tag,d,k,len(values),rates,ref,med(values),q[0],q[2],*individual])
                results[tag,d,k]=rates if fixed else med(values)
    return results
def curves():
    data=grouped('holdout',51)
    out={}
    for label in ['slow','neutral']:
        for op in ('copy','constant','pop'):
            for k in (3,5,7,9,11,13,15):
                for direction in ('up','down'):
                    key=f'{direction}{k}_{op}'
                    out[f'{label}_{op}_{k}_{direction}']=[round(med([ratio(g,key,'y_copy') for g in data[label,d]]),6) for d in range(-1024,1025,64)]
    Path('curve.json').write_text(json.dumps(out,separators=(',',':')))
    return out

def pilot():
    rows=[]
    for p in sorted(Path('.').glob('*.csv.screen')):
        stats=defaultdict(list)
        with p.open() as f:
            next(f)
            for row in csv.reader(f):
                seed,i,s,gap,rep,y,z,ref=map(int,row)
                stats[i].append((y/z,y/ref))
        neutral=slow=0
        for v in stats.values():
            assert len(v)==5
            slow+=sum(a<.25 and .75<b<1.35 for a,b in v)>=3
            neutral+=sum(.8<a<1.25 and .75<b<1.35 for a,b in v)>=3
        rows.append([p.name.split('.')[0],len(stats),slow,neutral])
    with open('pilot-results.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow('file candidates slow neutral'.split());w.writerows(rows)
    print('screened',len(rows),min(r[2] for r in rows),max(r[2] for r in rows),'slow, total candidates',sum(row[1]for row in rows))
if __name__=='__main__':
    a=write_summary('matrix',31,'matrix-results')
    b=write_summary('tiny',61,'fixed-results',True)
    c=write_summary('order',41,'order-results')
    for label in ('slow','neutral'):
        print(label,'Y_copy ref')
        for k in 'yy_copy yz_copy zy_copy zz_copy yy_pop yz_pop zy_pop zz_pop zz_constant z_copy_rev z_read z_fill'.split():
            print(k,*[round(a[label,d,k],4)for d in [-64,0,64,128]])
        print(label,'ns')
        for k in 'tiny_zz tiny_zy tiny_yz tiny_yy tiny_st1_0 tiny_st1_63 tiny_mask0 tiny_read tiny_fill'.split():print(k,*[round(b[label,d,k],4)for d in (0,64)])
    v=curves()
    for label in ('slow','neutral'):
        pairs=[(l,x) for l,x in v.items() if l.startswith(label)]
        print(label,len(pairs),'minima matching:',sum(x.index(min(x))==16+(1 if l.endswith('up') else -1)*int(l.split('_')[2])for l,x in pairs))
        print('k5',[(i-16,round(q,2))for i,q in enumerate(v[label+'_copy_5_up']) if i in (15,16,20,21,22,23,24)])
    pilot()
