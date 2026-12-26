> 这是原始实验包的说明。仓库目录供浏览源码，原始输入和校验清单位于[完整实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-PMC-Lab.zip)。请在新目录解压后运行下文命令。另见[复现导航](../../REPRODUCE.md)。

# Zen 4 向量计算优化指南 · 一比特实验室

目标机器为 Ryzen 7 8745H，8 核 16 线程，单线程实验。Windows 11 专业版 build 26300 上使用 AMD uProf 6.0.1520 的 AMDuProfPcm。另一条路径是同机 WSL2 的 Ubuntu 22.04 与 Linux 6.6.87.2，使用本线程的 perf_event_open 用户态事件。两个环境共享同一硅片。

最短的阅读顺序是报告第 3、4、5、7、10 和 25 页。先看看单比特为何会接上 CMOV 的结果，再看一条额外读取在 7、8、9 行距离时对吞吐的影响。原始循环只读取，不计算生命游戏，也没有写数据流。大量读取只为分离微架构现象，业务示例在 zen4_sum_sample.hpp。

## 先看结果

| 文件 | 含义 |
|---|---|
| results/effects.csv | 按平台、实验、标签和事件组统计配对结果，含组数、两侧函数名、偏移、CPU 编号和四分位区间 |
| results/counters.csv | 同一键下的各事件 A、B 中位数。用列 source、test、tag、group 与上一表关联 |
| results/sessions.csv | 每场原生 uProf 采集的时间区间、阶段、进度点和原始数值文件摘要 |
| results/alignment.csv | 主实验时间对齐、裁边、进度筛选的敏感性 |
| results/slide.csv | 移动 P 的行内起点 s，同时保持两路相对距离 d |
| results/holdout.csv | 480 个新位置和第一轮全部 20 个例外的独立复验 |
| results/walk.csv | 正向与反向遍历。L 按前进方向计，d 是实际有符号地址差 |
| results/spacing.csv、results/padrepeat.csv | 用 LEA 或实际读取改变每行的加载数，复查第一轮的异常 |
| results/edge.csv | A 和 B 各自跨越行边界的变化，以及跨版本直接比较 |
| transfer-blocks.csv、fusion-blocks.csv、results/fusion.csv | 两种和四种完整求和实现，均校验输出 |
| dense/cells.csv、dense/ranges.csv | 每一条探测线、各分段的事件出现比例 |
| suffix-win/suffix.csv、suffix-guest/suffix.csv | 只测相同的后续 32 条 ZMM 读取 |
| archive/original.asm、archive/equal-results.csv | 上一轮报告中与本次复验相关的函数和汇总 |

原生主实验合并 main 下的 orig、origII 以及不同事件组。HTML 中单行数据通常对应其中一个子集。对主效应求中位数时直接合并 native/pairs.csv 的行，不对各组中位数再取平均。其他列和单位见 data-notes.md。

## 快速复现

原始数据包是可选的。仅解压 Zen4-PMC-Lab.zip 即可查看所有报告表、快速复测或重新生成 HTML。需要 Python 3.10 或更新版本，统计分析只使用标准库。包内 tabulate.py 为本项目自己的读取工具，不依赖外部同名包。

在解压后的文件夹打开 PowerShell。第一条只检查数据。实测机上的 MinGW-w64 位于 C:\D\mingw64\bin。Windows 构建使用 GCC 15.2，额外的 Clang 测试使用 LLVM 22.1.8。

~~~powershell
python verify_release.py
$env:Path = "C:\D\mingw64\bin;$env:Path"
python replay.py --cpu 4 --rounds 3
~~~

Windows 复测会在一个新建目录内编译短基准，并调用安装目录中的 AMDuProfPcm.exe。默认安装路径为 C:\Program Files\AMD\AMDuProf\bin。安装位置不同可设 UPROF_PCM 为 exe 的完整路径。短复测仅请求指定逻辑处理器的用户模式核心计数，使用 uProf 自带驱动。无需更改启动策略、关闭虚拟化或调整系统安全设置。

同机 Linux 或 WSL2 下的快速复测流程如下。

~~~sh
python3 replay.py --cpu 4 --rounds 3
~~~

实测需要 x86-64 GCC、AVX-512F/BW、操作系统保存向量状态以及可用的核心 PMU。Linux 只申请调用线程的事件，排除内核与虚拟机管理器。某些系统未提供客体 PMU 或按策略禁止计数，可以直接使用随包数据。若逻辑处理器 4 不存在，请传入本机可用的编号。复测期间尽量减少同核心竞争，记录功耗模式。只读计数器的窄窗口实验还要由内核公开 cap_user_rdpmc，缺少时程序会报告错误并退出。

短复测先跑标量校验，再生成和执行交错的六种对照。Windows 用原生分段采集，Linux 每轮每个对照重复 16 组。时间、主频和后台应用会影响结果。首先看 orig、reverse 的方向是否相反，steady 和 same 是否接近 1，near 的大幅差异是否消退。程序直接打印的 rate 为 A 的每行周期数除以 B 的每行周期数。大于 1 表示 B 更快。

## 重新计算

校验应在刚解压时进行。下列重算命令会重写包内的派生 CSV，建议对工作副本执行。HTML 输出目录可自行命名，不需要联网。

~~~sh
python verify_release.py
python rebuild.py --report rebuilt
~~~

如需重做大量单次探测的汇总，把 Zen4-PMC-Raw.zip 解压到同一目录，让 RAW-SHA256SUMS.txt 与 README.md 并列。保留 .csv.gz 的压缩格式。随后执行以下命令。

~~~sh
python verify_release.py
python rebuild.py --raw --report rebuilt
~~~

若只需要重做正文和聚合表，使用 python rebuild.py --skip-pairs --report rebuilt。已重算过的工作目录用 python verify_release.py --data 再核验关键数据关系。重算后有些文本文件的行序、末位浮点数、换行格式或操作系统路径格式可能不同。很大的原始试验在解压前后可通过 SHA-256 清单逐文件核对。

## 编译和正确性

汇编的规范来源为 make_loops.py、more_loops.py、edge_loops.py。生成结果 loops.S、loops.inc 已附上。两个平台的汇编函数都按 Microsoft x64 参数寄存器排列。Windows 通过 MinGW-w64 编译，WSL2 使用 GCC 和 ms_abi。下面各组命令在项目根目录执行。

~~~sh
python make_loops.py
gcc -O2 -std=gnu11 -fno-tree-vectorize verify.c loops.S -o verify
gcc -O3 -std=gnu11 -mtune=generic -DEXTRA_SEGMENTS measure.c loops.S -o measure
gcc -O3 -std=gnu11 -mtune=generic -DEXTRA_SEGMENTS phase.c loops.S -o phase
~~~

Linux 运行 ./verify，Windows 运行 .\verify.exe。两平台分别用 objdump -dw -Mintel 对 measure 生成文本文件，再运行 python audit.py win.asm linux.asm archive/original.asm。指令字节核验依赖相同的汇编器布局和 NOP 填充。旧 Windows 参考函数逐字节相同，通常的 Linux 入口 NOP 顺序不同，故跨平台比较从热循环起点开始。place.py 另用明确填充做出一致的完整函数。

C++ 示例独立于所有分析脚本。头文件以 x86-64 GCC 或 Clang 为目标，启用 AVX2 或 AVX-512 的函数带有各自的 target 属性。避免给整个程序全局开启 AVX-512，否则调用者的普通代码也可能含有未做派发检查的指令。

~~~cpp
#include "zen4_sum_sample.hpp"
auto a = zen4_stream::direct(p, size);
auto b = zen4_stream::shifted(p, size);
auto c = zen4_stream::fused256(p, size);
auto d = zen4_stream::fused512(p, size);
~~~

p 和 size 表示普通可读字节数组及其总字节数，size 为零时可以使用空指针。返回值 dense 是前 max(size−512, 0) 字节之和，sparse 是从下标 512 到数组末尾每 64 B 抽样一次之和，两者均按 64 位无符号整数算术计算。四种写法等价。在 x86-64 GCC 或 Clang 上会检查 CPUID、OSXSAVE 与 XCR0。小数组以及缺少所需指令的环境走标量路径。可定义 Z4_SUM_SCALAR_ONLY 强制标量回退。接口不适用于设备内存、并发写入或要求严格读取次数的对象。

~~~powershell
g++ -std=c++17 -O3 -mtune=znver4 fusion.cpp -o fusion-check.exe
.\fusion-check.exe
python fusion.py build
~~~

无参数的 Windows 测试程序对四种实现作保护页、边界、对齐和输入模式校验。第二条脚本方式另需 clang++ 和 objdump，会做三套构建并导出内层指令。对比速度应在相同输入、同一次编译和同样的线程条件下进行。GCC 与 Clang 的展开顺序不同，相关反汇编随包提供。

跨平台的独立校验程序 crosscheck.cc 不使用 Windows API。它对照另写的普通循环，覆盖 64 种起始偏移、短数组和直到 2 MiB 的长度，总计 155,521 个用例。Windows 与 Linux 上都试过 GCC 和 Clang。若目标 CPU 没有相应指令集，程序会显示标量回退。

~~~sh
g++ -O3 -std=c++17 crosscheck.cc -o crosscheck
./crosscheck
~~~

## 更多实验

完整测量脚本与快速复测的区别在于前者默认把结果写到相对目录，部分脚本会拒绝复用已存在的记录。另建源文件工作副本能同时保留随包数据与新实验。采集常常需要数分钟，脚本中 CPU 编号按本机 16 个逻辑处理器设置。各个 .plan 或 .phases 文本已逐次记录当时的工作集、起点、距离、顺序与事件组。

- WSL2 的一般成对实验从 plan.py 进入，例子为 python3 plan.py fresh bit 2,4 2 measure。通用结果用 python3 matched.py fresh bit 分析。支持的其他实验见 plan.py 和 extra.py。
- Windows 的一般分段实验从 native.py 进入，例子为 python native.py fresh triad trace 4,8 0 phase.exe。再运行 python align.py fresh。完整事件配置由 events.py 输出。驱动模式的核心计数包含其他正在该处理器上运行的用户任务。
- 固定虚拟地址与完整 ELF 核验用 Linux 下的 python3 place.py。普通动态加载器负责共享对象的装入与卸载。必须核对实际记录的 pc，不能假设系统保证复用代码地址。
- 逐字节移动共同起点、独立复测、反向扫描和加载间距各由 slide.py、holdout.py、walk.py、spacing.py 驱动。命令参数 run 采集，summary 读表，先运行 Linux 版本，再运行 Windows 版本。holdout 依赖最初的 results/slide.csv。padrepeat.py 是 Windows 验证。edgecheck.py 以直接配对比较两个程序跨越缓存行边界的代价。
- 窄窗口实验先在 Linux 执行 sh one-build.sh。接着用 python3 onerun.py control single length 和 python3 dense.py 采集，python3 classify.py control single length dense 汇总。mode 3 是正文密集实验使用的四个事件组合。
- 在 Linux 和 Windows 分别用 gcc -O3 -std=gnu11 follow.c loops.S -o follow 构建公共后段程序，运行 python followup.py collect。两平台的目录名不同，分别用 python followup.py suffix-win 和 python followup.py suffix-guest 重做时标汇总。
- 早期单地址计时的源码为 tail.c、tailrun.py 和 endpoints.py。其阈值依赖时标开销，正文采用了直接核心事件和公共后段验证。
- Windows 四实现对照用 python fusion.py build run summary，原生硬件计数复核用 python fusion_pmc.py build run summary。在空白的测量工作目录中运行，并保留本包的原始目录作为参考。

## 来源和边界

[AMD uProf](https://www.amd.com/en/developer/uprof.html) 的许可证、安装程序和驱动不在包内。Windows 采集选项参见 [AMD uProf 6.0 用户手册第 4.5 节](https://docs.amd.com/r/en-US/57368-uProf-user-guide/4.5.-AMDuProfPcm-Command-Line-Options)。关于 Windows 驱动计数范围，参见 [第 13.9 节](https://docs.amd.com/r/en-US/57368-uProf-user-guide/13.9.-Migrating-from-AMDuProfSys)。本机未暴露 [IBS](https://docs.amd.com/r/en-US/57368-uProf-user-guide/1.2.2.-Instruction-Based-Sampling-IBS)。Linux 接口见 [perf_event_open](https://man7.org/linux/man-pages/man2/perf_event_open.2.html)。

事件优先按本机安装目录内的 bin/Data/Events/0x19_0x7.xml 解读，另以 Linux 项目的 [Zen 4 缓存事件](https://raw.githubusercontent.com/torvalds/linux/master/tools/perf/pmu-events/arch/x86/amdzen4/cache.json) 和 [内存事件](https://raw.githubusercontent.com/torvalds/linux/master/tools/perf/pmu-events/arch/x86/amdzen4/memory.json) 核对。不要把名称相似的跨平台事件直接等同。报告没有识别内部预取状态机，虚拟 CPU 测试也没有固定实际的宿主物理核心。
