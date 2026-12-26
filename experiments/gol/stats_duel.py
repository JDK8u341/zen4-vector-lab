from statistics import median as med,quantiles
from collections import defaultdict
import csv,random,math,sys,gzip,hashlib,json
from pathlib import Path
def rows(p):
    with open(p,newline='')as f:return list(csv.DictReader(f))
def read():
    found=defaultdict(dict)
    for row in rows('cli.csv'):
        key=(row['test'],row['cc'],row['cpu'],row['block'])
        found[key][row['code']]=float(row['rate'])
        if key[0]=='soup':
            assert row['digest']==hashlib.sha256(gzip.decompress(Path(row['seed']+'census.json.gz').read_bytes())).hexdigest()
    assert len(found)==108 and all(len(v)==3 for v in found.values())
    for cc in ('clang','gcc'):
        f=Path('core_'+cc+'.csv')
        if not f.exists():continue
        for row in rows(f):
            test='torus'+row['gens'] if row['test']=='torus' else 'stage'
            key=(test,cc,row['cpu'],row['block'])
            found[key]={'stock':float(row['original']),'challenger':float(row['challenger'])}
    return found
def metrics(data,cc,test,variant='challenger',cpu=None,base='stock'):
    pairs=[(row[base],row[variant])for (tt,compiler,id,n),row in data.items() if cc==compiler and test==tt and (not cpu or cpu==id)]
    a,b=zip(*pairs)
    ratios=[y/x for x,y in pairs]
    lo,_,hi=quantiles(ratios,n=4,method='inclusive')
    return (med(a),med(b),med(ratios),lo,hi,sum(x>1 for x in ratios),len(a))
def main():
    data=read()
    for test in sorted(set(k[0]for k in data)):
        for cc in ['clang','gcc']:
            for variant in (('logic','stream')if test in ['bench','soup']else ['challenger']):
                a,b,r,l,h,w,n=metrics(data,cc,test,variant)
                print('%8s %5s %-10s %7.2f %7.2f %+.2f%% [%+.1f,%+.1f] %2d/%2d'%(test,cc,variant,a,b,100*(r-1),100*(l-1),100*(h-1),w,n),' '.join('%+.1f'%(100*(metrics(data,cc,test,variant,i)[2]-1)) for i in '4 8 12'.split()))
    print('unique soups,stabilized,promoted,objects',*[sum(d[k]for d in [json.loads(gzip.decompress(f.read_bytes()))for f in Path('.').glob('zen4duel*census.json.gz')])for k in ('soups','stage_a_stabilized','stage_b_promoted','total_objects')])
if __name__=='__main__':main()
