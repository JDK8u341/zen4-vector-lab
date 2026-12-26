from combine import *
labels=['寄存器 VPOPCNTB','寄存器 VPERMB，32 项表','8 KiB','8 KiB，+64 B','8 KiB，+192 B','8 KiB，+2048 B','256 KiB','256 KiB，+64 B','256 KiB，+192 B','256 KiB，+2048 B','4 MiB','64 MiB','生命游戏位切片规则']
md=['''# Ryzen 7 8745H 上的 AVX-512 实测

**8 KiB 热缓存逐字节计数用 256 位就能拿到几乎全部加速。** 输入和输出都是页对齐时，相对 AVX2 查表，256 位的配对加速比在 GCC 和 Clang 下分别是 1.68× 和 1.69×。再加宽至 512 位，配对吞吐量变化均不到 0.5%。64 MiB 单向遍历选 256 位。对已对齐的生命游戏位平面，GCC 生成的 512 位规则计算代码表现更好。

## 如何读表

- 256 位指 AVX-512VL 的 YMM 版本，512 位指 ZMM 版本。两者都能使用专用的逐字节计数指令。AVX2 对照使用两次半字节查表和加法。
- 每套编译器独立启动 3 次，每次 36 轮。每个项目共 108 组配对。下表的倍率是每轮先算 512 位吞吐量 ÷ 256 位吞吐量，再取中位数。大于 1 表示 512 位更快。两列吞吐量各自取中位数，直接相除与配对倍率会有差异。
- 中间 50% 是配对倍率的第 25 至第 75 百分位，体现测试波动。最后一列是 3 次独立启动各自的配对倍率中位数。Windows 后台负载有波动，测试未停用其他进程，也未锁定 CPU 频率。
- 数组行的吞吐量单位为十亿个细胞/秒。每个输入字节代表一个细胞已打包的八邻居，输出一个字节的邻居数。标注的是单个数组大小。输入和输出相隔 64 MiB 加表中偏移，未标注偏移时为 0。两边始终 64 字节对齐。部分 +64 B 和 +192 B 布局在一些进程中出现明显掉速，无法仅凭本次计时确定微架构原因。
- 寄存器行的单位为十亿字节操作/秒。12 条独立运算链，仅测指令吞吐。VPERMB 在两种位宽上查同一张 32 项表，512 位版在上下两半各存一份表。
- 位切片行的单位为十亿个细胞/秒。输入为八张邻居位平面和一张当前状态位平面，每张 2 KiB。此项只计算 B3/S23 生死规则，省去了空间移位、边界处理和整盘迭代。它与逐字节计数做的工作不同，不宜横向比较绝对值。
''']
for c in compilers:
    md.append(f'''## {c}

| 项目 | AVX2 | 256 位 | 512 位 | 512 / 256 | 中间 50% | 512 胜出轮数 | 各次运行的倍率 |
|---|---:|---:|---:|---:|---:|---:|---:|''')
    for t,label in zip(tests,labels):
        y,z,r,a,ya,za,q1,q3,w,b=s(c,t)
        aa='—' if math.isnan(a) else f'{a:.2f}'
        md.append(f'| {label} | {aa} | {y:.2f} | {z:.2f} | {r:.4f}× | {q1:.3f}–{q3:.3f} | {w}/108 | '+ ' / '.join(f'{x:.3f}' for x in b)+' |')
    md.append('')
md.append(r'''## 环境与复现

本机 AMD Ryzen 7 8745H，Windows x64，单线程固定在逻辑处理器 4，使用原有的 Bitsum Highest Performance 电源方案。测试程序用 CPUID 和 XCR0 检查指令与操作系统支持。代码依据原对话给出的三种内核重建，原沙箱文件不可用。旧 Xeon 测试的绝对数值不用于本次计算。

逐字节计数与标量结果逐项核对。生命游戏规则另行穷举 512 种局部状态。两套编译器都通过检查。用 llvm-objdump 检查了两个可执行文件，数组主循环均为每次四条 YMM 或 ZMM 的 VPOPCNTB，对照循环为 VPSHUFB。按固定种子生成输入，每轮随机排列测试项目，组内均衡轮换各版本的先后次序。每个样本先预热，再用 QueryPerformanceCounter 计时，保留全部正式样本。

在包含 duel.cpp 的目录用 PowerShell 运行。先将本机 MinGW 的 bin 目录临时放到当前终端的搜索路径首位，避免编译器加载其他目录中同名的依赖库。以下命令按测试时的顺序分别写入六份 CSV。

~~~powershell
$env:Path = "C:\D\mingw64\bin;$env:Path"
$options = @('-O3','-mtune=znver4','-mxsave','-fno-unroll-loops','-std=c++17','-Wall','-Wextra','-D_CRT_SECURE_NO_WARNINGS')
g++ @options .\duel.cpp -o .\duel-gcc.exe
clang++ @options .\duel.cpp -o .\duel-clang.exe
foreach ($run in @('gcc-1','clang-1','clang-2','gcc-2','gcc-3','clang-3')) {
    $compiler = $run.Split('-')[0]
    & ".\duel-$compiler.exe" 4 36 ".\$run.csv"
}
~~~

samples.csv 汇集了 7,776 条正式记录，增加了 compiler 和 run 两列。用 compiler、run、test、round 四列配对，variant 区分三种实现。processed_bytes 统计处理的输入字节数，位切片按单张位平面计，乘 8 得到细胞数。寄存器项目统计向量宽度乘指令条数。seconds 为耗时，giga_units_per_s 为表中使用的吞吐量。
''')
Path('outputs/results.md').write_text('\n'.join(md),encoding='utf-8')

