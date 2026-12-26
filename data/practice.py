"""Engineering checklist and measurement notes."""
from atlas import *
def howto():
    page('17　/　优化流程','给 Zen 4 向量循环做一次针对性体检',
    '适用场景是两路或多路读取落在同一片普通内存里，单线程长时间顺序遍历。优先验证自己程序里的瓶颈，再决定是否修改循环。',
    h('第一步　先画出一轮读取的行号')+
    code('''p 表示主指针，q 表示额外读取的起点
按实际汇编顺序记录 floor(address / 64)
例　q = p + 512，p 行对齐，先读 q
    q0 p0 q1 p1 q2 p2 q3 p3  →  8 0 9 1 10 2 11 3''')+
    para('找出同时读取同一缓存行的两个位置，标记哪个地址依赖刚算出的值。行内偏移也要记录。若两路相隔很远或完全独立，不要直接套用 8 行的结论。')+
    h('第二步　保持输出一致，逐个试改')+
    table('先看到的现象|优先尝试的改动|需要一起核验',[
        ['只有超出 L2 才慢','在 L2 两侧取点，再测 4、8、64 MiB','真实跨度及并发负载'],
        ['前方稀疏读取和主流重叠','改为同起点抽样，补偿头尾','输出、越界和小数组成本'],
        ['偏移改变 1 B 就变速','扫缓存行边界两侧，移动共同起点','行号差、同一页内位置'],
        ['两种重排结果不同','先移动一个流，再移动整对','编译器最终顺序及展开倍数'],
        ['想加入预取指令','保留无提示基线，扫近、中、远距离','软件填充与每周期吞吐'],
        ['想减少重复读取','比较寄存器抽样、额外标量读取','加载派发、运算量和端到端时间']],'compact',3)+
    h('第三步　决定保留哪种实现')+
    para('先通过标量答案、最短长度、非整块尾部和保护页测试。再用同一缓冲区交错运行两版，记录组内比值、四分位区间与胜组数。更换编译器、对齐方式、工作集和真实输入，检查是否仍值得维护。')+
    pair(box('适合优先保留','不加额外依赖即可消除异常，常用输入的完整调用更快。对小数组代价明显时，可给它单独保留简单路径。'),
    box('仍需继续核查','只有某个机器码布局或某个地址赢，或只有单个计数器好看。先查 A/A、代码位置、后台干扰和结果校验。','warm'))+
    box('关于位宽','同样是 AVX-512，不同指令组合、依赖和访存布局会带来不同结果。这里的读取效应在标量版本也出现。先修读流，再比较 YMM 与 ZMM。','blue'),
    '配套示例 zen4_sum_sample.hpp　·　四种等价实现与实测见第 23 页。','','实际优化步骤',theme='shrink')
    def sens():
        v=readc('results/alignment.csv')
        def get(s,t,e):return filt(v,shift_ms=s,trim_ms=t,max_error_pct=e)[0]
        r=[]
        for s,t,e in [(0,17,'all'),(0,17,2),(0,17,5),(0,17,10),(-6,17,5),(6,17,5),(0,9,5),(0,25,5)]:
            z=get(s,t,e)
            r.append([str(s)+' ms',str(t)+' ms','不筛选' if e=='all'else str(e)+'%',z['blocks'],z['wins'],pct(z['rate']),pct(z['speed'])])
        return table('时间轴平移|每端裁去|允许误差|保留组|周期胜组|每周期|按秒',r,'compact')
    page('18　/　测量质量','把别的进程算进来，会改变结论吗？',
    'Windows 驱动模式按选定逻辑处理器计数，同一处理器上运行的其他用户任务也可能进入读数。原生实验同时记录程序进度，对计数做独立核对。'+driv+'。',
    h('每个原生配对组怎样测')+
    para('一个进程在同一线程内按 ABBA 或 BAAB 运行。主实验每段至少 215 ms，段间插入低 IPC 的整数乘法标记。用标记匹配 uProf 时间轴，匹配过程不看 A/B 结果。请求 16 ms 间隔，两端各裁去 17 ms 后只取完整区间。')+
    code('''预计指令数 = 根据进度插值得到的主流行数 × 每行指令数
计数误差   = 实际退休指令数 / 预计指令数 − 1
每行事件数 ≈ 区间事件总数 / 区间退休指令总数 × 每行指令数''')+
    para('主循环每 4 行 14 条指令，另计入口、退出与调用开销。完整吞吐单独用实际工作量和实际时间计算。两次 A 与两次 B 各取几何平均，形成一组。每行事件数则在同侧两次之间取算术平均。')+
    h('把时间对齐和筛选方法都改一遍')+
    sens()+
    cap('筛选行要求同组四段全部合格，每段至少 4 个完整区间，时间标记评分至少 0.7，计数误差绝对值不超过表中阈值。主结果保留全部组。这里的胜组按每周期吞吐计算。')+
    para('5 个 Windows 处理器编号各自的配对中位提升为 20.4%–32.7%。ABBA、BAAB 各 82 组，分别为 '+pc(filt(pri,first=0))+'、'+pc(filt(pri,first=1))+'。这些重复来自同一颗处理器，无法代表所有 Zen 4。')+
    box('独立路径的价值','WSL2 只计当前线程的用户态，用组计数校验运行时间等于启用时间。已知 1,600 万条指令的校准段读到 16,000,039。虚拟 CPU 绑定仍无法保证宿主物理位置恒定。'+perf+'。','blue'),
    'align.py　·　results/alignment.csv　·　calibration.txt　·　严格核对是敏感性分析。','main','采集方法与干扰',theme='shrink')
    page('19　/　事件字典','哪些数字可以一起解释？',
    '本机 CPUID 为 00A70F52，Family 19h、Model 75h、Stepping 2。编码以安装目录内的事件表为准。其他型号应先查表，同名或近似命名的计数不保证等价。',
    h('表中编号用十六进制，点右侧是单元掩码')+
    table('事件.掩码|记录的内容|解读限制',[
        ['C0.00 / 76.00','退休指令 / 非停机周期','每个事件组共同采集'],
        ['29.01 / C1.00','加载派发 / 退休操作','事件层级与机器指令不同'],
        ['43.01 / 43.02','需求填充来自本地 L2 / 同 CCX','同 CCX 含 L3 或其他 L2'],
        ['44.01 / 44.02','所有数据填充的对应来源','包含需求与预取'],
        ['43.08 / 44.08','同节点的 DRAM 或 I/O 来源','不能据此换算内存总带宽'],
        ['64.08 / 64.60','非 L2 预取的数据请求未中 / 命中','与填充事件统计对象不同'],
        ['70.FF / 71.FF','L2 预取命中 L2 / 未中后命中 L3','只看流水线接受的请求'],
        ['70.08 / 71.08','以上两项的 L2Burst 子类','没有给出内部算法'],
        ['70.01 / 71.01','以上两项的 L2Stream 子类','和 Burst 分开统计'],
        ['5F.00 / AE.02','MAB 累计占用 / 加载队列停顿','量纲不同，不能直接相加'],
        ['D6.02 / C3.00','队首未完成的无退休周期 / 误预测','停顿原因之间可能重叠'],
        ['59.DF','由软件预取引发的数据填充','不同于执行过的提示条数']],'compact',3)+
    para('本机表位于 '+ch('bin/Data/Events/0x19_0x7.xml')+'。事件分组与原始配置见 events.py。公共定义可对照 '+lin+' 和 '+mem+'。')+
    h('两项容易误用的读数')+
    para('把 70 和 71 的总掩码 FF 分解为 01、08 和 F6。分别对 599 和 583 个原始时间区间核对，三项之和逐个等于总数。若先分别取中位数，同样的等式不一定成立。')+
    para('47.01 在这台机器上没有通过跨行计数校准。完全对齐的 ZMM 在 8 KiB、4 MiB 时也分别读出约 1.10、2.64 次/行。因此没有用它推断发生了多少次跨行或内部拆分。')+
    box('采集上限','Windows 11 build 26300，Hyper-V 环境。AMD uProf 报告 6 个可用核心计数器，IBS 不可用。未采集共享 L3 专用计数。本报告出现的 L3 分类来自核心事件。IBS 的功能见 '+ibs+'。','warm'),
    '公开资料按对应版本解释，所有实测数字均来自这台 8745H。','ma main','事件字典和限制',theme='shrink')
    page('20　/　复测入口','从复现一个比特开始',
    '本机已安装 '+uprof+'，版本 6.0.1520。复现实验包保留源代码、生成的汇编、配置、脱敏后的逐区间计数和每次测量结果。原始大样本另包提供。',
    h('先做短复测')+
    code(r'''# Windows PowerShell，在解压后的实验目录运行
$env:Path = "C:\D\mingw64\bin;$env:Path"
python replay.py --cpu 4 --rounds 3

# Linux 或 WSL2，在同一目录下运行
python3 replay.py --cpu 4 --rounds 3''')+
    para('上面的编译器路径取自本机。短复测需要 x86-64 GCC、Python 3、AVX-512F/BW 和可用的核心计数器。Windows 走 uProfPcm，Linux 走本线程 perf_event_open。每次复测写入单独目录，先跑正确性检查。')+
    table('观察项|怎样判断',[
        [ch('orig / reverse'),'一个方向变快，交换基址角色后变慢。'],
        [ch('steady / same'),'两边都就绪，或同一函数重复，波动应比主要效果小。'],
        [ch('near'),'d 改成 511 B，依赖带来的大幅收益应减弱。'],
        [ch('plainEdge'),'同一无条件传送的循环，仅切换 511 B 与 512 B。'],
        [ch('L2/line / BurstL3'),'核对两个方向的事件变化，先看幅度，再看吞吐。']],'compact',2)+
    h('不采集新数据，也能重做分析')+
    code('''python verify_release.py
python rebuild.py --report rebuilt

# 如已把原始大样本解压到同一目录，可改用
python rebuild.py --raw --report rebuilt''')+
    cap('第一条校验文件，两个重算命令任选其一。建议使用工作副本。脚本还会生成一份离线 HTML，方便和原报告对比。')+
    box('从哪里查数据','HTML 版各页脚的实验名可以跳到离线数据浏览器，按平台、实验和标签筛选，展开原始事件中位数。完整目录和编译参数见包内 README.md。硬件选项见 '+pcmopts+'。','blue'),
    '基准使用额外分配的可读边界，不能把汇编中的前向读取直接复制到未留边界的数组。','triad main','怎样复测',theme='shrink')
def walk_page():
    def t(stem,L,src='uProf'):return filt(readc('results/walk.csv'),stem=stem,L=L,src=src)[0]
    def matrixwalk():
        tbl=[]
        for label,stem,ll in [('字节在前，依赖在第 3 对','zbefore2',[7,8,9]),('向量在前，依赖在第 1 对','zafter0',[8,9,10])]:
            for L in ll:
                r=[t(k+stem,L,v)for v in ['uProf','WSL']for k in ['edge','back']]
                tbl.append([label,L,*[high(x['rate'])for x in r]])
        return table('读取方式|领先|原生正向|原生反向|WSL 正向|WSL 反向',tbl,'compact')
    def counters():
        b=[]
        for label,stem,L in [('正向 · 先字节','edgezbefore2',8),('反向 · 先字节','backzbefore2',8),('正向 · 先向量','edgezafter0',9),('反向 · 先向量','backzafter0',9)]:
            v=t(stem,L)
            b.append([label,f'{v["d"]:+d} B',shift([v],'allL2'),shift([v],'l2burstL3')])
        return table('前进方向|实际字节偏移|本地 L2 / 行|Burst 去 L3 / 行',b,'compact')
    page('补充实测 A　/　逆序扫描','从数组尾部往回读，响应跟着翻转',
    '正向走时，领先意味着地址更高。倒着走时，领先意味着地址更低。为了让两路真的反向移动，既反转块间步进，也反转每轮四个行内位置的顺序。',
    h('把两个遍历方向放在同一张表上')+matrixwalk()+
    cap('主流 4 MiB。领先量按遍历方向计，单位为行。每格 Windows 原生 8 组或 WSL2 48 组。每一对 A/B 都只改变一处基址选择。正向和反向的循环控制指令不同，只比较各自组内的效应。')+
    h('同一个现象，两种偏移符号')+counters()+
    cap('Windows 原生，核心事件 44.01 与 71.08。循环在反向遍历时仍有充足的前置可读区，不会读出已分配的范围。')+
    para('若只有固定的正地址差 +512 B 起作用，倒着读时改成 −512 B 就应失效。这里两种顺序都保持了对应的峰值位置。直接把探针移到遍历后方也不能产生相同的效果。')+
    para('在 WSL2 正向、先读字节、第三对接上依赖的条件下，探针领先 8 行时变化为 '+pct(t('edgezbefore2',8,'WSL')['rate'])+'，落后 8 行时为 '+pct(t('edgezbefore2',-8,'WSL')['rate'])+'。')+
    box('合理解释能走到哪一步','按访问方向计算行号差，比只看地址常量更有解释力。先字节和先向量时的两种峰值都对应同一行两次读取相隔 17 个加载位置。这个数是程序顺序的算术结果，无法据此推出硬件队列长度或历史表大小。','blue'),
    'walk.py　·　results/walk.csv　·　walk-build/back.S　·　walk-build/win.txt','walk','反向遍历的验证')

def fused_page():
    f=readc('results/fusion.csv')
    if not nat('fg'):return
    xrows=[]
    for k,s in [(8,'8 KiB'),(256,'256 KiB'),(1024,'1 MiB'),(2048,'2 MiB'),(4096,'4 MiB'),(8192,'8 MiB'),(16384,'16 MiB'),(65536,'64 MiB')]:
        r=[s]
        for cc in ('gcc','clang'):
            x=filt(f,kib=k,offset=0,cc=cc)[0]
            r+=[high(x[v],.10)for v in ['shiftedDirect','ymmDirect','zmmDirect']]
        xrows.append(r)
    tbl=[]
    for name,cc in [('GCC','fg'),('Clang','fc')]:
        for s,k in [('原版','direct4'),('同起点','shift4'),('YMM 抽样','fused4')]:
            v=nat(cc,k)
            tbl.append([name+' · '+s,shift(v,'ld',2),shift(v,'ops',2),shift(v,'allL2',2),ratepct(v)])
    page('补充实测 B　/　四种求和实现','省一条加载，值得多做一条运算吗？',
    '将第 17 页的两个和保留。现在可以从已读入的向量中用掩码保留每行第一个字节，再用向量整数加法累加。两种新写法同样修正首尾，不再需要额外的逐字节读取。',
    h('完整计时　·　每一列都相对于同编译器的原版')+
    table('主流跨度|GCC 同起点|GCC YMM|GCC ZMM|Clang 同起点|Clang YMM|Clang ZMM',xrows,'compact')+
    cap('同起点为 shifted。YMM、ZMM 分别为 fused256、fused512，使用 AVX2 与 AVX-512BW。行对齐，每格 96 个平衡顺序测量组。此表是四种实现同场的另一轮计时，因此同起点一列与第 17 页数值有差别。')+
    h('原生 uProf　·　4 MiB，B 始终为 ZMM 抽样')+
    table('A 基线|加载派发 / 行|退休操作 / 行|本地 L2 / 行|每周期变化',tbl,'compact')+
    cap('计数列从 A 到 B。每行 16 组，check 与 trace 各 8 组。4 MiB 是主流长度，调用时传入的数组长 4 MiB + 512 B。内存操作数由反汇编确认，事件计数含调用等开销。')+
    para('同起点已让两路读取集中在同一条线上。再把样本移入寄存器，虽然加载派发减少约一半，退休操作却每行增加约一次。和同起点相比，ZMM 抽样在 GCC、Clang 这轮分别为 '+pc(nat('fg','shift4'))+'、'+pc(nat('fc','shift4'))+'。')+
    box('在这台机器上的选择','同起点是这一例中值得优先试的改动。小工作集仍保留原版。位宽比较包含指令调度和展开差异，不能从中推出单条指令吞吐。四个实现均经 GCC、Clang 与强制标量回退三套构建验证，每套 20,901 个用例。')+
    '<div id="compilerlab" class="no-print"></div>',
    'fusion.cpp　·　fusion_pmc.py　·　results/fusion.csv　·　fusion-*-bodies.txt','fg fc','减少加载的代价',theme='shrink')
def compose():
    howto()
    walk_page()
    fused_page()
