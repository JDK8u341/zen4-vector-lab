"""Native end-to-end comparison, equal outputs, counterbalanced order."""
import subprocess as sp,os,sys,csv,re,statistics as st
from pathlib import Path
from tabulate import write,read,median,groups
from matched import geo
def build():
    for name,cc,extra in [('gcc','g++',[]),('clang','clang++',[]),('scalar','g++',['-DZ4_SUM_SCALAR_ONLY'])]:
        exe=Path('fusion-'+name+'.exe').resolve()
        sp.run([cc,'-std=c++17','-O3','-mtune=znver4','-Wall','-Wextra',*extra,'fusion.cpp','-o',str(exe)],check=True)
        status=sp.check_output([str(exe)],text=True)
        Path('fusion-'+name+'-checks.txt').write_text(status)
        print(name,status.strip())
        if extra:continue
        text=sp.check_output(['objdump','-dw','-C','-Mintel',str(exe)],text=True)
        extract(name,text)
def extract(name,text):
    ops={}
    for line in text.splitlines():
        m=re.match(r'^\s*([a-f0-9]+):\s+((?:[a-f0-9]{2}\s+)+)(\S.*)$',line)
        if m:ops[int(m[1],16)]=(m[2].strip(),m[3])
    candidates={}
    for at,(bs,op)in ops.items():
        m=re.match(r'j(?:ne|nz|b|nae|a|ae)\s+(?:0x)?([a-f0-9]+)',op)
        if not m:continue
        start=int(m[1],16)
        if start>=at or at-start>1500 or start not in ops:continue
        batch=[(p,*ops[p])for p in range(start,at+1)if p in ops]
        v=[ins for _,__,ins in batch if 'vpsadbw' in ins]
        if not v:continue
        f='fuse256body'if 'ymm'in v[0]else 'body' if any('movzx'in t for _,__,t in batch) else 'fuse512body'
        if f not in candidates or len(v)>candidates[f][0]:candidates[f]=(len(v),batch)
    if len(candidates)!=3:raise ValueError(list(candidates))
    dump=[]
    for f,(v,z)in sorted(candidates.items()):
        dump.append(f+'\n')
        for at,bs,op in z:dump.append(f' +{at-z[0][0]:04x} {bs:<41} {op}\n')
        print(f,'vpsadbw',v,'instructions',len(z),'memory operands',sum('PTR ['in op for _,__,op in z),flush=True)
    Path('fusion-'+name+'-bodies.txt').write_text(''.join(dump))
def collect():
    root=Path('fusion');root.mkdir(exist_ok=True)
    for j,c in enumerate([10,6,4,12,8,14,2,0]):
        for cc in (['gcc','clang'] if j%2==0 else ['clang','gcc']):
            dest=root/f'{cc}_{j}.csv'
            if dest.exists():raise FileExistsError(dest)
            with dest.open('wb') as out:
                sp.run([str(Path('fusion-'+cc+'.exe').resolve()),str(c),'12'],stdout=out,check=True)
            print(dest,flush=True)
def summary():
    z=[];res=[]
    for path in sorted(Path('fusion').glob('*.csv')):
        cc,j=path.stem.split('_')
        src=read(path)
        assert len(src)==12*24*8
        for (k,d,rep),b in groups(src,'kib offset rep').items():
            assert len(b)==8 and len({(v['dense'],v['sparse'])for v in b})==1
            seq=[v['mode']for v in b]
            assert sorted(seq[:4])==list(range(4)) and seq==seq[::-1]
            a,s,y,w=[geo([v['GBs']for v in b if v['mode']==i])for i in range(4)]
            z.append(dict(cc=cc,run=int(j),cpu=b[0]['cpu'],kib=k,offset=d,rep=rep,first=seq[0],direct=a,shifted=s,fused256=y,fused512=w,
                            shiftedDirect=s/a,ymmDirect=y/a,zmmDirect=w/a,zmmYmm=w/y,zmmShifted=w/s))
    for (cc,k,d),b in sorted(groups(z,'cc kib offset').items()):
        row=dict(cc=cc,kib=k,offset=d,n=len(b))
        for key in ['direct','shifted','fused256','fused512','shiftedDirect','ymmDirect','zmmDirect','zmmYmm','zmmShifted']:
            row[key]=median(b,key)
        for key in ['zmmDirect','zmmYmm','zmmShifted']:
            row[key+'Wins']=sum(v[key]>1 for v in b)
            row[key+'RunWins']=sum(median(zz,key)>1 for zz in groups(b,'run').values())
        if d==0:print(cc,k,*(round(row[key],3)for key in ['direct','shifted','fused256','fused512','shiftedDirect','zmmDirect','zmmYmm','zmmShifted']))
        res.append(row)
    Path('results').mkdir(exist_ok=True)
    write('fusion-blocks.csv',z);write('results/fusion.csv',res)
if __name__=='__main__':
    if 'build'in sys.argv:build()
    if 'run'in sys.argv:collect()
    if 'summary'in sys.argv:summary()
