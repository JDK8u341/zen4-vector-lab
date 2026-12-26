from atlas import *
def holdout_page():
    hs=readc('results/holdout.csv')
    fresh=filt(hs,kind='new')
    discord=filt(hs,kind='recheck',src='WSL')
    physical=filt(hs,src='uProf')
    def count(v,k='rate15',p='pred'):return sum(r[k]==r[p]for r in v)
    def ranges():
        out=[]
        for L in [7,8,9]:
            r=filt(fresh,line=L)
            def extent(k):
                a=values(r,k)
                return f'{min(a):+.3f} ～ {max(a):+.3f}'.replace('-','−')
            out.append([L,len(r),ratepct(r),sum(x['rate15']for x in r),extent('gapallL2'),extent('gapl2burstL3')])
        return table('相隔行数|组合|吞吐变化|提高 &gt;15%|本地 L2 填充 Δ|Burst 去 L3 Δ',out,'compact')
    def scatter():
        y0=37;y1=222
        a=''
        for v,cl,x in zip([7,8,9],[slate,green,orange],[47,236,458]):
            a+=dot(x,12,cl,radius=4)+txt(x+11,16,f'相隔 {v} 行',ink,12.9,'start',600)
        a+=txt(667,16,'480 个新位置',mid,12.6,'end')
        X=lambda t:53+(t+.04)/.34*591
        Y=lambda t:y1-(t-.8)/.8*(y1-y0)
        for x in [0,.05,.10,.15,.20,.25,.30]:
            a+=line(X(x),y0,X(x),y1,mid if x==.1 else light,1,'4 3'if x==.1 else'')+txt(X(x),y1+17,f'{x:.2f}',mid,11.5,'middle')
        for y in [.8,1,1.15,1.4,1.6]:
            a+=line(53,Y(y),644,Y(y),mid if y==1.15 else light,1,'4 3'if y==1.15 else '')+txt(44,Y(y)+4,f'{y:.2f}×',mid,11.5,'end')
        for r in fresh:
            assert .8<=r['rate']<=1.6
            colr=[slate,green,orange][r['line']-7]
            a+=f'<circle cx="{X(r["gapallL2"]):.4f}" cy="{Y(r["rate"]):.4f}" r="2.6" opacity=".72" fill="{colr}"><title>'+r['tag']+'　'+pct(r['rate'])+'</title></circle>'
        a+=txt(349,263,'每条主流缓存行，本地 L2 填充数的变化 B − A',ink,12.7,'middle',560)
        return graph(svg(680,270,a,'横轴是本地 L2 填充变化，纵轴是每周期吞吐比，8 行组和另两组分开。'))
    retest='WSL2 重新测量时，按吞吐判对 '+str(count(discord))+' / 20 个。'
    if physical:retest+=f'Windows 原生独立复核，按吞吐判对 {count(physical)} / 20 个，按本地 L2 填充判对 {count(physical,"L2")} / 20 个。'
    page('09　/　新位置复验','硬件事件把两组分开得更清楚',
    '第一轮例外提示，速度受噪声影响较大。于是固定三条判据，用未测过的 480 个地址组合重做。每个组合测 60 个配对组，单独保留上一轮判错的位置。',
    kpi([(f'{count(fresh)} / 480','吞吐提高超过 15%'),(f'{count(fresh,"L2")} / 480','本地 L2 填充增加 &gt; 0.10'),(f'{count(fresh,"burst")} / 480','Burst 去 L3 增加 &gt; 0.10')])+
    scatter()+cap('纵轴为每周期吞吐比。虚线分别标出 1.15× 和 +0.10 次/行。每个点表示一个地址组合的中位数统计量。颜色按实际相隔行数区分，未据测量值分组。')+
    ranges()+cap('Δ 为两列事件中位数之差 B − A，表中列出最小到最大值。吞吐变化列是各位置吞吐比中位数的中位数。按相隔 8 行预测上述三个条件，其他行距均预期不满足。')+
    para('新样本包含 120 组字节、24 组 XMM 和 16 组 YMM 行内起止位置，每组覆盖 7、8、9 行。把 d 固定在 512–575 B 的规则按速度仅判对 '+str(count(fresh,'rate15','fixed'))+' / 480。这个分离只对当前代码、跨度和测量条件成立。')+
    box('第一次判错的点，另行重测','最初字节版有 18 个例外，XMM 版另有 2 个。'+retest+'这 20 个位置没有混入上面的新样本。','blue')+
    cap('这是同一台机器的内部验证。0.10 的阈值根据第一轮探索选定，复验前固定。两类硬件事件相关，不能当作两次独立验证。'),
    'holdout.py　·　results/holdout.csv　·　self/hold-blocks.csv　·　native/recheck-*.marks','hold recheck','480 个新位置的复验',theme='shrink')
