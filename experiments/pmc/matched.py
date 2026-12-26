"""Paired estimates. No timing outliers removed. A single block contains 4 calls."""
from tabulate import *
from events import names
def samples(root,test):
    for f in sorted(Path(root).glob(test+'_*.csv')):
        for r in read(f):
            t,run,j=r['label'].rsplit(':',2)
            r.update(tag=t,run=int(run),rep=int(j))
            l=r['passes']*r['kib']*16
            r['lines']=l
            if r.get('running'):
                assert r['running']==r['enabled']
                for i,k in enumerate(names(r['group'])):r[k]=r['c%d'%i]/l
                r['ipc']=r['ins']/r['cyc']
                r['mismatch']=100*(r['ins']/ip(r['fn'])-1)
                if 'mabSum'in r:r['MAB']=r['mabSum']/r['cyc']
            yield r
def geo(v):
    return math.exp(S.mean(math.log(x) for x in v)) if all(x>0 for x in v) else 0
def blocks(rows):
    out=[]
    for (tag,g,run,j),b in groups(rows,'tag group run rep').items():
        assert len(b)==4 and sorted(x['seq'] for x in b)==[0,1,2,3]
        a,d=([x for x in b if x['side']==s]for s in (0,1))
        assert len(a)==len(d)==2
        r=dict(tag=tag,group=g,run=run,rep=j,cpu=a[0]['cpu'],line=a[0]['line'],kib=a[0]['kib'],
               fnA=a[0]['fn'],fnB=d[0]['fn'],dA=a[0]['delta'],dB=d[0]['delta'],first=b[0]['side'])
        for key in ['GBs','cyc','ipc','ins','MAB',*names(g)[2:]]:
            if key in a[0]:
                r['A'+key],r['B'+key]=[geo([z[key] for z in v]) if key in ['cyc','ipc','GBs']else S.mean(z[key] for z in v) for v in (a,d)]
        r['speed']=r['BGBs']/r['AGBs']
        if 'Acyc' in r:r['rate']=r['Acyc']/r['Bcyc']
        out.append(r)
    return out
def show(b,keys='speed rate AallL2 BallL2 Al2burstHit Bl2burstHit Al2burstL3 Bl2burstL3',by='tag'):
    for k,v in groups(b,by).items():
        print(*k,len(v),*['%.4f'%median(v,key) if any(key in x for x in v)else '-' for key in keys.split()])
if __name__=='__main__':
    root,test=sys.argv[1:3]
    rows=list(samples(root,test));b=blocks(rows);write(Path(root)/(test+'-blocks.csv'),b)
    print(len(rows),len(b))
    if test=='bit':overview(rows,'','main')
    if test=='calibrate':show(b,'Ains Acyc AallL2 AallCCX AallMem Aall Asplit64 Ald')
    elif test!='bit':show(b)
