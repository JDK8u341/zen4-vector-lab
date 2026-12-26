"""Consistency checks and compact readouts derived from the archived observations."""
from stats import *
def rows(name):
    with open(name+'.csv',encoding='utf-8')as f:return list(csv.DictReader(f))
def dump(name,header,data):
    with open(name+'.csv','w',newline='')as f:
        w=csv.writer(f);w.writerow(header.split());w.writerows(data)
def directions():
    r=rows('direction-final')
    vals={(x['tag'],int(x['src_shift']),int(x['delta'])):x for x in r if x['tag']!='regular'}
    names=['app_y','app_z','app_mix','app_diry','app_dirz']
    short=[]
    for typ in ['aligned','edge','random']:
        for k in names:
            v=[]
            for (group,a,d),x in vals.items():
                if group!='slow_'+typ:continue
                ref=vals['neutral_'+typ,a,d]
                v.append(float(x[k+'_GB_s'])/float(ref[k+'_GB_s']))
            short.append([typ,k,len(v),sum(a<.5 for a in v),med(v),min(v)])
    dump('matched-results','type kernel layouts below_half slow_over_neutral minimum',short)
    print('Random layouts under 50% of matched controls (Y,Z,split,DY,DZ):',*[row[3] for row in short if row[0]=='random'])
    for key in [('slow_aligned',0,64),('neutral_aligned',0,64)]:
        r=vals[key]
        print(key,'directional Z/Z',r['directional_Z_vs_Z'],'GB/s',*[round(float(r[x+'_GB_s']),3)for x in names])
def forecasts():
    h=rows('holdout-results')
    for label in ('slow','neutral'):
        group=[r for r in h if r['layout']==label]
        hits=sum(int(r['measured_B'])==int(r['predicted_B'])for r in group)
        print(label,hits,'/',len(group),'neighbor,target,neighbor',*[round(med(float(r[q])for r in group),4)for q in ('ratio_one_line_earlier','ratio_at_predicted','ratio_one_line_later')])
    data=rows('natural-results')
    out=[]
    for offsets in [[64,4160],[0],[64],[128],[192],[4160]]:
        subset=[r for r in data if int(r['extra_B']) in offsets]
        counts=Counter((float(r['prediction'])<.4,float(r['copy_ratio'])<.4)for r in subset)
        print('offsets',offsets,'TP FP FN TN',*[counts[p] for p in [(1,1),(1,0),(0,1),(0,0)]])
        for affected in range(3):
            group=[r for r in subset if int(r['affected'])==affected]
            if not group:continue
            vals=[med(float(r[k]) for r in group)for k in ['prediction','copy_ratio','pop_ratio','join_ratio','mix_pop_ratio','rev_pop_ratio']]
            if len(offsets)>1:print(affected,len(group),*[round(v,4)for v in vals])
            out.append(['+'.join(map(str,offsets)),affected,len(group),*vals])
    dump('natural-summary','offset_set affected cases predicted copy pop join mixedpop reversepop',out)
def basic():
    out=[]
    for series,seeds in [('basic',range(11,17)),('pages',range(21,24))]:
        for seed in seeds:
            ds=read(series+'-'+str(seed))
            for (tag,n,start,gap),group in sorted(ds.items()):
                d=gap-BASE
                for k in ['z_copy','z_copy_rev']:
                    r=rr(group,k,'y_copy')
                    out.append((series,seed,n,start,d,k,len(r),med(r),speed(group,k),speed(group,'y_copy')))
            if series=='pages':
                subset=[r for r in out if r[1]==seed and r[2]==4096 and r[4]==64 and r[5]=='z_copy']
                print(seed,'single-page tests below 45%',sum(r[7]<.45 for r in subset),'/',len(subset))
    dump('unselected-results','experiment seed bytes start extra_B kernel rounds relative_to_y_copy GB_s y_copy_GB_s',out)
def per_run():
    # Compare like offsets and like methods before summarizing per-run rates.
    out=[]
    for seed in range(151,155):
        allgroups=read('direction-'+str(seed))
        groups={(tag,start%4096-1024,centered(gap)):v for (tag,n,start,gap),v in allgroups.items() if tag!='regular'}
        p=[]
        for k in ('app_y','app_z','app_mix','app_diry','app_dirz'):
            for typ in ['aligned','edge','random']:
                v=[speed(g,k)/speed(groups['neutral_'+typ,a,d],k)
                   for (tag,a,d),g in groups.items() if tag=='slow_'+typ]
                x=sum(z<.5 for z in v)
                out.append([seed,typ,k,len(v),x,med(v),min(v)])
                if typ=='random':p.append(x)
        print('seed',seed,'under half, random:',*p)
    dump('matched-runs','seed type kernel layouts below_half median minimum',out)
if __name__=='__main__':
    from collections import Counter
    print('Unselected cases');basic()
    forecasts();directions();per_run()
    samples=rows('inventory')
    print(len(samples),'runs',sum(int(r['data_rows'])for r in samples),'data rows')
    print('The first setup phase is excluded. Each layout-stage row contains four timings.')
