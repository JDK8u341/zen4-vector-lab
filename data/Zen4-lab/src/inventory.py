"""Generate a reproducible inventory of the machine runs; no external packages."""
from pathlib import Path
import csv,re
from collections import Counter
def inventory(folder):
    out=[]
    for file in sorted(Path(folder).glob('*.csv')):
        m=re.fullmatch(r'([a-z]+)-([0-9]+)\.csv',file.name)
        if not m:continue
        name,seed=m.group(1),int(m.group(2))
        compiler='clang' if seed in (102,103,112,113,142,143,152,153) else 'gcc'
        with file.open()as f:
            reader=csv.reader(f)
            header=next(reader)
            col=header.index('round')
            groups=Counter()
            cpus=set()
            for r in reader:
                assert len(r)==len(header) and int(r[1])==seed
                cpus.add(int(r[0]))
                groups[int(r[col])]+=1
        assert len(cpus)==1
        assert list(sorted(groups))==list(range(1,len(groups)+1)) and len(set(groups.values()))==1,file.name
        out.append((name,int(seed),cpus.pop(),compiler,len(groups),sum(groups.values()),int(Path(str(file)+'.screen').exists())))
    return sorted(out,key=lambda x:x[1])
if __name__=='__main__':
    data=inventory('.')
    with open('inventory.csv','w',newline='')as f:
        out=csv.writer(f)
        out.writerow('experiment seed cpu compiler rounds data_rows pilot'.split())
        out.writerows(data)
    print(len(data),'files;',sum(r[5] for r in data),'records;',sum(r[-1] for r in data),'pilot files')
