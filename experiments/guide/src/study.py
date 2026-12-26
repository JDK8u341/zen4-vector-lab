"""Analysis of the captured measurements, using only Python's standard library."""
from pathlib import Path
import csv,re,zipfile,io,statistics,random,math,hashlib
from collections import defaultdict,Counter
from statistics import median
import stats_pair as st
def save(file,header,rows):
    with open(file,'w',newline='',encoding='utf-8')as f:
        w=csv.writer(f);w.writerow(header.split());w.writerows(rows)
def kind(name,s):
    if name in ('nativeint','nativefp','fixfp'):
        return 'clang' if s%10 in (2,3,6,7) else 'gcc'
    if name=='steadyfp':return 'clang'
    if name in ('autofp','autoint'):return 'mixed'
    if name=='bytesc':return 'clang'
    return 'gcc'
def prime(name):
    if name in ('steadyfp','periodic','link','flags'):return 2
    if name in ('confirm','walk','segments','autofp','autoint','bytesg','bytesc','pulse','equal','alignment','rotation','forms'):return 1
    return 0
def minmb(name):return {'registers':64,'fences':16}.get(name,32)
def plan(path):
    result={}
    for l in Path(path).read_text(encoding='ascii').splitlines():
        if not l.strip()or l.startswith('#'):continue
        tag,kb,a,da,sa,b,db,sb=l.split()
        assert tag not in result
        result[tag]=(int(kb)*1024,{'A':(a,da,sa),'B':(b,db,sb)})
    return result
def inventory(raw,plans,dest):
    rows=[]
    for file in sorted(Path(raw).glob('*.csv')):
        m=re.fullmatch(r'([a-z][a-z0-9]*)-([0-9]+)\.csv',file.name)
        if not m:
            assert not re.search(r'-\d+\.csv$',file.name),file
            continue
        name=m[1];s=int(m[2]);conds=plan(plans/(name+'.txt'))
        size=minmb(name)
        counts=Counter();orders=Counter()
        with file.open(newline='') as f:
            info=csv.DictReader(f)
            cpu=start=None
            for n,r in enumerate(info,start=1):
                assert int(r['seed'])==s
                if cpu is None:cpu,start=r['cpu'],r['start_lines']
                assert cpu==r['cpu'] and start==r['start_lines']
                tag=r['tag'];bs,sides=conds[tag]
                assert int(r['bytes'])==bs and (r['fn'],r['extra'],r['step'])==sides[r['side']],(file,tag)
                assert int(r['passes'])==max(1,math.ceil(size*1048576/bs)),(file,tag,size,r['passes'])
                counts[tag,int(r['block'])]+=1
                orders[tag,r['sequence']]+=1
        blocks=max(k[1]for k in counts)
        assert len(counts)==len(conds)*blocks and set(counts.values())=={4}
        assert len(orders)==len(conds)*2 and set(orders.values())=={blocks*2}
        rows.append((name,s,kind(name,s),int(cpu),int(start),blocks,size,prime(name),len(conds),n))
    rows.sort(key=lambda a:a[1])
    assert len({r[1]for r in rows})==len(rows)
    save(dest,'plan seed compiler cpu start_lines blocks minMiB prime contrasts timings',rows)
    print(len(rows),'sessions;',len(set(r[0]for r in rows)),'plans;',sum(r[-1]for r in rows),'timings')
def original(archive,dest):
    times=defaultdict(dict)
    with zipfile.ZipFile(archive)as z:
        for seed in range(181,185):
            with z.open(f'Zen4-lab/raw/leadbyte-{seed}.csv') as f:
                for r in csv.DictReader(io.TextIOWrapper(f,encoding='ascii')):
                    if r['tag']=='read_0' and int(r['bytes'])==67108864:
                        times[seed,int(r['round'])][r['kernel']]=int(r['ticks'])/int(r['qpc_hz'])/int(r['passes'])
    assert len(times)==112
    rows=[]
    for a,b in [('z_read','lead_read_current'),('z_read','lead_read_hot'),('z_read','lead_read_late'),('z_read','y_read'),('y_read','lead_read_current')]:
        values={k:r[a]/r[b]for k,r in times.items()}
        q=statistics.quantiles(values.values(),n=4,method='inclusive')
        groups=[median(v for (s,_),v in values.items()if s==seed)for seed in range(181,185)]
        rates=[median(67108864/r[name]/1e9 for r in times.values())for name in (a,b)]
        rows.append((a,b,len(times),*rates,q[1],q[0],q[2],sum(x>1 for x in values.values()),*groups))
    save(dest/'original.csv','A B rounds A_GBs B_GBs B_over_A p25 p75 wins s181 s182 s183 s184',rows)
def cluster(name,tag,g):
    # Process-level resampling: draw the same number of starts with replacement,
    # taking all blocks from every selected process. Descriptive, conditional
    # on these configurations and the machine; no claim across chips.
    by=defaultdict(list)
    for (s,_),r in sorted(g.items()):by[s].append(r['paired'])
    data=list(by.values())
    rng=random.Random(483574)
    simulated=sorted(median(x for _ in data for x in rng.choice(data)) for trial in range(10000))
    q=statistics.quantiles(simulated,n=40,method='inclusive')
    return (name,tag,len(data),st.summary(g)[3],median(map(median,data)),q[0],q[-1])
highlights={
 'flags':['index_f2_d512_via','index_f2_d512_direct','index_f2_d512_moving','pointer_f0_d512_moving'],
 'forms':[f'k65536_{form}{r}_same'for form in ['index','pointer']for r in [1,4]],
 'rotation':[f'k{k}_d{d}_{op}'for k in [8,65536]for d in [1,32]for op in ['Z','mixed','read']],
 'confirm':['k65536_'+t for t in ('same','hot','late','ymm','mixed','edge','null','far','nop','step')]+['k4096_same','k4096_edge','k4096_null'],
 'equal':['k4096_extra_d512_f2_l0','k4096_extra_d512_f2_l1','k4096_extra_d511_f2_l0','k4096_extra_d511_f2_l1'],
 'steadyfp':['k65536_fix','k65536_pair','k65536_native'],
 'replay':['k65536_seq','k65536_pair2','k65536_null'],
 'bytesg':['g_k8_toY','g_k65536_toY'],'bytesc':['c_k8_toY','c_k65536_toY'],
 'sadlag':['k4096_z_512','k4096_z_511','k4096_z_513']}
def analyze(raw,manifest,dest,legacy):
    dest.mkdir(parents=True,exist_ok=True)
    partitions=defaultdict(set)
    with open(manifest,newline='')as f:
        for row in csv.DictReader(f):
            name=row['plan']
            label=name+'_'+row['compiler']if name in ('nativeint','nativefp','fixfp')else name
            partitions[name,label].add(int(row['seed']))
    clusters=[];n=0
    for (name,label),seeds in sorted(partitions.items()):
        g=st.get(name,seeds,raw)
        st.write(str(dest/label),g);n+=len(g)
        for tag in highlights.get(name,[]):clusters.append(cluster(name,tag,g[tag]))
    save(dest/'resample.csv','plan tag processes pooled_median median_of_processes p025 p975',clusters)
    original(legacy,dest)
    print(n,'contrasts and',len(clusters),'cluster summaries written.')
