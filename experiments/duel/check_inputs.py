"""Extra checks on paired results, independent of reported rates."""
import csv,sys
from pathlib import Path
from run import schedule
def check(d):
    digests={}
    count=0
    for name,cpu,tag,seed,phase in schedule():
        with (d/(name+'.csv')).open(encoding='utf-8-sig') as f:
            rows=list(csv.DictReader(f))
        for r in rows:
            n=int(r['n'])
            pos=int(r['pos'])
            i=int(r['block'])
            key=(seed+101*i,n) if tag!='chain' else (seed,n*(2*i+1+pos//2))
            assert digests.setdefault(key,r['digest'])==r['digest'],(name,key)
            count+=1
    assert digests[20261226,10000000]=='02a61f1b6a1c8b57'
    assert digests[5162389,1048576]=='a632d04bc96e2e53'
    assert digests[5162390,1048576]=='1e4ab8b4b354bb6b'
    print(count,'observations,',len(digests),'unique (seed, generation) checkpoints match')
if __name__=='__main__':check(Path(sys.argv[1] if len(sys.argv)>1 else 'results'))
