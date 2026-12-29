"""Collect independent measurements into a new directory; use --rest for the remaining cases."""
from pathlib import Path
import sys,csv,subprocess as sp
from statistics import median
def schedule():
    yield 'short4',4,'short',5162389,0
    yield 'chain',4,'chain',20261226,0
    for i,cpu in enumerate((6,8,12,4)):
        phase=(i+1)%2
        if cpu!=4:yield 'short'+str(cpu),cpu,'short',5162389,phase
        yield 'control'+str(cpu),cpu,'control',5162389,phase
    for i,cpu in enumerate((4,8,6,12)):
        yield 'long'+str(cpu),cpu,'long',5162389+i//2,i%2
def run(out,rest=False):
    out.mkdir(parents=True,exist_ok=True)
    for name,cpu,tag,seed,phase in list(schedule())[2 if rest else 0:]:
        f=out/(name+'.csv')
        with f.open('xb')as csvout:
            sp.run(['bin/duel.exe',str(cpu),tag,str(seed),str(phase),'0'],stdout=csvout,check=True)
        rows=list(csv.DictReader(f.open()))
        print(name,len(rows),'legs',flush=True)
if __name__=='__main__':run(Path(sys.argv[1]if len(sys.argv)>1 else 'fresh'),'--rest'in sys.argv)
