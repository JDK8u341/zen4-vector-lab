"""Fast reproduction with AMD uProfPcm on Windows or perf_event_open on Linux."""
import argparse,datetime,sys,subprocess as sp,shutil,os,statistics as st
from pathlib import Path
from tabulate import groups,write,median
def main():
    parser=argparse.ArgumentParser(description='Zen 4 read-only one-bit A/B benchmark')
    parser.add_argument('--cpu',type=int,default=4,help='one logical processor')
    parser.add_argument('--rounds',type=int,default=3,help='independent randomized schedules')
    parser.add_argument('--output',type=Path)
    args=parser.parse_args()
    if args.rounds<1 or args.cpu<0:parser.error('choose non-negative CPU ID and at least 1 round')
    root=Path(__file__).resolve().parent
    out=(args.output or root/('replay-'+datetime.datetime.now().strftime('%Y%m%d-%H%M%S-%f'))).resolve()
    out.mkdir(parents=True,exist_ok=False)
    gcc=shutil.which("gcc")
    if not gcc:sys.exit('A 64-bit gcc installation on PATH is required.')
    def cc(src,name,*options):
        exe=out/(name+('.exe'if os.name=='nt'else ''))
        sp.run([gcc,'-O3','-std=gnu11','-Wall','-Wextra','-mtune=generic',*options,str(root/src),str(root/'loops.S'),'-o',str(exe)],check=True)
        return exe
    os.chdir(root)
    if not (root/'loops.S').exists():sp.run([sys.executable,'make_loops.py'],check=True)
    v=cc('verify.c','verify','-fno-tree-vectorize')
    sp.run([str(v)],check=True)
    if os.name=='nt':
        from native import run
        from align import get,paired
        pcm=Path(os.environ.get('UPROF_PCM',r'C:\Program Files\AMD\AMDuProf\bin\AMDuProfPcm.exe'))
        if not pcm.is_file():sys.exit('Set UPROF_PCM to your installed AMDuProfPcm.exe')
        sp.run([str(pcm),'info','--config','core'],check=True)
        exe=cc('phase.c','phase','-DEXTRA_SEGMENTS')
        for i in range(args.rounds):run(out,'triad','trace',args.cpu,i,str(exe))
        r=get(out,'triad');p=paired(r)
        write(out/'plateaux.csv',r)
        print('Windows user-mode counts on chosen logical CPU, all running tasks.')
        print('Blocks within instruction/marker bounds:',sum(x['ok']for x in p),'/',len(p))
    else:
        from matched import blocks,samples
        import plan
        exe=cc('measure.c','measure','-DEXTRA_SEGMENTS')
        def quick(test):
            for tag,a,b,d,e in [('orig','orig20','orig21',512,512),('reverse','reverse20','reverse21',512,512),
              ('steady','steady20','steady21',512,512),('near','orig20','orig21',511,511),
              ('plainEdge','plain','plain',511,512),('same','orig20','orig20',512,512)]:
                yield tag,4096,a,d,b,e,'trace',64
        plan.cases=quick
        plan.collect(out,'triad',[args.cpu]*args.rounds,16,binary=str(exe))
        r=list(samples(out,'triad'));p=blocks(r)
        print('Linux per-thread, user-only hardware counts. No multiplexing.')
    write(out/'pairs.csv',p)
    print('tag          n   GB/s ratio  cyc ratio    L2/line A  L2/line B   BurstL3 A  BurstL3 B')
    for (k,),v in sorted(groups(p,'tag').items()):
        print(f'{k:10} {len(v):3d}',*[f'{median(v,a):11.4f}'for a in ['speed','rate','AallL2','BallL2','Al2burstL3','Bl2burstL3']])
    print('GB/s ratio = B/A. cyc ratio = cycles per primary line A/B. Above 1 favors B.')
    print('Results:',out)
if __name__=='__main__':main()
