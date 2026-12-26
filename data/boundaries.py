from atlas import *
def padding():
    tests=readc('results/spacing.csv')
    def one(k,os='uProf',g='trace'):return filt(tests,tag=k,src=os,group=g)[0]
    tab=[]
    for name,t in [('字 向','orig2L8'),('字 算 向','padz1aL8'),('字 热 向','padz1hL8'),('字 向 算 算','padz2aL8'),('字 向 热 热','padz2hL8'),
        ('字 热 向','padz1hL5'),('字 向 热 热','padz2hL4')]:
        z=one(t);w=one(t,'WSL')
        tab.append([name,z['L'],z['interval'],high(z['rate'],.15),high(w['rate'],.15),shift([z],'allL2')])
    pr=[]
    for t in ['orig2L8','padz1hL5','padz2hL3','padz2hL4','padz2hL5','padz2aL8']:
        r=nat('padrepeat',t);v=filt(r,ok=1)
        title={'orig2':'原循环','padz1h':'字 热 向','padz2h':'字 向 热 热','padz2a':'字 向 算 算'}[t.split('L')[0]]
        pr.append([title,t[-1],ratepct(r),f'{W(r)} / {len(r)}',len(v),pc(v)if v else '—'])
    page('补充实测 C　/　隔开两个解释','“相差 17 次加载”足够解释吗？',
    '在两路顺序读取中加入对固定地址的重复读取，改变同一行先后两次出现的加载位置。再用等长的 LEA 作对照，保留地址计算、寄存器和指令布局。',
    para('下表中“字”指探针，“向”指主向量，“热”读取主流末端 64 KiB 以外的固定 8 B，“算”只用 LEA 算地址。差值按程序顺序数加载位置，忽略 LEA。')+
    table('每对指令顺序|领先行数|位置差|Windows|WSL2|原生本地 L2 / 行',tab,'compact')+
    cap('原生每格 8 组，WSL2 每格 48 组。A/B 只在第三对的字节读取上差一位。相同位置的“算”和“热”也逐字节核对过，只有 LEA / MOV 操作码不同。')+
    para('“字 热 向”让位置差变成 3L+2，“字 向 热 热”则为 4L+1。L 分别取 5 和 4 时都得到 17，但都没有稳定重现原始幅度。L 固定为 8 时，用真实读取替代地址计算，依赖的效应通常也会减弱。')+
    h('为何复查领先 4 行的那个点')+
    para('第一轮 Windows 的“字 向 热 热”出现 '+pct(one('padz2hL4')['rate'])+'，只有 3 / 8 组通过进度核对。下面重新采样，并加入两侧邻居。原先的 8 组没有合并进来。')+
    table('原生复测|领先行数|全部变化|B 胜|严格组|严格变化',pr,'compact')+
    box('结论的适用范围','加载位置差为 17 本身不够。额外读取即使大多来自近端，也会改变调度与资源使用。反过来，行号差为 8 同样不能脱离加载顺序和条数独立使用。','blue'),
    'spacing.py　·　padrepeat.py　·　results/spacing.csv　·　results/padrepeat.csv','spacing padload padrepeat','检验 17 次加载的猜想',theme='shrink')
def crossover():
    def one(k,os='uProf'):return filt(readc('results/edge.csv'),tag=k,src=os)[0]
    z=nat('edge','recovery');c=filt(z,ok=1)
    seq=[('在 511 B 切换一比特','left'),('在 512 B 切换一比特','center'),('在 576 B 切换一比特','right'),
       ('A 从 511 移到 512 B','into0'),('B 从 511 移到 512 B','into1'),('A 从 512 移到 576 B','out0'),('B 从 512 移到 576 B','out1'),
       ('A 的 511 B 对 B 的 512 B','recovery'),('去掉 CMOV，511 到 512 B','base'),('无额外字节流，改空参数','noprobe'),('A 的 512 B 重复测量','repeat')]
    tablebody=[]
    for label,k in seq:
        x=one(k);w=one(k,'WSL')
        tablebody.append([label,high(x['rate']),high(w['rate']),x['passed'],shift([x],'allL2')])
    page('补充实测 D　/　换基准直接比较','四成收益，有多少是挽回的损失？',
    '在同一个环境内直接比较偏移边界两侧，单独测每次变化。保持代码 A 不变，跨过 512 B 后吞吐明显下降。代码 B 的较大降幅出现在 576 B。',
    kpi([(pct(one('into0')['rate']),'A 从 511 移到 512 B'),(pct(one('into1')['rate']),'B 从 511 移到 512 B'),(pct(one('out1')['rate']),'B 从 512 移到 576 B')])+
    table('从前者改为后者|Windows|WSL2|严格组|原生本地 L2 / 行',tablebody,'compact')+
    cap('前两列为每周期吞吐变化。每行 Windows 16 组，WSL2 144 组，均由单独的 ABBA / BAAB 对照产生。严格组列为 Windows 中四段均通过核对的组数。最右列是原生全部组的事件中位数。')+
    h('最有解释力的是第八行')+
    para('把 B 的 512 B 版本直接和 A 的 511 B 版本比较，Windows 每周期吞吐变化为 '+pc(z)+'，按秒为 '+pc(z,'speed')+'。每周期比值的四分位区间是 '+gi(z)+'。只看严格通过的 '+str(len(c))+' 组，每周期变化为 '+pc(c)+'。可支持的结论是大体回到边界前的水平。')+
    para('再去掉条件传送，只保留交错读取，从 511 B 移到 512 B 仍掉速。去掉整条字节流，修改同一个未使用的参数，差异就小得多。')+
    box('把这个结论带回实际代码','首先画出基准版在相邻距离上的绝对性能，再看修改版。如果基准恰好落在局部低点，用附近的正常表现再对照一次。原先的 40.3% 是真实的组内提升，向量计算单元的峰值并没有因此提高四成。'),
    'edgecheck.py　·　results/edge.csv　·　同一台 8745H，4 MiB 连续只读。','edge','收益来自哪一侧',theme='shrink')
def extend():
    padding()
    crossover()
