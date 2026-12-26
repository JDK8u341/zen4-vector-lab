"""Render the offline Chinese report from the unfiltered run logs."""
from merge import *
from make_duel import pin
import mistune
compiler=['clang','gcc']
label={'clang':'Clang','gcc':'GCC'}
src='https://github.com/JDK8u341/gol-search/blob/'+pin+'/src/'
def show_ratio(r):
    return f'{r:.2f}×' if r>=1.5 else f'{(r-1)*100:+.2f}%'
def span(a,b):
    return f'{show_ratio(a)} ～ {show_ratio(b)}'
def delta(q):
    a,b,r,l,h,w,n=q
    return f' {a:.2f} | {b:.2f} | **{show_ratio(r)}** | {span(l,h)} | {w}/{n} |'
def findings(p):
    strata=[]
    for cc in compiler:
        data,prof=p[cc]
        grouped=defaultdict(dict)
        for k,w in data.items():
            grouped[int(w[0][0]['seed'])][k]=w
        assert len(grouped)==12 and all(len(g)==6 for g in grouped.values())
        v=[med(score(grouped[n])[1])for n in range(12)]
        assert [j for j,z in enumerate(v) if z<1]==([4,11] if cc=='clang' else [])
        x=' | '.join(show_ratio(med(score(data,'seconds',c)[1])) for c in ['4','8','12'])
        strata.append(f'| {label[cc]} | {sum(z>1 for z in v)}/12 | {span(min(v),max(v))} | {x} |')
        for cpu in ('4','8','12'):
            a=[r for r in prof if r['cpu']==cpu]
            assert [sum(int(r[k])for r in a) for k in ('a_pairs','active_pairs','b_runs','four_calls','finish_calls','tiles')]==[51105,399031,4371,699742,4347,6359632]
    notes=Path('optimization-notes.md').read_text(encoding='utf8')
    return notes.replace('{{STRATA}}','\n'.join(strata)).strip()
def report():
    d=all_dense();f=factors();cli=read()
    p={cc:pairs(cc)for cc in compiler}
    def vals(cc):
        s,q=score(p[cc][0]);lo,_,hi=quantiles(q,n=4,method='inclusive')
        return (*s,med(q),lo,hi,sum(a>1 for a in q),len(q))
    summary='\n'.join(f'| {label[cc]} |'+delta(vals(cc)) for cc in compiler)
    meter_rows=''
    for name,idx in [('A · 两次 8 盘更新',0),('B · 完整稀疏处理入口',1),('↳ B 内的四代更新函数',2),('↳ B 内的收尾函数',3)]:
        meter_rows+='| '+name+' | '+' | '.join(f'{profile(p[cc][1])[idx]:.2f}%'for cc in compiler)+' |\n'
    bench='\n'.join(f'| {label[cc]} · {name} |'+delta(metrics(f,cc,'factor',variant))for cc in compiler for name,variant in [('仅换判定','logic'),('仅逐行复用','rows'),('两项合并','stream')])
    dense='\n'.join(f'| {label[cc]} · {name} |'+delta(metrics(d,cc,test))for test,name in [('stage','Stage A'),('torus32','环面 32 代'),('torus256','环面 256 代')]for cc in compiler)
    initial='\n'.join(f'| {label[cc]} · {name} |'+delta(metrics(cli,cc,test,variant))for test in ['soup','bench']for cc in compiler for name,variant in [(test+' 判定','logic'),(test+' 合并','stream')])
    return f"""# Zen 4 向量计算优化实测 · 从 AVX-512 到生命游戏搜索

在 Ryzen 7 8745H 的单线程测试中，Clang 编译的 gol-search 八盘演化内核从 **297.07 提到 344.50 Gcell/s**，完整搜索的配对中位增益为 **1.56%**。分段计时给出了解释。八盘演化只占约 2% 的搜索时间，接近八成的时间花在后续稀疏棋盘的四代更新函数里。

| 在做什么 | Clang | GCC |
| --- | ---: | ---: |
| 完整 CPU 搜索，只替换搜索引擎判定式 | {show_ratio(vals('clang')[2])} | {show_ratio(vals('gcc')[2])} |
| 搜索第一阶段，只计连续演化 | {show_ratio(metrics(d,'clang','stage')[2])} | {show_ratio(metrics(d,'gcc','stage')[2])} |
| 通用 bench，逐行复用并换判定式 | {show_ratio(metrics(f,'clang','factor','stream')[2])} | {show_ratio(metrics(f,'gcc','factor','stream')[2])} |
| 4096 × 512 环面，256 代，专用内核对 tile32 适配版 | {show_ratio(metrics(d,'clang','torus256')[2])} | {show_ratio(metrics(d,'gcc','torus256')[2])} |

软件基线为 [JDK8u341/gol-search · {pin[:10]}](https://github.com/JDK8u341/gol-search/tree/{pin}) 和独立的密集环面实现  `zen4_life_max.hpp`。生命游戏规则统一为 B3/S23。1 Gcell/s 表示每秒更新十亿个格子，一格演化一代计一次。每项加速都在同一行的两个版本间计算。各行任务不同，不能相除推算搜索速度。

## 01　完整搜索能省多少时间

直接调用项目原有的 [run_soup_search]({src}engines/soup_engine.cpp#L7481-L7498)。比较版只换 [soup_engine.cpp 中的判定函数]({src}engines/soup_engine.cpp#L1347-L1358)，共享同一份通用规则库。每秒完成的随机初盘数越高越好。

| 编译器 | 原版 盘/s | 六指令 盘/s | 配对增益 | 中间 50% | 胜出 |
| --- | ---: | ---: | ---: | ---: | ---: |
{summary}

12 组种子，每组 256 盘，C1 对称，单线程，默认抽取前 100 盘，最多 25,000 代。每组以原、改、改、原的顺序跑四次，再交换先后顺序复测。三个逻辑处理器各跑 24 组。每组分别合计两个版本的耗时，用 512 除以对应秒数。两版的分类表、样本、对象数及阶段计数一致。Windows 线程计时计数的配对比另得 {show_ratio(med(score(p['clang'][0],'thread_ticks')[1]))} 和 {show_ratio(med(score(p['gcc'][0],'thread_ticks')[1]))}，仅作旁证。

**收益很小，负载会影响结论。** 另一次用独立 CLI 进程和每批 1,024 盘测量时，Clang 仅换判定的中位变化为 {show_ratio(metrics(cli,'clang','soup','logic')[2])}。同进程交错测量更容易分辨小差距。两轮的样本设置、程序布局和种子均有区别，不能保证每次都变快。

## 02　搜索时间花在哪里

独立计时版在 6 组各 1,024 盘的搜索中记录下表。每行取 18 次运行中所占墙钟时间的中位数。B 内的子项已经计入 B 总时间。时钟调用和编译布局可能改变耗时，读数只用于判断量级。

| 函数范围 | Clang | GCC |
| --- | ---: | ---: |
{meter_rows}
6,144 个不同初盘中，1,797 盘在 A 稳定，**4,347 盘进入 B，占 70.75%**。A 阶段每盘平均演化 129.89 代，按八路向量实际调用统计，97.60% 的通道在做有效工作。A 的计时只包住连续两次演化，未包括生成初盘、边界检测和结果提取。

即便把 A 的两次更新加速 16.7%，用 1.85% 的耗时占比估算，总速度也只会提高约 **0.27%**。同一个判定函数还用于 [Stage B 的 32 行计算]({src}engines/soup_engine.cpp#L1553-L1571)，所以实测的完整搜索变化包含两处影响。

优先看 [step4_grid24_avx512_impl]({src}engines/soup_engine.cpp#L6191-L6299)。每次进入时平均有 9.09 个活动块。这里会更新边界、整理活动列表、[两块并行演化四代]({src}engines/soup_engine.cpp#L2554-L2616) 并写回状态。下一轮值得单独测边界和队列、双块计算、单块收尾三部分。表中的约八成包括这些操作，不能把它全部算作布尔逻辑。

## 03　为什么 bench 能翻倍

项目 [bench 命令]({src}cli/main.cpp#L1664-L1698) 经 [BatchGrid8x64]({src}core/bit_sim.cpp#L235-L256) 调用 [通用八盘实现]({src}rules/rule_kernels_avx512.cpp#L270-L301)，维护历史代，构造填充行，并将各行计数写到临时数组。真正的 [B3/S23 搜索入口]({src}engines/soup_engine.cpp#L6869-L6880) 直接复用相邻行计数。

将这个逐行写法移到通用接口，分开测试两个修改。每项都用 8,192 盘、256 代、单线程，每个编译器 24 组四版本平衡顺序测试。单位为 Gcell/s，每个格子更新一代计一次。

| 实验 | 原版 | 试验版 | 配对增益 | 中间 50% | 胜出 |
| --- | ---: | ---: | ---: | ---: | ---: |
{bench}

单独改遍历顺序已经拿到主要收益。逐行版本再换六指令判定，Clang 的配对增益为 {show_ratio(metrics(f,'clang','factor','stream',base='rows')[2])}，GCC 为 {show_ratio(metrics(f,'gcc','factor','stream',base='rows')[2])}。全部 192 次运行的批量校验值均为 `0x1806004030e717`。这个校验只抽取少数字，另做了全盘校验。

## 04　把两边放到完全相同的棋盘上

| 演化任务 | 项目基线 | 对照版 | 配对增益 | 中间 50% | 胜出 |
| --- | ---: | ---: | ---: | ---: | ---: |
{dense}

**Stage A** 直接提取原版 [8 × 64 × 64 内核]({src}engines/soup_engine.cpp#L1360-L1378)，只替换最后判定。八盘各自边界外恒死，每次计时连续 16,384 代，8 KiB 双缓冲。每格每代均更新，不做稳定检查，也不计对象分类。用同一份随机初值，交替先后顺序，计时外逐字节核对结果。这里的 344.50 不代表大棋盘或每秒搜索数。

**4096 × 512 环面** 两边都从同一张按行位压缩的棋盘开始，横纵连通，计入进出布局转换。左列由本次编写的环面适配器逐代调用原版 [tile32]({src}rules/life_simd.hpp#L49-L62)，每代处理 2,048 个 32 × 32 块并提供边界。右列运行原封不动的 `zen4_life_max::evolve<4096>`。左列包含适配、边界和函数调用成本，未利用稀疏跳过。约四倍只适用于这种密集环面实现对比，不能外推至项目原生搜索。

{findings(p)}

## 08　验证与复测

- Windows x64，Ryzen 7 8745H，Clang 22.1.8 和 MinGW GCC 15.2，C++20，O3。CPU 版，关闭 CUDA 和 JIT。每次仅在逻辑处理器 4、8、12 之一运行。未锁频，也没有拿另一台 CPU 的历史数据做分母。
- 每列速度取该版本中位数，增益先在每组中计算改版速度除以原版速度，再取中位数。中间 50% 为配对比的第 25 至 75 百分位。胜出统计严格快于基线的组数。所有正式样本均保留，连续演化合并五轮测量。重复测量共享种子，不作为独立的随机样本推断总体。
- 独立标量程序检查 512 种局部输入和之后随机盘的 257 次演化，通用接口覆盖未对齐、原地及部分重叠。4096 × 512 环面首代对标量，其余对照代数为 2、3、31、32、33、63、64、65、256。每个计时对也都校验最终整盘。
- CLI 另用 6,144 个不同初盘全量比对。删除两个计时字段后，项目原版、仅换判定、两项合并在两个编译器上的 JSON 逐项一致，共 120,591 个对象。重复测试未重复计入初盘数。
- **限制**　Clang 四个版本均通过上游 `test_rules`。MinGW GCC 的上游原版 CMake Release 和所有对照版本都出现 `0xC0000005`。打印进度后，B3/S23 已完成，最后显示的是另一条规则 `B3aijr4cek/S2-i3-a4q`。未确定根因。这里的验证范围限于 B3/S23。

## 附表　独立进程首轮数据

每组随机排列三个版本，顺序平衡。soup 每次 1,024 盘，全量采样，单位为盘/s。bench 单位为 Gcell/s。这里的“判定”同时替换搜索引擎和规则库的判定式。可与同进程结果核对波动范围。

| 路径 | 原版 | 对照版 | 配对增益 | 中间 50% | 胜出 |
| --- | ---: | ---: | ---: | ---: | ---: |
{initial}

## 附录　实验版本与改动范围

- `soup-only.patch` 只修改搜索引擎的判定式，与第 01 节改动范围一致。
- `rows-only.patch` 只将逐行复用移到通用八盘接口。若输入和输出重叠，沿用原有路径。
- `combined.patch` 修改两处判定式和通用接口的遍历方式。与上面两份有重叠，请独立使用。
- `six-only.patch` 同时改变两处判定，`stream-extra.patch` 在该版本之上增加逐行复用。两步合起来与 `combined.patch` 相同。

这些文件名对应本地实验包。GitHub 报告仓库仅收录研究报告与阅读说明。所有修改都在实验副本中完成，未提交至 gol-search。
"""

def render():
    import re
    md=re.sub(r'(?m)^## (\d+)　',r'## \1 ',report())
    fragment=mistune.create_markdown(plugins=['table'])(md)
    fragment=fragment.replace('<table>','<div class="wide"><table>').replace('</table>','</table></div>')
    bars='<figure><figcaption>同一批八盘连续演化 · Gcell/s</figcaption>'
    for cc in compiler:
        a,b,*_=metrics(all_dense(),cc,'stage')
        for title,value,color in [('原版',a,'#46718b'),('六指令',b,'#00745d')]:
            bars+=f'<div class="row"><span>{label[cc]} {title}</span><div class="rail"><div style="width:{value/3.6:.2f}%;background:{color}"></div></div><b>{value:.2f}</b></div>'
    bars+='</figure>'
    fragment=fragment.replace('</p>','</p>'+bars,1)
    fragment=fragment.replace('<h2>','</section><section><h2>')
    toc=[]
    def make_heading(match):
        label=match[1];ident='part-'+str(len(toc)+1)
        toc.append(f'<a href="#{ident}">{label}</a>')
        return f'<h2 id="{ident}">{label}</h2>'
    fragment=re.sub('<h2>(.*?)</h2>',make_heading,fragment)
    fragment=fragment.replace('</section>','<nav aria-label="目录">'+''.join(toc)+'</nav></section>',1)
    html="""<!doctype html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Zen 4 向量计算优化实测 · 从 AVX-512 到生命游戏搜索</title>
<style>
:root{font:16px/1.78 "Segoe UI","Microsoft YaHei",sans-serif;color:#193631;background:#f1f5f2}
*{box-sizing:border-box}body{margin:0 auto;padding:18px 22px 40px;max-width:1080px}
header,footer{display:flex;align-items:center;justify-content:space-between;gap:12px;font-size:13px;color:#426860;padding:9px 5px 20px;flex-wrap:wrap}
header b{font-size:15px;letter-spacing:.07em}section{background:white;margin:0 0 16px;border:1px solid #d3e3db;border-radius:15px;padding:30px 36px}h1,h2,h3{line-height:1.38;margin:0 0 .68em;letter-spacing:-.01em}
h1{font-size:clamp(26px,4vw,40px)}h2{font-size:clamp(21px,2.7vw,27px)}
a,strong{color:#00634f}a{text-underline-offset:.2em}p{margin:14px 0}p:last-child{margin-bottom:0}
li{margin:.6em 0}ul{padding-left:1.3em}code{color:#264e64;background:#eef4f6;padding:.08em .28em;font: .91em Consolas,monospace;overflow-wrap:anywhere}
.wide{overflow-x:auto;margin:20px 0}table{border-spacing:0;border-collapse:collapse;width:100%;white-space:nowrap;font-size:15px;font-variant-numeric:tabular-nums}td,th{padding:9px 12px;border-bottom:1px solid #dce8e3}th{text-align:left;background:#e5f1eb}th:first-child,td:first-child{text-align:left}tr:nth-child(even){background:#f6f9f7}
figure{background:#f5f8f5;margin:24px 0 15px;padding:14px 20px 18px;border-radius:10px;break-inside:avoid}
figcaption{font-size:14px;color:#49615b;margin-bottom:12px}.row{display:grid;align-items:center;grid-template-columns:105px 1fr 55px;gap:14px;font:14px/1.6 "Segoe UI","Microsoft YaHei",sans-serif;margin:6px 0;font-variant-numeric:tabular-nums}.row b{text-align:right}.rail{height:13px;background:#dde8e4}.rail div{height:100%}
nav{display:grid;grid-template-columns:1fr 1fr;gap:6px 18px;border-top:1px solid #ceddd5;padding-top:16px;margin-top:24px;font-size:14px}
h2{scroll-margin-top:14px}h3{margin:1.55em 0 .6em;color:#1b5041;font-size:1.1em}
pre{overflow:auto;background:#eef4f6;padding:18px 20px;border-radius:9px;line-height:1.5}pre code{padding:0;background:none}
section:nth-of-type(6) table,section:nth-of-type(7) table,section:nth-of-type(8) table{white-space:normal;min-width:630px}
section:nth-of-type(6) td:first-child,section:nth-of-type(7) td:first-child,section:nth-of-type(8) td:first-child{min-width:135px}
td{vertical-align:top}th{white-space:nowrap}
@media(max-width:720px){nav{grid-template-columns:1fr}}
@media(max-width:720px){body{padding:10px}section{padding:20px 15px}header{padding-bottom:12px}figure{padding:12px}.row{grid-template-columns:93px 1fr 48px;gap:8px;font-size:13px}td,th{font-size:14px;padding:7px 9px}}
@media print{nav{display:none}table,th{white-space:normal!important;min-width:0!important}pre{white-space:pre-wrap}body{padding:0;max-width:none}section{border:0;padding:0;margin:24px 0}.wide{overflow:visible}table{break-inside:avoid}td,th{font-size:10pt;padding:4px 6px}h1,h2{break-after:avoid}*{print-color-adjust:exact}p,li{font-size:10.5pt}}
</style><body><header><b>ZEN 4　/　生命游戏实测</b><span>Ryzen 7 8745H　·　单线程　·　B3/S23</span></header>
<main><section>"""+fragment+"""</section></main><footer>GitHub　·　JDK8u341/gol-search　·　bd6344feb2<span>2026-12-26</span></footer></body></html>"""
    for ext,s in [('html',html),('md',md)]:Path('Zen4-vs-gol-search.'+ext).write_bytes(s.encode())
if __name__=='__main__':render()
