from pcm import *
import wide
from ref.events import events,sets
events['l2burstMem']=0x0872
sets['burstmem']='l2burstL3 l2burstMem l2fillCCX l2fillMem'
sets['origins']='allL2 allCCX allMem l2miss'
def geometry(test,fn,kib):
    if test in ('stride','stride2'):
        s=int(fn[10])
        return 3.5+19/(kib*16/s),s
    if test=='breaks':
        return 9+3/int(fn[3])+(fn[5:-1] not in ('reuse','same','ring'))+24/(kib*16),1
    if test=='wide':
        return (1 if fn[3]=='z' else 2)*(6.75 if fn[4]=='m'else 9.75)+21/(kib*16),1
    if test=='pack':
        import pack
        return pack.perline(fn,kib),1
    if test=='record':
        import record
        return record.expected(fn,kib),3
    raise KeyError(test)
def unpack(p,trim=17,shift=0):
    test,g,cpu,rep=p.stem.split('-')
    rows=[{k:int(x)for k,x in r.items()}for r in load(p.with_suffix('.counts'))]
    phases,progress,done,finish=decode(p)
    off,quality=align(phases,rows,done,finish);off+=shift
    for r in phases:
        tag,i,j,side=r['label'].split(':')
        expect,s=geometry(test,r['fn'],r['kib'])
        xy=[(r['begin'],0),*progress[r['j']],(r['end'],r['passes'])]
        mid=[v for v in rows if v['start']>=r['begin']+off+trim and v['t']<=r['end']+off-trim and v['t']>v['start']]
        assert mid,(p,tag)
        passes=where(mid[-1]['t']-off,xy)-where(mid[0]['start']-off,xy)
        work=passes*r['kib']*16/s
        ins=sum(w['ins']for w in mid)
        assert ins>0 and work>0
        row=dict(tag=tag,run=int(i),cpu=int(cpu),group=g,side=int(side),seq=int(j),fn=r['fn'],wins=len(mid),offset=off,quality=quality,err=ins/(work*expect)-1)
        row['sweeps']=r['passes']
        row['units_ms']=(r['kib']*16/s)*r['passes']/(r['end']-r['begin'])
        # Retired-instruction normalization. The progress check is independent.
        for k in names(g)[1:]:row[k]=sum(w[k]for w in mid)*expect/ins
        yield row
def blocks(test,trim=17,shift=0,write=True):
    phases=[r for p in sorted(Path('raw/pcm').glob(test+'-*.marks'))for r in unpack(p,trim,shift)]
    assert phases
    if write:save('result/pcm-'+test+'-phases.csv',phases)
    out=[]
    for (tag,i,cpu,g),v in sorted(grouped(phases,'tag','run','cpu','group').items()):
        assert [x['seq'] for x in v]==list(range(4))
        assert ''.join(str(x['side'])for x in v) in ('0110','1001')
        row=dict(tag=tag,run=i,cpu=cpu,group=g,first=v[0]['side'],worst=max(abs(x['err'])for x in v))
        for j,lab in enumerate('AB'):
            u=[x for x in v if x['side']==j]
            for k in ['units_ms',*names(g)[1:]]:
                row[lab+k]=math.sqrt(math.prod(x[k]for x in u)) if k in ['cyc','units_ms']else med(u,k)
        row['speed']=row['Bunits_ms']/row['Aunits_ms']
        row['rate']=row['Acyc']/row['Bcyc']
        out.append(row)
    if write:save('result/pcm-'+test+'-pairs.csv',out)
    return out
def report(test='stride'):
    v=blocks(test)
    detail=[]
    for (tag,),rr in sorted(grouped(v,'tag').items()):
        row=dict(tag=tag,n=len(rr),worst=max(x['worst']for x in rr),over3=sum(x['worst']>0.03 for x in rr))
        for k in ('rate','speed','Acyc','Bcyc'):
            row[k]=med(rr,k)
        for (g,),w in grouped(rr,'group').items():
            for h in 'AB':
                for c in names(g)[2:]:row[h+c]=med(w,h+c)
                if g=='fill':row[h+'fill']=med([{**r,'both':r[h+'l2fillCCX']+r[h+'l2fillMem']}for r in w],'both')
        print(tag,len(rr),*[round(row[k],3)for k in ('rate','speed','worst')],row.get('over3'))
        detail.append(row)
    save('result/pcm-'+test+'.csv',detail)
    return detail
if __name__=='__main__':report(*sys.argv[1:])
