"""Build the offline Chinese document. No external assets or requests."""
from story import *
from practice import compose
from events import events
compose()
from boundaries import extend
extend()
assert len(pages)==25
dest=Path(sys.argv[1]) if len(sys.argv)>1 else out
dest.mkdir(exist_ok=True,parents=True)
labels={
 'spacing':'插入额外读取','padload':'加载条数计数','padrepeat':'间隔复测','edge':'偏移边界对照','main':'原始一比特','triad':'反向与就绪对照','nativefast':'短计时','bit':'原始对照','same':'固定代码地址',
 'step':'偏移边界','span':'主流大小','chunks':'跳段遍历','role':'顺序与依赖位置','width':'读宽',
 'byone':'逐字节','shiftone':'交换读序后逐字节','slide':'移动共同起点','hold':'预测复测','recheck':'例外复测',
 'walk':'正向与倒序','app':'有输出的汇编','perm':'指令重排','order':'排列穷举','samehint':'T0 单独改参数',
 'hint':'预取与 LEA','functional':'可校验运算','ma':'跨行事件校准','misaligned':'非对齐读',
 'sizing':'工作集','segment':'分段','lag':'延迟来源','lags':'地址链与掩码','delays':'等值地址链',
 'treat':'替代指令','ctrl':'各项对照','distance':'远近距离','calibrate':'校准','cal':'校准',
 'cg':'GCC 基准','cc':'Clang 基准','cgu':'GCC 展开','ccu':'Clang 禁展开','fg':'GCC 融合抽样','fc':'Clang 融合抽样',
 'split':'事件掩码核验'}
for t in ['loads1','loads2','loads3','loadx0','loadx1','loadx2','loadx3']:labels[t]='附加载荷探索'
eventlabel={'pfL2':'预取命中 L2','pfL3':'预取在 L3 命中','pfMem':'预取在 L3 未命中','l2burstL3':'Burst 去 L3','l2burstHit':'Burst 在 L2 命中',
            'l2strHit':'Stream 在 L2 命中','l2strL3':'Stream 去 L3','allL2':'本地 L2 填充','allCCX':'同 CCX 填充','allMem':'本地内存或 I/O 填充',
            'mabSum':'MAB 槽位·周期','MAB':'MAB 平均占用','ld':'加载派发','ops':'退休操作','br':'退休分支','brmp':'退休误预测分支',
            'lqFull':'加载队列停顿周期','sqFull':'存储队列停顿周期','notReady':'队首未完成周期','l2hit':'L2 数据请求命中','l2miss':'L2 数据请求未命中',
            'swFill':'软件预取填充','demand':'需求填充','hw':'硬件预取填充','dmL2':'本地 L2 需求填充','dmCCX':'同 CCX 需求填充',
            'split64':'47.01 校准未通过'}
def enc(v):return f'{((v>>32)<<8)+(v&255):02X}.{(v>>8)&255:02X}'
def dataset():
    r=readc('results/effects.csv')
    cs=readc('results/counters.csv')
    id=lambda v:tuple(v[k]for k in ['source','test','tag','group'])
    key={id(x):i for i,x in enumerate(r)}
    assert len(key)==len(r)
    for i,x in enumerate(r):
        x.update(id=i,counters={})
        for k,v in list(x.items()):
            if isinstance(v,float):x[k]=round(v,8)
            if isinstance(v,str):assert re.fullmatch('[A-Za-z0-9_/.*+-]*',v),v
    for v in cs:
        x=r[key[id(v)]]
        x['counters'][v['event']]=[round(v[k],8)for k in ('A','B')]
    ev={n:[enc(v),eventlabel.get(n,n)]for n,v in events.items()}
    ev['MAB']=['5F / 76',eventlabel['MAB']]
    a={}
    for k in sm:a.setdefault(k['s'],{})[k['d']]=round(k['rate'],7)
    scan=[{d:[M(v),Q(v,'rate',.25),Q(v,'rate',.75),W(v)]for d,v in z.items()}for z in [ab1,ab2]]
    for v in pages:
        for term in v['sources'].split():assert any(x['test']==term for x in r),term
    print(len(r),'records;',len(cs),'event lines')
    return json.dumps(dict(rows=r,events=ev,labels=labels,pos=a,scan=scan,comp=readc('results/fusion.csv')),ensure_ascii=False,separators=(',',':'),allow_nan=False).replace('<','\\u003c')
def build():
    payload=dataset()
    toc=[];opts=[];body=[]
    for j,p in enumerate(pages,1):
        head='h1'if j==1 else 'h2'
        toc.append(f'<a href="#p{j}"><span>{j:02d}</span>{p["short"]}</a>')
        opts.append(f'<option value="p{j}">{j:02d}　{p["short"]}</option>')
        meta=p['link']
        theme=p['theme']
        body.append(f'''<section class="sheet {theme}" id="p{j}" aria-labelledby="t{j}">
        <header><b><i></i>ZEN 4　/　向量计算</b><span>RYZEN 7 8745H　·　AMD uProf　/　06.0</span></header>
        <div class="inner"><div class="kicker">{p['section']}</div><{head} id="t{j}">{p['title']}</{head}>
        <p class="deck">{p['sub']}</p>{p['content']}</div>
        <footer><div class="ql">{foot(meta)}{chips(p['sources'])}</div><div class="number">{j:02d} <small>/ {len(pages)}</small></div></footer></section>'''.replace('06.0','6.0'))
    blocks=''.join(body)
    index=''.join(toc)
    options=''.join(opts)
    css=(root/'guide.css').read_text(encoding='utf-8')
    script=(root/'lab.js').read_text(encoding='utf-8')
    doc=f'''<!doctype html><html lang="zh-CN"><head><meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1"><meta name="color-scheme" content="light">
    <title>改一位机器码，吞吐为何能涨四成？｜Zen 4 向量计算优化指南 · AMD uProf 实测</title>
    <style>{css}</style></head><body><nav id="toc" aria-label="报告目录"><div class="brand">Zen 4　/　实测增补</div>{index}
    <div class="actions"><a href="#data">浏览硬件计数与吞吐 →</a><button id="printall">打印全部 25 页</button></div></nav>
    <nav id="mobile" aria-label="章节"><select id="pager" aria-label="选择章节">{options}<option value="data">查看数据</option></select><a href="#data">查数据</a></nav>
    <main>{blocks}
    <div id="data" aria-label="实验数据浏览器">
    <div class="kicker">数据附录　/　本机离线浏览</div>
    <h2>按实验查看配对结果</h2>
    <p class="deck">每行按平台、实验、标签和事件组汇总。点击标签可查看 A、B 的实际函数、事件和离散程度。先看主实验 main，再试反向对照 triad、固定地址 same 与移动指针 slide。按列排序仅用于探索。</p>
    <div class="form">
    <label>平台<select id="platform"><option value="">全部平台</option></select></label>
    <label>实验<select id="plan"><option value="">全部实验</option></select></label>
    <label>事件组<select id="group"><option value="">全部组</option></select></label>
    <label>排序<select id="sort"><option value="id">原顺序</option><option value="rate">每周期从高到低</option><option value="speed">按秒从高到低</option><option value="pairs">配对数从多到少</option></select></label>
    </div>
    <div class="bar"><input id="query" aria-label="搜索数据" type="search" placeholder="查标签、函数、事件，如 orig20 或 l2burstL3"><button id="clear">清空筛选</button><button id="download">导出筛选结果 CSV</button></div>
    <div class="bar"><span id="total" aria-live="polite"></span><span id="span"></span></div>
    <div id="list"><table><thead><tr><th class="lf">标签</th><th class="lf">平台</th><th class="lf">实验</th><th class="lf">事件组</th><th class="nr">配对</th><th class="nr">每周期</th><th class="nr">按秒</th></tr></thead>
    <tbody id="rows"></tbody></table></div>
    <div class="bar"><div class="buttons"><button id="first">首页</button><button id="prev">前页</button><button id="next">后页</button><button id="last">末页</button></div><a href="#p1">回到报告</a></div>
    <div id="detail" aria-live="polite"></div></div></main>
    <script type="application/json" id="payload">{payload}</script><script>{script}</script></body></html>'''
    (dest/'Zen4-PMC.html').write_text(doc,encoding='utf-8')
    print(len(pages),'pages;',len(doc),'characters')
if __name__=='__main__':build()
