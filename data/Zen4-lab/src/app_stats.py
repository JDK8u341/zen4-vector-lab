from stats import *
def analyze_apps(runs):
    data=many(*['application-'+str(i) for i in runs]); batches=defaultdict(list)
    for (tag,n,start,gap),g in data.items():
        d=centered(gap) if tag!='large_app' else gap-BASE
        batches[tag,n,d].append(g)
        if tag=='large_app':batches[tag,n,'all'].append(g)
    out={}
    for key,groups in batches.items():
        for pre in ['app_','sum_']:
            for k in ['y','z','mix','nt','rev']:
                f=pre+k
                r=[a for g in groups for a in rr(g,f,pre+'y')]
                speedlist=[a for g in groups for a in speeds(g,f)]
                q=quantiles(r,n=4,method='inclusive')
                vsz=[a for g in groups for a in rr(g,f,pre+'z')]
                out[key+(f,)]=(len(r),med(speedlist),med(r),q[0],q[2],med(vsz))
    return out
if __name__=='__main__':
  with open('application-results.csv','w',newline='') as f:
    w=csv.writer(f);w.writerow('compiler layout bytes delta kernel samples GB_s vs_ymm p25 p75 vs_zmm'.split())
    for c,runs in [('GCC',[101,104]),('Clang',[102,103]),('combined',list(range(101,105)))]:
        a=analyze_apps(runs)
        for key,row in a.items():w.writerow([c,*key,*row])
        print(c,'Y Z MIX NT REV + readback')
        for tag,n,d in [('slow_app',2048,64),('neutral_app',2048,64),*(('large_app',n,'all') for n in [8192,256*K,4*M,16*M,64*M])]:
            print(tag,n,d,*(f'{a[tag,n,d,prep+k][2]:.3f}' for prep in ['app_','sum_']for k in ['y','z','mix','nt','rev']),f"{a[tag,n,d,'app_mix'][-1]:.2f} mix vs z")
