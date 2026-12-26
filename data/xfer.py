"""Native application test. Executables are built with GCC and Clang."""
import sys,subprocess as sp,statistics as st
from pathlib import Path
from matched import read,groups,write,geo,median
def run():
    out=Path('transfer');out.mkdir(exist_ok=True)
    for j,cpu in enumerate((4,10,12,8,14,6,12,4)):
        for cc in (['gcc','clang']if j%2==0 else ['clang','gcc']):
            f=out/f'{cc}_{j}.csv'
            if f.exists():continue
            with f.open('wb')as w:
                sp.run([str(Path('transfer-'+cc+'.exe').resolve()),str(cpu),'9'],stdout=w,check=True)
            print(f,flush=True)
def tab():
    out=[]
    for f in sorted(Path('transfer').glob('*.csv')):
        cc,j=f.stem.split('_')
        rows=read(f)
        assert len(rows)==9*24*4 and cc in ('gcc','clang')
        for (k,d,rep),v in groups(rows,'kib offset rep').items():
            assert len(v)==4 and len(set((r['dense'],r['sparse'])for r in v))==1
            a,b=[geo([r['GBs']for r in v if r['side']==s])for s in (0,1)]
            out.append(dict(cc=cc,run=int(j),cpu=v[0]['cpu'],kib=k,offset=d,rep=rep,A=a,B=b,speed=b/a))
    write('transfer-blocks.csv',out)
    for (cc,k),v in sorted(groups(out,'cc kib').items()):
        print(cc,k,*[round(median([x for x in v if x['offset']==d],'speed'),3)for d in (0,1,32)])
if __name__=='__main__':
    if 'collect'in sys.argv:run()
    tab()
