from stats_duel import *
def describe(q):
    l,m,h=quantiles(q,n=4,method='inclusive')
    return f'{m:.4f} [{l:.4f},{h:.4f}] w={sum(r>1 for r in q)}/{len(q)}'
def pairs(cc):
    a=rows('paired_'+cc+'.csv')
    d=defaultdict(lambda:[[],[]])
    for row in a:
        if row['test']=='pair':
            d[row['cpu'],row['block']][int(row['code'])].append(row)
    assert len(d)==72
    for v in d.values():
        assert len(v[0])==len(v[1])==2
        assert len({z['objects'] for z in v[0]+v[1]})==1
    return d,[row for row in a if row['test']=='profile']
def score(d,field='seconds',cpu=None):
    both=[[sum(float(x[field])for x in w)for w in v]for k,v in d.items() if not cpu or k[0]==cpu]
    return [med(512/x for x,y in both),med(512/y for x,y in both)],[x/y for x,y in both]
def profile(prof):
    assert len(prof)==18
    return [med(int(r[field])/float(r['seconds'])*1e-7 for r in prof) for field in ('a_ns','b_ns','four_ns','finish_ns')]
def factors():
    d=defaultdict(dict)
    for row in rows('factor.csv'):
        d['factor',row['cc'],row['cpu'],row['block']][row['code']]=float(row['rate'])
    assert len(d)==48 and all(len(x)==4 for x in d.values())
    return d
def show():
    for cc in ['clang','gcc']:
        d,prof=pairs(cc)
        for field in ('seconds','thread_ticks'):
            s,q=score(d,field)
            print(cc,field,[round(r,1) for r in s],describe(q),[round(med(score(d,field,cpu)[1]),4)for cpu in ['4','8','12']])
        print('profile',profile(prof))
        print('mean gen',sum(int(z['active_pairs'])*2 for z in prof)/18432,'A fill',sum(int(z['active_pairs']) for z in prof)/sum(int(z['a_pairs'])*8 for z in prof))
        print('avg active tiles at entry',sum(int(r['tiles'])for r in prof)/sum(int(r['four_calls'])for r in prof))
        if Path('factor.csv').exists() and len(rows('factor.csv'))==192:
            f=factors()
            for test,base in [('rows','stock'),('logic','stock'),('stream','stock'),('stream','rows')]:
                print(cc,test,base,'%.2f %.2f %.4f [%.4f,%.4f] %d/%d'%metrics(f,cc,'factor',test,None,base))
if __name__=='__main__':show()
