"""Typeset the field report using the captured CSVs."""
from pathlib import Path
from html import escape as E
import re,csv,statistics as stats,math,json
from functools import lru_cache
root=Path(__file__).resolve().parent
out=root.parents[1]/'outputs'
def rows(name):
    with Path(name).open(encoding='utf-8',newline='')as f:return list(csv.DictReader(f))
def tag(s):return f'<code>{E(s)}</code>'
def code(s,lang=''):
    s=E(s.strip())
    return '<pre aria-label="'+E(lang)+'">'+s+'</pre>'
def table(header,body,cl='',left=1):
    def row(r,he=False):
        sym='th' if he else 'td'
        a=[]
        if isinstance(r,str):r=r.split('|')
        for i,k in enumerate(r):
            k=str(k);cn=('lf'if i<left else 'nr')
            if k.startswith('~'):k=k[1:];cn+=' up'
            elif k.startswith('!'):k=k[1:];cn+=' down'
            elif k.startswith('^'):k=k[1:];cn+=' emph'
            a.append(f'<{sym} class="{cn}">{k}</{sym}>')
        return '<tr>'+''.join(a)+'</tr>'
    return f'<div class="twrap {cl}"><table><thead>'+row(header,True)+'</thead><tbody>'+''.join(map(row,body))+'</tbody></table></div>'
def box(h,s,cl=''):
    return f'<div class="box {cl}"><b>{h}</b><div>{s}</div></div>'
def pair(a,b):return f'<div class="pair"><div>{a}</div><div>{b}</div></div>'
def cap(s):return '<div class="caption">'+s+'</div>'
def para(s):return '<p>'+s+'</p>'
def h(s):return '<h3>'+s+'</h3>'
def jump(n,s):return f'<a href="#p{n}" class="jump">{s}</a>'
def href(url,t):return '<a href="'+url+'">'+t+'</a>'
amdurl="https://www.numberworld.org/blogs/2024_8_7_zen5_avx512_teardown/57647_zen4_sog.pdf#page="
def amd(page,sec):return href(amdurl+str(page),'AMD 57647 §'+sec)
def kpi(items):
    return '<div class="kpi">'+''.join(f'<div><strong>{a}</strong><span>{b}</span></div>'for a,b in items)+'</div>'
def chips(s):
    return ''.join('<button class="evidence" type="button" data-find="'+E(w)+'">'+E(w)+'</button>'for w in s.split())
def foot(s):
    return '<span>'+s+'</span>'
pages=[]
def page(section,title,sub,content,link='',sources='',short=None,theme=''):
    pages.append(dict(section=section,title=title,sub=sub,content=content,link=link,sources=sources,short=short or title,theme=theme))
ink='#152c40';green='#007567';orange='#b6451a';slate='#456791';magenta='#8a477f';light='#d5dfe3';mid='#526679'
def svg(w,h,body,alt):
    return f'<svg class="fig" viewBox="0 0 {w} {h}" role="img" aria-label="{E(alt)}" xmlns="http://www.w3.org/2000/svg"><title>{E(alt)}</title>{body}</svg>'
def txt(x,y,t,c=ink,sz=12,anchor='start',weight=450):
    return f'<text x="{x}" y="{y}" font-weight="{weight}" font-size="{sz}" fill="{c}" text-anchor="{anchor}">{E(str(t))}</text>'
def line(x,y,a,b,c=light,w=1,dash=''):
    return f'<line x1="{x}" y1="{y}" x2="{a}" y2="{b}" stroke="{c}" stroke-width="{w}" stroke-dasharray="{dash or "none"}"/>'
def rect(x,y,w,h,c,rx=0):
    return f'<rect x="{x}" y="{y}" width="{max(0,w)}" height="{h}" rx="{rx}" fill="{c}"/>'
def dot(x,y,color,title='',radius=3.8,shape=0):
    if shape%3==0:b=f'<circle cx="{x}" cy="{y}" r="{radius}" fill="{color}" stroke="white" stroke-width="1.25"/>'
    elif shape%3==1:b=rect(x-radius,y-radius,2*radius,2*radius,color)
    else:b=f'<path d="M{x},{y-radius-1} l{radius+1},{radius+1} l{-radius-1},{radius+1} l{-radius-1},{-radius-1}Z" fill="{color}" stroke="white" stroke-width="1"/>'
    return f'<g><title>{E(title)}</title>{b}</g>'
def plot(xs,labs,series,ticks,alt,ht=222,lo=None,hi=None,ref=1,unit='×',band=None,xp=None,notes=None):
    # xs are numeric coordinates or ordinal slots. labs maps index to tick text.
    y0=39;y1=ht-29;x0=49;x1=643
    xp=xp or (lambda a:a)
    X=lambda a:x0+(x1-x0)*(xp(a)-xp(xs[0]))/(xp(xs[-1])-xp(xs[0]))
    lo=ticks[0]if lo is None else lo;hi=ticks[-1]if hi is None else hi
    Y=lambda a:y1-(a-lo)/(hi-lo)*(y1-y0)
    a=''
    if band:
        for l,r in band:a+=rect(X(l),y0,X(r)-X(l),y1-y0,'#fff2e9')
    for t in ticks:
        a+=line(x0,Y(t),x1,Y(t),mid if t==ref else light,1,'5 3' if t==ref else '')
        a+=txt(x0-9,Y(t)+4,(f'{t:.2f}' if unit=='×'else f'{t:g}')+unit,mid,11.2,'end')
    for j,lab in labs.items():
        xx=X(xs[j])
        a+=line(xx,y1,xx,y1+4,mid)
        a+=txt(xx+(9 if j==len(xs)-1 else 0),ht-8,lab,mid,11.7,'middle',500)
    step=630/len(series)
    for j,(label,ys,col) in enumerate(series):
        lx=12+j*step
        a+=line(lx,14,lx+24,14,col,2.5)
        a+=dot(lx+12,14,col,radius=3.8,shape=j)
        a+=txt(lx+32,18,label,ink,12.6,'start',600)
        assert len(xs)==len(ys) and all(lo-.001<=y<=hi+.001 for y in ys),(alt,min(ys),max(ys))
        p=' '.join(f'{X(t):.2f},{Y(y):.2f}'for t,y in zip(xs,ys))
        a+=f'<polyline points="{p}" fill="none" stroke="{col}" stroke-width="2.45" stroke-linejoin="round"/>'
        for t,y in zip(xs,ys):a+=dot(X(t),Y(y),col,f'{label}  ·  {t}  →  {y:.4f}{unit}',3.75,j)
    if notes:
        for x,y,label,cl in notes:a+=txt(X(x),Y(y),label,cl,12,'middle',700)
    return svg(680,ht,a,alt)
def bars(data,maximum,alt,unit='×',decimals=2,base=None,height=30,left=165):
    parts='';ht=len(data)*height+7
    scale=(662-left-70)/maximum
    for i,(label,val,col) in enumerate(data):
        y=height*i+3
        parts+=txt(0,y+height*.65,label,ink,13.2,'start',550)
        parts+=rect(left,y+height*.22,maximum*scale,height*.55,'#eff3f4',2)
        parts+=rect(left,y+height*.22,val*scale,height*.55,col,2)
        parts+=txt(672,y+height*.65,f'{val:.{decimals}f}'+unit,col,13.7,'end',680)
    if base:parts+=line(left+base*scale,1,left+base*scale,ht-1,mid,1.2,'3 3')
    return svg(680,ht,parts,alt)

from evidence import *
def pct(x,n=1):
    return f'{x-1:+.{n}%}'.replace('-','−')
def pc(a,k='rate',n=1):return pct(M(a,k),n)
def high(x,cut=.1):return ('~' if x>=1+cut else '!'if x<=1-cut else '')+pct(x)
def ratio(x): return f'{x:.3f}×'
def gi(a,k='rate'):return f'{Q(a,k,.25):.3f} – {Q(a,k,.75):.3f}'
def ratepct(r):return high(M(r))
def nkey(rows,*keys,dp=3):
    return [f'{M(rows,k):.{dp}f}'for k in keys]
def ab(rows,k,dp=3):return nkey(rows,'A'+k,'B'+k,dp=dp)
def shift(rows,k,dp=3):return ' → '.join(ab(rows,k,dp))
def graph(s):return '<div class="graph">'+s+'</div>'
def col(s,cl='up'):return f'<span class="{cl}text">{s}</span>'
def ch(code):return f'<code>{E(code)}</code>'
def footnote(terms):return '　'.join(jump(n,t) for n,t in terms)
def matrix(nm,v):
    return f'<span class="tagg">{nm}</span> {v}'
amdguide='https://docs.amd.com/r/en-US/57368-uProf-user-guide/'
uprof=href('https://www.amd.com/en/developer/uprof.html','AMD uProf 6.0')
pcmopts=href(amdguide+'4.5.-AMDuProfPcm-Command-Line-Options','AMD 57368 §4.5')
driv=href(amdguide+'13.9.-Migrating-from-AMDuProfSys','AMD 57368 §13.9')
ibs=href(amdguide+'1.2.2.-Instruction-Based-Sampling-IBS','AMD 57368 §1.2.2')
pmuurl='https://raw.githubusercontent.com/torvalds/linux/master/tools/perf/pmu-events/arch/x86/amdzen4/'
perf=href('https://man7.org/linux/man-pages/man2/perf_event_open.2.html','perf_event_open(2)')
lin=href(pmuurl+'cache.json','Linux Zen 4 缓存事件')
mem=href(pmuurl+'memory.json','Linux Zen 4 内存事件')
hist=readc('archive/equal-results.csv' if Path('archive/equal-results.csv').exists() else '../byte/metrics/equal-results.csv')
a0,a1=[filt(hist,tag='k4096_extra_d512_f2_l'+str(i))[0]for i in range(2)]
pri=nat('main')
strict=nat('main',ok=1)
repro=pick('nativefast','orig')
same=pick('same','orig')
vbit=pick('bit')
ab1=by_offset('byone')
ab2=by_offset('shiftone')
def rr(u):return f'{100*u:.1f}%'
def diff(u):return f'{u*100:+.1f}'.replace('-','−')
def bandchart(a,lo,hi,color,title,ht=173):
    left=47;right=659;top=31;down=ht-26
    xx=lambda v:left+(v-min(a))/(max(a)-min(a))*(right-left)
    yy=lambda v:down-(v-.80)/.8*(down-top)
    st=txt(0,15,title,ink,13,'start',620)+txt(663,15,f'{lo} – {hi-1} B',color,13,'end',700)
    st+=rect(xx(lo-.5),top,xx(hi-.5)-xx(lo-.5),down-top,'#e4f4ef'if color==green else'#fff0e7')
    for val in [.8,1,1.2,1.4,1.6]:
        st+=line(left,yy(val),right,yy(val),mid if val==1 else light,1,'5 3'if val==1 else'')+txt(left-8,yy(val)+4,f'{val:.1f}×',mid,11.5,'end')
    for v in sorted(set([min(a),max(a),*range(480 if min(a)<480 else 544,max(a)-14,32)])):
        if xx(v)-left<31 and v>min(a):continue
        st+=line(xx(v),down,xx(v),down+5,mid)+txt(xx(v),ht-6,v,mid,11.5,'middle')
    for d in sorted(a):
        r=a[d];p=M(r)
        q1,q3=Q(r,'rate',.25),Q(r,'rate',.75)
        x=xx(d);y=yy(p)
        assert .8<p<1.6
        st+=line(x,yy(max(.8,q1)),x,yy(min(1.6,q3)),('#acd6c9'if color==green else'#efc1a7'),1.45)
        st+=f'<circle cx="{x}" cy="{y}" r="1.7" fill="{color}"><title>{d} B　{pc(r)}　n={len(r)}</title></circle>'
    return graph(svg(680,ht,st,title))
def interval(rows,labels,lo=.6,hi=1.55):
    left,right=148,574;dy=30
    length=dy*len(rows)+34
    X=lambda t:left+(right-left)*(t-lo)/(hi-lo)
    a=''
    for v in [.6,.8,1,1.2,1.4,1.6]:
        if not lo<=v<=hi:continue
        a+=line(X(v),0,X(v),length-23,mid if v==1 else light,1)
        a+=txt(X(v),length-6,f'{v:.1f}×',mid,11.8,'middle')
    for i,(r,l) in enumerate(zip(rows,labels)):
        y=dy*i+18
        c=green if M(r)>=1.1 else orange if M(r)<=.90 else slate
        a+=txt(2,y+4,l,ink,13.2,'start',550)
        a+=line(X(Q(r,'rate',.25)),y,X(Q(r,'rate',.75)),y,c,3.5)
        a+=dot(X(M(r)),y,c,l+'　'+pc(r),5.8)
        a+=txt(672,y+4,pc(r),c,14,'end',700)
    return graph(svg(680,length,a,'每周期吞吐比，点为中位数，线为四分位区间。'))
