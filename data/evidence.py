"""Recalculate every published result from numeric exports. Standard library, Python >=3.10."""
from pathlib import Path
import collections,csv,hashlib,statistics as st,sys,json,itertools
from summarize import load,sub,brief,rows,write,med
import compare,components,run_pcm,test_logic,sizes
def stat(a):
    b=brief(a)
    b.update(minimum=min(x['fast'] for x in a),maximum=max(x['fast']for x in a),old_seconds=sum(x['old_s']for x in a),
             fast_seconds=sum(x['fast_s']for x in a),busy=med(a,'busy'))
    return b
def verify_hashes(folder=Path('.')):
    path=folder/'SHA256SUMS.txt'
    if not path.exists():return
    for line in path.read_text(encoding='utf-8').splitlines():
        digest,name=line.split('  ',1)
        fn=folder/name
        if not fn.resolve().is_relative_to(folder.resolve()) or hashlib.sha256(fn.read_bytes()).hexdigest()!=digest:
            raise ValueError('File differs from the published copy: '+name)
    print('SHA256 sums verified.')
def analyze():
    if not __debug__:raise ValueError('Run python without -O so that checks are enabled.')
    for mask in range(512):test_logic.inspect(mask)
    active=('short','odd','long','million')
    sources=[('v1','acceptance',active),('max','acceptance_max',active),('repeat','acceptance_r2',('short',)),('endurance','endurance',('ten',))]
    data={}
    hashes={}
    for name,folder,kinds in sources:
        a=data[name]=load(Path(folder),kinds)
        for z in a:
            assert z['digest']==hashes.setdefault((z['generations'],z['seed']),z['digest'])
            assert z['old']>0 and z['fast']>0
        ms=sub(a,kind='million')
        if 'million'in kinds:
            assert len(ms)==6 and all({v['first'] for v in ms if v['cpu']==c}=={'old','fast'}for c in (4,8,12))
        print(folder,len(a),'verified pairs')
    table={}
    for cc in ['clang','gcc']:
        for name,a in data.items():
            for k in ('short','long','million','ten'):
                t=sub(a,cc=cc,kind=k)
                if t:table[f'{name}_{cc}_{k}']=stat(t)
        table['both_'+cc+'_short']=stat(sub(data['max']+data['repeat'],cc=cc,kind='short'))
    m=sub(data['max'],kind='million')
    # Verify independent scalar checks were completed for both implementations.
    for target in ('clang','gcc','linux'):
        assert '1080 guarded cases' in Path('art','verify-'+target+'.txt').read_text(encoding='utf-8')
        assert '3768 guarded cases, 11037 board checks' in Path('art','verify-all-'+target+'.txt').read_text(encoding='utf-8')
    # Regroup crossovers and ablations. Do not modify the original exports.
    cross=compare.analyze(Path('cross'),strict=True,save=False)
    parts=components.summarize(Path('parts'))
    pmc=run_pcm.summarize(export=False)
    size_rows=sizes.summarize()
    return dict(table=table,sizes=size_rows,ten=data['endurance'][0],million=m,cross=cross,parts=parts,pmc=pmc,matched=sum(map(len,data.values()))+sum(t["n"]for t in size_rows))
def report(d,path):
    def show(x):
        if isinstance(x,float):return round(x,8)
        if isinstance(x,dict):return {k:show(v)for k,v in x.items()}
        if isinstance(x,list):return [show(v)for v in x]
        return x
    templ=Path('life-template.html').read_text(encoding='utf-8')
    assert templ.count('__LIFE_EMBED__')==1
    text=templ.replace('__LIFE_EMBED__',json.dumps(show(d),ensure_ascii=False,separators=(',',':')))
    path.write_bytes(text.encode('utf-8'))
if __name__=='__main__':
    verify_hashes()
    d=analyze()
    for k,v in d['table'].items():
        print(k,v['samples'],'old/fast %.2f %.2f Gcell/s, change %+.1f%%, aggregate %.2f, over 200 %d'%
                (v['old'],v['fast'],(v['ratio']-1)*100,v['aggregate_fast'],v['over200']))
    print('PASS.',d['matched'],'pairs plus',sum(x['n']for x in d['cross']),'four-way groups.')
    if len(sys.argv)>1:report(d,Path(sys.argv[1]))
