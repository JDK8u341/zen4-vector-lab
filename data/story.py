"""Main record. Values are read from the released measurements."""
from atlas import *
def bitfig():
    a=rect(0,0,680,205,'#142d40',6)
    for r,(byte,reg,lbl) in enumerate([('44','rdx','基址已就绪'),('45','r10','基址来自 CMOV')]):
        c='#d2e0ed' if not r else '#83ebd9'
        y=46+77*r
        a+=txt(24,y+26,chr(65+r),'#fff',22,'start',700)
        for i,s in enumerate(bin(int(byte,16))[2:].zfill(8)):
            x=68+i*32
            a+=rect(x,y,27,36,('#21435b' if i<7 else ('#395975'if not r else'#007568')),3)
            a+=txt(x+13.5,y+25,s,'#fff',20,'middle',730)
        a+=txt(348,y+25,'0x'+byte,c,22,'start',670)
        a+=txt(435,y+24,reg.upper(),c,20,'start',640)
        a+=txt(527,y+23,lbl,c,14.3,'start',600)
    a+=txt(25,27,'函数 +0x64     /     MOVZX 的 REX 前缀','#bad0df',13.4,'start',550)
    a+=txt(656,27,'其余 148 字节完全相同','#bad0df',13,'end')
    a+=line(294,175,318,175,'#73dbc8',3)+txt(24,190,'同一条字节读取指令，只切换最低位 REX.B。两种写法读到的地址相同。','#e8f3f7',13.6,'start',520)
    return graph(svg(680,205,a,'0x44 变 0x45，基址由 RDX 改为 R10。'))
page('ZEN 4 向量计算优化指南　/　实测增补 01','改一位机器码，<span class="titlekeep">吞吐为何能涨四成？</span>',
'在这台锐龙 7 8745H 上，我把同一个内存地址交给两条不同的寄存器依赖链。其中一条多等一个结果，整个循环却跑得更快。',
bitfig()+'<div class="bitMobile"><div>A　0100 010<b>0</b>　0x44　RDX</div><div>B　0100 010<b>1</b>　0x45　R10</div><small>函数 +0x64　·　只切换 REX.B，数值地址不变</small></div>'+
kpi([(pct(a0['B_over_A']),'最初的吞吐提升 · 4 MiB'),(pc(pri),'Windows 每周期提升'),(pc(same),'WSL2 同址每周期提升')])+
h('原版在 512 B 处掉速，改一位挽回了大部分损失')+
para('那个比特让每四条字节读取中的第三条依赖一条条件传送。改变依赖的方向，收益也跟着反转。让两个基址都提前就绪，差距就缩到约 1%。这把问题从“哪个寄存器更快”缩小到“读请求何时准备好”。')+
para('硬件计数器显示，更多填充数据来自本地 L2，等待加载队列的周期减少。更有意思的是，前面的循环跑完后，连<b>后面一段完全相同的代码</b>也能更快读完之前没读过的数据。')+
box('先看两路读取相隔几行，再选向量宽度','把有依赖的 512 B 版本直接和原版的 511 B 比，吞吐大体持平。实际优化可以先挪第二路指针或改读取顺序。这里的四成只发生在特定只读循环里。')+
h('按问题阅读')+
table('要弄明白什么|从这里开始',[
['改了哪一位，为什么能排除寄存器偏好',jump(3,'03　机器码与反向对照 →')],
['芯片里哪些事件真的变了',jump(5,'05　预取、填充与等待 →')],
['提速区间在哪，何时失效',jump(7,'07　逐字节扫描与预测 →')],
['怎么优化有实际输出的循环',jump(16,'16　有效计算与 C++ 示例 →')],
['四成提升是在和谁比',jump(25,'25　偏移边界的直接比较 →')]],'compact',2),
'AMD Ryzen 7 8745H　·　单线程　·　Windows 原生 + WSL2　·　2026 年 12 月',short='一个比特的影响',theme='cover')

def statline(label,r):
    return [label,len(r),*nkey(r,'AGBs','BGBs',dp=1),pc(r,'speed'),pc(r)if values(r,'rate')else'—']
def hline(label,r):
    return [label,r['blocks'],f"{r['A_GBs']:.1f}",f"{r['B_GBs']:.1f}",pct(r['B_over_A']),'—']
page('01　/　读数口径','40% 和 24% 都从哪里来',
'同一台机器、相同循环，运行时长和后台负载会改变读数。先分清真实时间和核心周期，再看差异是否能反复出现。',
h('同一个 4 MiB 主流，额外字节领先 512 B')+
table('实验|配对组|A GB/s|B GB/s|计时变化|每周期变化',[
hline('原记录 · 布局 0',a0),hline('原记录 · 布局 1',a1),statline('Windows · 仅计时',repro),statline('Windows · uProf',pri),
statline('其中通过严格核对',strict),statline('WSL2 · 线程计数',vbit),statline('WSL2 · 同一代码地址',same)],'compact')+
cap('每一列单独取中位数。先算每组的比值，再跨组取中位数，因此两列 GB/s 相除不一定等于表中提升。原记录保留两个代码布局。严格核对行是上一行的子集。')+
h('有多稳定')+
table('以每周期吞吐为准|B 胜 / 总数|中间 50% 的 B/A|中位数',[
[l,f'{W(r)} / {len(r)}',gi(r),ratio(M(r))]for l,r in [('Windows · 全部',pri),('Windows · 严格',strict),('WSL2 · 线程计数',vbit),('WSL2 · 同一代码地址',same)]])+
para(f'原布局 0 有 {a0["wins"]} / {a0["blocks"]} 组计时提速。本轮关闭采集、只做短计时，{W(repro,"speed")} / {len(repro)} 组提速，四分位区间 {gi(repro,"speed")}。波动很大，以下主要看带硬件计数的配对结果。')+
pair(box('按秒','吞吐按主流的有效跨度除以实际用时。GB 为十进制。它会受频率和抢占影响，也没有把重复的探针字节计入带宽。','blue'),
box('按周期','同样的主流跨度，周期数越少越好。提升按 A 每行周期 ÷ B 每行周期 − 1 算。它和运行时间缩短的百分比不同。'))+
box('别把这些数字直接代入生命游戏','每轮跨过 256 B，读取结果丢弃。实验隔离了访存行为。第 16–18 页再把有效计算和编译器放回来，看看收益能留下多少。','warm'),
'archive/equal-results.csv　·　native/pairs.csv　·　place/same-blocks.csv','main nativefast bit same','为什么有多个百分比')

page('02　/　机器码','这一个比特，接上了哪条依赖？',
'主流从 p 开始。第二路从 p + d 开始，每条缓存行只取 1 B。两版的读指令数量、宽度、分支、有效地址和程序顺序逐项相同。',
h('每轮处理四条 64 B 缓存行')+
code('''RCX = p       RDX = p + 512       R9 = 4095       RAX = i
       movzx      r11d, byte ptr [rdx+rax]
       vmovdqa64  zmm0, [rcx+rax]
       movzx      r11d, byte ptr [rdx+rax+64]
       vmovdqa64  zmm0, [rcx+rax+64]
+05A   mov        r10, rdx
+05D   test       rax, r9
+060   cmovz      r10, rdx
+064   movzx      r11d, byte ptr [BASE+rax+128]   ; A=rdx, B=r10
       vmovdqa64  zmm0, [rcx+rax+128]
       movzx      r11d, byte ptr [rdx+rax+192]
       vmovdqa64  zmm0, [rcx+rax+192]
       add        rax, 256
       cmp        rax, r8
       jb         loop''','x86-64 Intel syntax')+
cap('R8 为主流长度，RAX 从 0 起。这里展示反汇编的等价排版。第三条字节读取是循环中唯一改动的指令。热循环始于函数 +0x40，长 81 B，共 14 条指令。')+
table('函数偏移|实际机器码|基址来源',[
['+0x64　A',ch('44 0F B6 9C 02 80 00 00 00'),'RDX，函数参数'],
['+0x64　B',ch('45 0F B6 9C 02 80 00 00 00'),'R10，条件传送的结果']],'',3)+
h('数值一样，处理器看到的依赖不一样')+
para('先把 RDX 复制到 R10。随后不论零标志取何值，CMOVZ 的两个候选值都等于 RDX。A 中的读取可绕过这条计算链，B 的地址要用到它的输出。两个版本都执行 TEST 和 CMOVZ。')+
para('从汇编能确定数据依赖，无法直接读出每条加载实际在哪个周期发射。一次读取晚一点，可能改变多条请求在途时的排列，也可能改变预取器看到的历史。后面用干预来区分这些解释。')+
box('字节审计','重新构建的 16 个 Windows 函数与旧档案完全相同。两平台 563 个循环的热区逐字节一致，另有 78 对函数通过了单比特差异检查。审计从机器码反向核对到分支目标。','blue'),
'disassembly.txt → orig20 / orig21　·　audit.json　·　archive/original.asm','main','改了哪一个比特')

pv=['orig','reverse','steady','same','near','mov','or0','imul']
pvl=['依赖 R10','依赖 RDX','两者都就绪','A 对 A','偏移改成 511 B','只做 MOV','执行 OR 0','执行 IMUL 1']
pfixed=[pick('same',k)for k in pv]
def validate_control():
    return table('对照|Windows 变化|B 胜|同址 WSL2 变化|B 胜',[
     [name,ratepct(wn),f'{W(wn)} / {len(wn)}',ratepct(wl),f'{W(wl)} / {len(wl)}']for name,wn,wl in zip(pvl,[nat('triad',v) for v in pv[:5]],pfixed[:5])],'compact')
page('03　/　反向对照','把依赖反过来，快慢也跟着反转',
'最强的对照仍把 0x44 改成 0x45。这一次让 RDX 等待条件传送，R10 提前就绪。同一个编码变化，性能方向翻转了。',
h('同一进程、同一代码地址，改变基址的来源')+
interval(pfixed,pvl,.6,1.6)+
cap('WSL2 每行 84 个四次测量组。横轴为每周期吞吐比 B/A，实心点表示中位数，横线为四分位区间。A 对 A 加载同一文件。MOV、OR 0 和 IMUL 1 用不同的方式生成等值地址。')+
validate_control()+
h('怎样固定指令地址')+
para('分别构建只导出同名函数的 A、B 动态库。普通动态加载器交替加载和卸载，计时区间只包含调用循环。在 6 个进程中核对 8 种处理的 2,688 次记录，函数入口虚拟地址在进程内保持一致。')+
para('原始两份 ELF 文件各 13,096 B，整份文件仅在偏移 0x1064 处相差最低位。Windows 独立复验用了同一进程里的两个函数，地址不同。物理页和不同进程之间的映射没有固定。')+
box('能排除什么','若 R10 编码天生有利，反向对照也应提速。若只是更换了函数地址，固定地址后差距应消失。两种预测都与结果相悖。只做 MOV 效果很小，OR 0 或乘 1 仍可重现大幅变化。'),
'place/verified.json　·　place/same_*.csv　·　place.py　·　native/triad-*.marks','same triad','反向对照和固定地址')

def multi(labels):
    out=[]
    for group,name,ex in labels:
        r=nat('main',group=group)
        out.append([name,*ab(r,ex),diff(M(r,'B'+ex)-M(r,'A'+ex))])
    return out
def paired_bars():
    a=dot(225,11,slate,radius=4)+txt(237,15,'A　基址已就绪',ink,12.5)+dot(411,11,green,radius=4)+txt(422,15,'B　基址有依赖',ink,12.5)
    z=nat('main',group='trace2')
    for j,(name,k) in enumerate([('预取在 L2 命中','pfL2'),('预取去 L3 命中','pfL3'),('填充来自本地 L2','allL2'),('填充来自同 CCX','allCCX')]):
        y=43+49*j
        a+=txt(0,y+8,name,ink,13.7,'start',610)
        for y0,s,c in [(y-10,'A',slate),(y+7,'B',green)]:
            r=M(z,s+k)
            a+=rect(155,y0,431,12,'#edf3f6',2)+rect(155,y0,431*r,12,c,2)+txt(657,y0+11,f'{r:.3f}',c,13.7,'end',670)
    return graph(svg(680,221,a,'同时计数的四种事件，归一化到每条主缓存行。'))
def counterRows(spec):
    out=[]
    for g,k,txtname,pmc in spec:
        z=nat('main',group=g)
        out.append([txtname,ch(pmc),*ab(z,k,4 if k=='brmp'else 3),pct(M(z,'B'+k)/M(z,'A'+k))])
    return out
page('04　/　AMD uProf 实测','预取在 L2 命中变少，为什么反而更快？',
'把“预取请求到达时，数据在哪里”和“核心填充时，数据从哪里来”分开看。前者更少撞上已在 L2 的数据，后者反而更常从 L2 取到数据。',
h('四个事件同时采集　·　每条主流缓存行的事件数')+paired_bars()+
cap('Windows 原生 trace2 组，14 个配对组，四个事件和指令、周期同时采集。条形满刻度为 1 次/行。CCX 一项包含同一核心复合体的 L3 或其他核心的 L2。')+
para('预取在 L2 命中，意味着请求被接受时那条线已经在 L2。预取在 L3 命中，则表示这次预取在 L2 没找到，进一步访问 L3 后命中。后一类请求可能让后来的普通读取少等一段时间。')+
h('哪些预取类别在变')+
table('类别和去向|事件.掩码|A|B|事件变化',counterRows([
('correlate','l2burstHit','L2Burst → L2','70.08'),('correlate','l2burstL3','L2Burst → L3','71.08'),
('correlate','l2strHit','L2Stream → L2','70.01'),('correlate','l2strL3','L2Stream → L3','71.01')]),'compact',2)+
cap('上表为独立的 correlate 组，14 个配对组。数值是各列的中位数。底两行是其他预取类别的对照，不能把全部预取都叫做 L2Burst。')+
para('最清楚的变化在 L2Burst。它去 L3 命中的次数上升，而 L2Stream 同一方向的事件数下降。用另一组计数同时读总掩码、Burst、Stream 和余下掩码，逐个测量段复核分解关系。')+
box('推断边界','事件名称来自本机 AMD 事件表。计数能证明请求分类发生变化，无法直接给每个后续加载标出由哪次预取服务，也不能仅凭这四个数证明某个预取器独自造成加速。'),
'源自本机 0x19_0x7.xml　·　'+lin+'　·　计数口径见第 20 页','main','预取和填充的区别')

page('05　/　回到每条缓存行','少等了多久？哪些解释站不住？',
'两版每轮都做 8 条加载。等待与填充的计数发生变化，退休操作数和分支预测失误几乎不动。每条主流缓存行按 64 B 计。',
kpi([(shift(pri,'cyc',2),'核心周期 / 行'),(shift(pri,'ipc',3),'每周期退休指令数'),(shift(nat('main',group='check'),'ld',2),'加载派发计数 / 行')])+
table('每条主流缓存行|事件.掩码|A|B|事件变化',counterRows([
('req','l2miss','数据请求未命中 L2','64.08'),('req','l2hit','数据请求在 L2 命中','64.60'),
('src','dmL2','需求填充来自本地 L2','43.01'),('src','dmCCX','需求填充来自同 CCX','43.02'),
('stall','lqFull','加载队列资源停顿周期','AE.02'),('stall','notReady','队首未完成的无退休周期','D6.02'),
('diag','mabSum','MAB 占用槽位 × 周期','5F.00'),('check','ops','退休操作数','C1.00'),('check','brmp','退休误预测分支','C3.00')]),'compact',2)+
cap('Windows 主实验按事件组分开采集，每项来自 14 个配对组。变化用 B 列中位数除以 A 列中位数计算。最后一行的绝对值很小，应按量级解读。不同停顿事件可能重叠，不能相加。')+
h('“少等”与“并行度更低”是两回事')+
para('MAB 记录尚未完成的 L1 数据缓存未命中。5F 每周期累加已分配的槽位数。每行占用从 51.3 降到 44.4 槽位·周期，说明相同跨度消耗的累计占用下降。')+
para('把同组的累计占用除以核心周期，再取各组中位数，平均占用的变化为 '+shift(nat('main',group='diag'),'MAB',2)+'。较快的一版能同时维持相近或稍多的未完成请求。5F 本身没有给出某一条读取的延迟。')+
pair(box('支持的解释','前方数据准备得更及时，需求填充更多来自本地 L2，队列压力造成的停顿周期随之减少。'),
box('仍需保留的可能','计数没有标注单次请求的先后。乱序调度、合并、队列占用和预取行为可能一起变化。','warm')),
'事件组 req / src / stall / diag / check　·　'+mem+'　·　'+lin,'main','等待、请求和队列')

def bstat(z,lo,hi):
    keys=[[],[],[]]
    for d,v in z.items():keys[0 if d<lo else 1 if d<hi else 2].append(M(v))
    return [[f'{start}–{end} B',len(g),pct(min(g)),high(med(g)),pct(max(g))]for start,end,g in zip([min(z),lo,hi],[lo-1,hi-1,max(z)],keys)]
page('06　/　逐字节扫描','连续 64 个偏移，刚好一条缓存行',
'保持数据基址按 64 B 对齐，每次只把第二路的起点 d 移动 1 B。纵轴是每周期吞吐比 B/A，虚线为两版相等。每个点有 32 个配对组。',
bandchart(ab1,512,576,green,'①　先读字节，再读 ZMM，第三对中的字节带依赖')+
bandchart(ab2,576,640,orange,'②　先读 ZMM，再读字节，第一对中的字节带依赖')+
cap('WSL2 线程计数。点为配对比中位数，淡色竖线覆盖第 25–75 百分位，在图外截断。上图扫 440–648 B，下图扫 504–656 B。阴影标出响应最集中的 64 个连续位置。')+
table('扫描区间|位置数|最小提升|典型提升|最大提升',bstat(ab1,512,576)+bstat(ab2,576,640),'compact')+
cap('每一行先对单个偏移取中位数，再比较这些中位数。前 3 行对应图 ①，后 3 行对应图 ②。')+
para('两个区间相差一条缓存行。第二张图同时更改了每对的加载顺序和依赖所在位置。固定第一对单独比较顺序的结果见第 9 页。')+
box('低 12 位解释不了这些数据','Windows 原生复测 d = 512 B 时 '+pc(nat('step','d512'))+'，保持页内偏移不变，改成 4,608 B 只有 '+pc(nat('step','d4608'))+'，4 MiB + 512 B 为 '+pc(nat('step','d4194816'))+'。核心循环完全只读，经典的前序存储与后续加载别名也缺少必要条件。','blue')+
'<div id="scrub" class="no-print"></div>',
'self/byone-blocks.csv　·　self/shiftone-blocks.csv　·　native/step-*.marks','byone shiftone step','逐字节扫描',theme='shrink')

def grid(head,values,cut=1.15):
    def hue(x):
        if x>=cut:return ('#ceeae1' if x<1.28 else '#a8ddcd','#005c54')
        if x<.9:return ('#fbe4d0','#9f3710')
        return ('#eff3f7','#415b70')
    a='<div class="twrap heat compact"><table><thead><tr>'+''.join('<th>'+str(x)+'</th>'for x in head)+'</tr></thead><tbody>'
    for row in values:
        a+='<tr><td>'+str(row[0])+'</td>'
        for x in row[1:]:
            bg,fg=hue(x)
            a+=f'<td style="background:{bg};color:{fg};font-weight:610;border:2px solid white">{pct(x)}</td>'
        a+='</tr>'
    return a+'</tbody></table></div>'
slide=readc('results/slide.csv')
sm=filt(slide,src='WSL',width='b')
sw=filt(slide,src='uProf')
def readpos(s,d):
    return filt(sm,s=s,d=d)[0]['rate']
def winpos(d):
    x=sorted(filt(sw,d=d),key=lambda r:r['s'])
    row=[f'{d} B']
    for r in x:row.extend([r['s'],r['line'],high(r['rate'])])
    return row
page('07　/　移动指针，验证预测','固定偏移，换一个起点就能跨过边界',
'让两路都只取 1 B，排除向量跨行。把主指针在行内挪动 s 字节，第二路相对它仍领先 d 字节。这次事先定下判据，看每周期吞吐是否提高超过 15%。',
code('''s = address(p) mod 64
L = floor((s + d) / 64)           // 两次读取所在缓存行的编号差
预测提升超过 15% 的范围为 L = 8，即 512 − s ≤ d ≤ 575 − s''')+
h('主指针越往后，敏感的字节偏移越往前')+
grid(['s ＼ d',448,464,480,496,511,512,527,543,559,575],[[str(s)+' B']+[readpos(s,d) for d in [448,464,480,496,511,512,527,543,559,575]]for s in [0,1,16,32,48,63]])+
cap('表头和首列单位均为 B。绿色代表实测增幅超过 15%。WSL2 每格 24 个配对组。这里选 6 个起点展示，完整扫描覆盖 64 个起点。')+
para('只看字节版本的 940 个位置组合，固定 d 为 512–575 B 的规则判对 507 个。换成按行号差预测，判对 <b>922 个</b>。另测自然对齐的 XMM 和 YMM，分别判对 48 / 50 与 24 / 24 个。')+
h('原生 Windows 再查 10 个边界组合')+
table('固定 d|起点 s₁|相隔行数|变化|起点 s₂|相隔行数|变化',[winpos(d)for d in [480,511,512,544,575]],'compact')+
cap('AMD uProf 每种组合 12 组。只改变两路共同起点，保持 d 和指令不变。10 个位置全部符合按行预测。该规则仅用于先读字节、第三对带依赖的这套循环。')+
box('检查预测错在哪里','在 940 个位置中，12 个相隔 8 行的点没有达到 15%，另有 6 个相隔 9 行的点超过 15%。这些边界情况全部保留。第 10 页用新一轮数据复验，并检查填充来源的变化。')+
'<div id="slmove" class="no-print"></div>',
'results/slide.csv　·　slide.py　·　行内偏移为字节数，未对时间作异常值剔除。','slide','缓存行距离的预测',theme='shrink')

def roles():
    vals=[511,512,575,576,639,640]
    r=[]
    for wh,o,j in [('先读字节 · 第 1 对','before','0'),('先读 ZMM · 第 1 对','after','0'),('先读字节 · 第 3 对','before','2'),('先读 ZMM · 第 3 对','after','2')]:
        r.append([wh,*[M(pick('role','edgez'+o+j+'_'+str(v)))for v in vals]])
    return grid(['顺序和依赖位置',*vals],r)
def wide():
    tab=[]
    for k,s in [('b','1 B 标量'),('u','8 B 标量'),('x','16 B XMM'),('y','32 B YMM · 低半行'),('yhi','32 B YMM · 高半行'),('z','64 B ZMM'),('yy','两条 YMM · 共 64 B')]:
        v=nat('width','edge'+k+'before2')
        tab.append([s,ratepct(v),shift(v,'allL2'),shift(v,'l2burstL3')])
    return table('主读取方式|吞吐变化|本地 L2 填充 / 行|Burst 去 L3 / 行',tab,'compact')
page('08　/　依赖的位置和主流宽度','只留两条字节流，效应还在',
'如果拆分 512 位加载是这个现象的必要条件，把 ZMM 换成 1 B 标量读取就应当消除差异。实测仍有三成左右的变化。',
h('每 64 B 取一个主样本，第二路仍在 +512 B 取 1 B')+wide()+
cap('Windows 原生。每种 6 组，每对都先读额外字节，依赖在第三对。不同宽度读取的有效数据量不同，只在每行内部比较依赖改变前后，不能据此排出通用的指令性能名次。')+
para('把一条 ZMM 换成两条 YMM，读取的主数据量没变，响应降到 '+pc(nat('width','edgeyybefore2'))+'。每行的加载条数和指令布局同时改变，足以提醒我们在优化时保留最终汇编。')+
h('把读取顺序和依赖位置拆开看')+
roles()+
cap('WSL2，每格 24 组，列头为字节偏移 d。绿色表示增幅超过 15%。两种顺序都只改变指定字节读取的基址来源，其他各对保持同样的顺序。')+
para('固定第一对时，先读 ZMM 会在 576 B 附近放大响应。固定第三对，先读额外字节在 512 B 附近最明显。原生交叉检查第一对先读 ZMM，576 B 为 '+pc(nat('role','edgezafter0_576'))+'，639 B 为 '+pc(nat('role','edgezafter0_639'))+'。')+
box('别忽略相邻两次读之间的行号跳变','以行为单位，“字节领先 8 行，字节在前”产生 8、0、9、1、10、2……。“字节领先 9 行，主流在前”产生 0、9、1、10、2、11……。两串相差一个起始位置，都交替跳过 +9 和 −8 行。这个相似性提供线索，但它无法单独预测依赖放在哪一对更好。','blue'),
'width / role　·　edge_loops.py　·　读序反转与相反方向的遍历见第 22 页。','width role','位宽和依赖位置',theme='shrink')
from checkpages import holdout_page
holdout_page()

def sizechart():
    sizes=[8,128,256,512,768,1024,1152,1280,1536,2048,3072,4096,6144,8192,12288,16384,24576,32768,65536]
    y=[M(pick('sizing','n'+str(k),group='trace'))for k in sizes]
    keys=[0,1,3,5,9,11,13,15,18]
    return graph(plot(sizes,dict(zip(keys,['8 K','128 K','512 K','1 M','2 M','4 M','8 M','16 M','64 M'])),[('WSL2　每周期吞吐比 B/A　·　主流跨度取对数',y,green)],[.9,1,1.1,1.2,1.3,1.4],'随着主流跨度增加，超过 L2 后收益扩大。',ht=200,xp=math.log2,band=[(1024,16384)]))
def segtable():
    v=[]
    for key in [1,3,17]:
        a=nat('chunks','seg13x'+str(key));w=pick('segment','seg13x'+str(key),group='trace')
        v.append([key,ratepct(a),ratepct(w),shift(a,'l2burstL3'),shift(a,'allL2')])
    return table('跨段步长|Windows|WSL2|Burst 去 L3 / 行|本地 L2 填充 / 行',v,'compact')
page('10　/　工作集和连续性','越过 1 MiB，差距才逐渐拉开',
'这颗 8745H 的每核 L2 为 1 MiB，共享 L3 为 16 MiB。主流超过 L2 容量后，下一批数据能否提前到达变得重要。阴影只表示标称容量范围。',
sizechart()+
table(['主流跨度',*['8 KiB','256 KiB','1 MiB','2 MiB','4 MiB','8 MiB','16 MiB','64 MiB']],[['Windows',*[ratepct(nat('span','k'+str(z)))for z in (8,256,1024,2048,4096,8192,16384,65536)]]],'compact')+
cap('原生每种 4 组，作为方向复核。上图 WSL2 的 trace 组每点 28 组，保留所有样本。容量标签不保证某一时刻的数据全部位于对应层级。')+
h('只改变 8 KiB 段的访问顺序')+
para('把 4 MiB 划为 512 段，段内总是按相同的顺序读 8 KiB。走完一段后，段编号增加 1、3 或 17，再对 512 取余。步长为奇数，三种方式都把全部段恰好走一遍。')+
segtable()+
cap('后两列为 Windows 的每行计数，每种步长 6 组。0.000 表示四舍五入后接近零。每段仍额外读取之后的 512 B 区域中的稀疏样本。')+
para('顺序遍历时，B 的 L2Burst 去 L3 计数明显更高。跳着访问短段时，该类事件在两版都接近零，大幅收益一同消失。仍用步长 3，把段长增至 256 KiB，原生变化回升到 '+pc(nat('chunks','seg18x3'))+'。')+
box('为何这个对照有用','分段实验没有关闭预取器，也没有改系统设置。跳段同时影响地址翻译、跨段复用和队列行为。它支持连续读流与预取有关的解释，无法单独确定触发阈值。','blue'),
'self/sizing-blocks.csv　·　segment.h　·　native/chunks-*.marks','sizing span segment chunks','工作集与连续性')

def timeline():
    a=rect(0,0,680,156,'#edf4f6',4)
    a+=txt(21,27,'从 p 开始执行 A 或 B　·　32 KiB 主流',ink,14,'start',650)
    a+=rect(22,42,296,15,slate,2)+rect(48,66,296,15,green,2)
    a+=txt(164,54,'整行读取', '#fff',11.3,'middle',650)+txt(194,78,'提前 512 B 的字节读取','#fff',11.3,'middle',650)
    a+=line(350,30,350,125,mid,1.1,'4 3')
    a+=txt(345,143,'gap = 0',ink,12.4,'middle',600)
    a+=rect(448,39,109,47,'#ceeadf',2)+rect(536,43,9,39,green,2)
    a+=txt(502,27,'gap = 64…127',green,13,'middle',650)
    a+=line(541,88,541,104,green,1.3)+txt(541,121,'每次只检查其中一条线',green,13,'middle',620)
    a+=txt(22,112,'前段已经结束',mid,12.8,'start',560)+txt(22,133,'随后只读一次 8 B',mid,12.8,'start',560)
    return graph(svg(680,156,a,'前段先读主流和提前的字节。后面只测量一个地址。示意图未按比例绘制。'))
def singleRows():
    z=[]
    for nm,f in [('A　原始直连','direct'),('B　接上依赖','linked'),('反向 A','reversed0'),('反向 B','reversed1'),('两者就绪 A','stub0'),('两者就绪 B','stub1')]:
        v=window(f)
        z.append([nm,rr(M(v,'localL2')),rr(M(v,'localCCX')),rr(M(v,'memory')),rr(M(window(f,warm=1),'localL2'))])
    return z
page('11　/　一条独立读取','循环结束后，前方数据在哪里？',
'总计数能显示请求来源发生变化。为了查明这种变化有没有留到循环之后，我先让 A 或 B 读一小段，再对它们都没有读过的地址执行一次 8 B 读取。',
timeline()+
cap('示意图未按比例绘制。gap = 0 是最后一条已访问缓存行之后的第一条线。对原始版本，检测位置为 p + 32 KiB + 512 B + gap × 64 B。gap 以缓存行为单位。')+
h('从前方第 64–127 行中每次取一条')+
table('前段|本地 L2|同 CCX|本地内存等|额外预热后 L2',singleRows(),'compact')+
cap('WSL2 只读本线程授权计数器。表格给出窄窗口里相应事件增量大于 0 的试验比例，先在各 vCPU 内汇总，再取 6 个 vCPU 的中位数。各列可能重叠，不强制合计 100%。')+
para('仅改变前段一个比特，后面测到本地 L2 需求填充的比例从 <b>23.4% 升到 51.0%</b>。依赖方向反过来，这个比例也反过来。两边都提前准备好基址，差距消失。')+
para('在每轮随机试验之前额外扫一遍 8 MiB 工作区，B 仍比 A 高约 26 个百分点。另一个需求请求事件也给出相似信号。')+
box('这个百分比能说明什么','它衡量一次窄窗口中是否出现指定事件。若目标已在 L1，可能看不到新填充。在途请求、测量自身以及其他访问也可能带来事件，因此不能把这些百分比直接当作 L2 命中率。','warm'),
'one.c　·　dense/ranges.csv　·　原始事件 43.01 / 43.02 / 43.08 / 64.60　·　'+perf,'','单次读取查来源')
def frontchart():
    vv=filt(readc('dense/cells.csv'),mode=3,warm=0)
    def fold(fn):
        d={}
        for (c,),b in groups(filt(vv,fn=fn),'cpu').items():
            d[c]={k:weighted(z,'localL2') for k,z in groups([dict(x,bin=x['gap']//4)for x in b],'bin').items()}
        return [100*med(t[(g,)]for t in d.values()) for g in range(40)]
    return graph(plot(list(range(0,160,4)),{0:'0',4:'16',8:'32',12:'48',16:'64',20:'80',24:'96',28:'112',32:'128',36:'144',39:'156'},
      [('A　原始直连',fold('direct'),slate),('B　接上依赖',fold('linked'),green)],[0,20,40,60,80,100],
      '前方每四行中，观察到本地 L2 需求填充事件的试验比例。',ht=244,ref=None,unit='%',band=[(64,128)]))
def ctab():
    c=readc('control/cells.csv')
    def cell(kind,m):return filt(c,kind=kind,mode=m)
    return table('读数窗口|加载计数 · 内圈|换到外圈|本地 L2 事件出现',[
        [label,f"{weighted(cell(kind,0),'w'):.2f}",f"{weighted(cell(kind,4),'w'):.2f}",f"{weighted(cell(kind,0),'localL2'):.3%}"]for label,kind in [('空窗口 · 仅算地址','empty'),('读一次 · 已经预读','primed'),('读一次 · 常规','regular'),('连续读同址两次','two')]],'compact')
page('12　/　距离曲线和测量开销','差异主要落在前方几十条缓存行',
'密集扫描从已读区内的 −8 行到前方 159 行。每轮随机打乱代码版本和距离。每次只测一条线，避免测量过程再产生长串顺序读取。',
frontchart()+
cap('横轴为 gap，单位为缓存行。每 4 行合并一组，横坐标为组内首行。纵轴是出现本地 L2 需求填充事件的比例。阴影是上一页汇总的 64–127 行。')+
para('在 0–15 行，两版都超过 80%。64–95 行从 31.2% 变成 62.0%。到 128–135 行，两版都已低于 1%。距离曲线受工作集、预热和读取前的测量开销影响，不能把 128 行定为芯片的硬上限。')+
h('先测空窗口，才知道仪器本身有多重')+
ctab()+
cap('控制实验使用另一套距离列表，跨全部试验按次数加权。内圈和外圈指 29.01 在四个 RDPMC 读数中的位置。空窗口仍有显著背景计数，不能从单次窗口的加载事件数直接反推程序中的指令条数。')+
para('密集试验共 3,354,624 次。丢弃 78 次计数器映射代次变化，保留 3,354,546 次。A、B 的 64–127 行区域合计 98,303 次，本地 L2 需求填充与另一事件 64.60 的原始增量相等比例约 99.34%。')+
box('怎样降低混淆','在 8 MiB 区域划分 128 个 64 KiB 槽，按奇数步长轮换，每次随机选择行对齐起点。四个计数器的读取用 LFENCE 分隔。两种事件存在相关性，数值一致只作交叉核验。','blue'),
'dense/cells.csv　·　control/cells.csv　·　regular-window.txt　·　empty-window.txt','','距离曲线与空窗口',theme='shrink')
def followplot():
    d=[-48,0,16,32,48,64,80,96,112,128,160,192]
    def r(os,sz):
        return [M(follow(os,sz,0,g),'ratio')for g in d]
    return graph(plot(d,dict(enumerate(d)),[('Windows · 32 KiB',r('win',32),green),('WSL2 · 32 KiB',r('guest',32),slate),('Windows · 8 KiB',r('win',8),orange)],[.9,1,1.1,1.2,1.3],
     '仅测后续相同的 2 KiB 读取，横轴为起始 gap，纵轴为前段 A 与 B 后的耗时比。',ht=226,band=[(64,96)]))
def folltab():
    tab=[]
    for s,k,w,d,a,b in [
        ('原始',32,0,64,'direct','linked'),('基址角色反转',32,0,64,'reversed0','reversed1'),
        ('两个基址均就绪',32,0,64,'stub0','stub1'),('增加预热',32,1,64,'direct','linked'),
        ('前段缩短到 8 KiB',8,0,64,'direct','linked'),('远处对照',32,0,192,'direct','linked')]:
        r=follow('win',k,w,d,a,b);g=follow('guest',k,w,d,a,b)
        tab.append([s,d,*nkey(r,'a','b',dp=1),high(M(r,'ratio')),high(M(g,'ratio'))])
    return table('前段和条件|gap|A 后时标|B 后时标|Windows|WSL2',tab,'compact')
page('13　/　独立的计时验证','不计前段时间，后面仍然更快',
'把硬件事件读数移出实验。执行完 A 或 B，调用同一个函数，连续读 32 条缓存行。只计这段 2 KiB 的时间，执行的指令地址、条数和顺序都相同。',
followplot()+
cap('横轴为后段起始位置，单位为缓存行。纵轴为同一段代码在两种前段之后的用时比 A/B。大于 1 表示接在 B 后面更快。−48 落在已访问区域。')+
folltab()+
cap('A 后、B 后两列是 Windows 的 TSC 时标计数，含共同的计时与屏障开销，不等于核心周期。每种条件在每个逻辑处理器上重复 1,024 次，两端各去掉 102 次再取平均。先在各处理器内比值，再取 6 个比值的中位数。')+
para('前段 32 KiB、gap = 64 时，Windows 六个处理器编号上同一后段都变快，中位吞吐提高 <b>16.0%</b>。反向对照全部变慢。前段只读 8 KiB，或把后段放到 192 行外，差距缩到约 1% 以内。')+
box('这一条证据为什么重要','前段的指令执行时间不在计时区里，后段也没读计数器。因此前段留下的状态足以影响后续读取。结合前两页，本地 L2 填充是有直接证据的关联项，在途请求等因素仍可能参与。'),
'follow.c　·　suffix-win/suffix.csv　·　suffix-guest/suffix.csv　·　每个平台 2,211,840 次测量。','','相同的后段也加速')

def hints():
    xx=[0,64,128,192,256,320,384,448,512,576,640,768,1024]
    y=[M(nat('samehint','h'+str(d)))for d in xx]
    p=graph(plot(xx,dict(enumerate(xx)),[('同一条 PREFETCHT0，B 调整提示距离，A 固定为 0 B',y,green)],[.9,1,1.1,1.2,1.3,1.4,1.5],'T0 的位移扫描。',ht=202,band=[(128,448)]))
    t=[]
    for d in (0,128,256,448,512,640,1024):
        v=nat('samehint','h'+str(d))
        t.append([str(d)+' B',ratepct(v),*nkey(v,'BswFill','BallL2','Bl2burstL3')])
    return p+table('B 提示距离|变化|软件预取填充|本地 L2 填充|Burst 去 L3',t,'compact')
page('14　/　干预预取提示','预取指令相同，传入的地址决定收益',
'主流和字节流仍相隔 512 B。两版都在第三对之前执行一次 PREFETCHT0，且都走直接基址。热循环的机器码完全一样，只改传入提示指针的值。',
hints()+
cap('Windows 原生。横轴为提示地址相对每轮起始 p+i 的字节数，每轮覆盖 256 B。每点 8 组计入吞吐变化，其中 4 组读软件预取事件，另 4 组读填充和 Burst。右三列均为 B 版每条主流缓存行的事件数。')+
para('指向 +256 B 时，吞吐提高 '+pc(nat('samehint','h256'))+'。指向 +1,024 B 时，软件预取填充计数反而更高，但吞吐变化只有 '+pc(nat('samehint','h1024'))+'。仅靠软件预取搬了多少数据，解释不了曲线。')+
h('换成别的提示，结果还一样吗？')+
para('另做一组以同址 LEA 为对照的实验。提示都取 +256 B，T0 为 '+pc(nat('hint','prefetcht0256'))+'，T1 为 '+pc(nat('hint','prefetcht1256'))+'，NTA 为 '+pc(nat('hint','prefetchnta256'))+'。这些比值的基准不同，不能与上图直接相减。')+
box('两个优化能不能叠加','把 +256 B 的 T0 同时放到原来的一比特 A/B 两版里，原生测到依赖带来的额外增益只剩 '+pc(nat('treat','t0'))+'。两种改动可能改善相同的瓶颈。生产代码仍应和完全没有提示指令的版本比较，并保证地址计算合法。','blue'),
'samehint / hint / treat　·　软件预取填充为事件 59.DF。','samehint hint treat','移动软件预取提示')

def permtable():
    v=[]
    for nm,t in [('只调字节顺序','B0312'),('只调后两条字节','B0132'),('只调后两条向量','Z0132'),('只调向量顺序','Z1320'),('整对循环左移','P1203'),('原顺序副本','same')]:
        z=nat('perm',t);w=pick('order','perm'+(t if t!='same'else 'B0123'))
        v.append([nm,('0123'if t=='same'else t[1:]),ratepct(z),ratepct(w),shift(z,'allL2')])
    return table('移动对象|顺序|Windows|WSL2|Windows 本地 L2 / 行',v,'compact',2)
def apps():
    a=[]
    for k,desc in [('sad','两段逐字节绝对差之和'),('refbyte','每 64 B 与一个参考字节求差'),('sumprobe','全量求和与每行抽样求和')]:
        y=nat('app',k+'2')
        a.append([desc,ratepct(y),ratepct(nat('app',k+'near')),ratepct(nat('app',k+('t0'if k=='sumprobe'else'staged')))])
    return table('有实际输出的计算|接上依赖|主流在前|另一个优化',a,'compact')
page('15　/　从微基准到有效工作','换读取顺序，能保住多少收益？',
'先把每轮的 4 对读取编号为 0、1、2、3，保持读取地址的集合不变，只移动指令。随后让加载参与实际计算，校验结果。',
h('只动一条流，也能改变另一条流的处境')+
permtable()+
cap('基准为原始 A。0132 表示将最后两项交换。Windows 每种 8 组，WSL2 每种 28 组。穷举了只动字节、只动向量、整对移动三类各 24 种排列。原生验证抽取了其中部分候选。')+
para('交换最后两条向量时，字节流完全没动，吞吐仍提高 '+pc(nat('perm','Z0132'))+'。d 从 512 B 改成 511 B 后，同样的重排只带来 '+pc(nat('perm','Znear'))+'。这类收益很依赖初始读流。')+
h('让每次加载真正参与输出')+
apps()+
cap('Windows 每格 8 组。第一列变化在保留条件传送的 A/B 间比。其余两列各自与去掉 CMOV、远端优先的代码比。末列前两行把近端四条主读取集中放在前面，最后一行加每轮一次 +256 B 的 T0。')+
para('在全量与抽样相加的汇编版本中，直接改变依赖仍有 '+pc(nat('app','sumprobe2'))+'，换成主流在前有 '+pc(nat('app','sumprobenear'))+'。两段绝对差计算中的依赖改动却是 '+pc(nat('app','sad2'))+'。这时两路都读整行，寄存器与运算依赖也变了。')+
box('保留计算语义的前提','这些实验使用普通只读数组和无符号求和。设备寄存器、原子访问、有写入别名或依赖舍入顺序的浮点归约，不能直接套用。两平台各通过 7,007 次标量对照和 509 次只读运行检查。','warm'),
'more_loops.py　·　verify.c　·　final-win-verify.txt　·　final-linux-verify.txt','perm order app functional','重排与实际计算')
tr=readc('transfer-blocks.csv')
def compilers():
    rows=[]
    for nm,cc,lines,ins in [('GCC 15.2','cg',4,19),('GCC 加 -funroll-loops','cgu',8,35),('Clang 22.1','cc',16,67),('Clang 加 -fno-unroll-loops','ccu',4,19)]:
        x=nat(cc,'cpp4096x0')
        rows.append([nm,lines*64,ins,ratepct(x),ratepct(nat(cc,'cpp8192x0')),shift(x,'allL2')])
    return table('编译方式|B / 轮|指令 / 轮|4 MiB|8 MiB|4 MiB 本地 L2',rows,'compact')
def transferTable():
    rr=[]
    for k,s in [(8,'8 KiB'),(256,'256 KiB'),(1024,'1 MiB'),(2048,'2 MiB'),(4096,'4 MiB'),(8192,'8 MiB'),(16384,'16 MiB'),(65536,'64 MiB')]:
        r=[]
        for cc in ('gcc','clang'):
            v=filt(tr,cc=cc,kib=k,offset=0)
            r+=[shift(v,'',1),high(M(v,'speed'),.05)]
        rr.append([s,*r])
    return table('主流跨度|GCC · GB/s|变化|Clang · GB/s|变化',rr,'compact')
page('16　/　C++17 示例','让两路指针从同一位置出发',
'例程返回两个和。设数组长度为 size，n = max(size − 512, 0)。第一个和覆盖前 n 字节，第二个和从字节 512 开始，每隔 64 B 取一个字节，一直取到数组末尾。',
para('direct 把 p 和 p+512 交给同一向量函数。shifted 传两次 p，让两路在相同行上读取，再减去最前面的 8 个样本，补上末端样本。代码处理非整块尾部，下面的速度已计入首尾修正。')+
h('不采集硬件计数，测完整调用的真实时间')+
transferTable()+
cap('Windows，行对齐，-O3 -mtune=znver4。每行每编译器 72 个配对组，分别给出 direct 与 shifted 的中位 GB/s，以及组内吞吐提升的中位数。每个编译器与长度另外测了起点偏移 1 B、32 B。')+
h('改编译器展开选项，重新用 uProf 看每周期吞吐')+
compilers()+
cap('每格 10 组，指令数来自最终反汇编中完整的热循环。最后一列为每主流行的本地 L2 填充数，由 direct 到 shifted。两次实验的频率、干扰和测量口径不同。')+
para('即便都处理 256 B、都执行 19 条指令，GCC 和关闭自动展开的 Clang 读序仍不同。GCC 先处理主流第 0 行，随后取样本 1、0、2。Clang 先处理第 1 行，随后取样本 0，再回第 0 行。')+
box('工程选择','小数组的修正成本可能抵消收益。若能从已经读进寄存器的向量直接抽样，还可省掉第二路访问。第 23 页用等价的 AVX2 与 AVX-512 版本实测。','blue'),
'transfer-blocks.csv　·　app-*-loop.txt　·　fusion.cpp　·　zen4_sum_sample.hpp','cg cc cgu ccu','C++ 与编译器',theme='shrink')
