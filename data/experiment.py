"""Run on Windows x64. Only the current process and its children are pinned."""
import subprocess as sp,ctypes as ct,sys,os,hashlib,itertools,json,gzip,csv,random,re
from pathlib import Path
k=ct.WinDLL("kernel32",use_last_error=True)
k.GetCurrentProcess.restype=ct.c_void_p
def pin(cpu):
    if not k.SetProcessAffinityMask(ct.c_void_p(k.GetCurrentProcess()),ct.c_size_t(1<<cpu)):
        raise ct.WinError(ct.get_last_error())
def timed(cmd,cpu):
    p=sp.Popen(list(map(str,cmd)),stdout=sp.PIPE,stderr=sp.PIPE,text=True,errors='replace')
    mask,system=ct.c_size_t(),ct.c_size_t()
    ok=k.GetProcessAffinityMask(ct.c_void_p(int(p._handle)),ct.byref(mask),ct.byref(system))
    out,err=p.communicate(timeout=120)
    if p.returncode or not ok or mask.value!=1<<cpu:
        raise RuntimeError((cmd,p.returncode,mask.value,out[-600:],err[-600:]))
    return out
def run(which,cc,code,cpu,seed):
    exe=Path(cc)/(code+'.exe')
    args=[exe,which,'--rule','B3/S23','--threads','1']
    if which=='bench':
        s=timed(args+['--soups',8192,'--gens',256],cpu)
        m=re.search(r'elapsed=([\d.]+)s throughput=([\d.]+) Gcell-steps/s \(chk=(0x[0-9a-fA-F]+)\)',s)
        assert 'tier=B3S23Fast' in s and m and 'final_pop=188' in s,s
        t,r,h=m.groups()
        return [r,t,h,0,0,0]
    f=Path(cc)/'duel_census.json'
    if f.exists():f.unlink()
    timed(args+['--backend','cpu','-s',seed,'--sym','C1','-n',1024,'--sample-count',1024,'--json',f],cpu)
    d=json.loads(f.read_bytes())
    r=d.pop('soups_per_sec'); t=d.pop('elapsed_sec')
    assert d['seed']==seed and d['max_gen']==25000 and len(d['sample_censuses'])==len(d['sample_indices'])==d['soups']==1024
    b=json.dumps(d,sort_keys=True,separators=(',',':')).encode()
    gold=Path(seed+'census.json.gz')
    if not gold.exists():gold.write_bytes(gzip.compress(b,mtime=0))
    if gzip.decompress(gold.read_bytes())!=b:raise ValueError(('different census',cc,code,seed))
    return [r,t,hashlib.sha256(b).hexdigest(),d['stage_a_stabilized'],d['stage_b_promoted'],d['total_objects']]
def main():
    rng=random.Random(8745)
    with open('cli.csv','w',newline='') as f:
        w=csv.writer(f); w.writerow('test cc cpu block seed pos code rate seconds digest stabilized promoted objects'.split())
        for cpu in [4,8,12]:
            pin(cpu)
            for cc in ('gcc','clang'):run('bench',cc,'stock',cpu,'')
            for which,repeat in [('bench',1),('soup',2)]:
                blocks=[]
                for cc in ['clang','gcc']:
                    for i in range(repeat):
                        perms=list(itertools.permutations(('stock','logic','stream')));rng.shuffle(perms)
                        blocks+= [(cc,6*i+j,perm) for j,perm in enumerate(perms)]
                rng.shuffle(blocks)
                for cc,n,perm in blocks:
                    seed='zen4duel_%02d_'%(n%6) if which=='soup' else 'bench'
                    for pos,code in enumerate(perm):
                        data=run(which,cc,code,cpu,seed)
                        if which=='bench' and data[2]!='0x1806004030e717':raise ValueError(data)
                        w.writerow([which,cc,cpu,n,seed,pos,code]+data)
                        f.flush()
                print(cpu,which,'ok',flush=True)
if __name__=='__main__':main()
