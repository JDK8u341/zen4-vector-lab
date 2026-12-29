# Zen 4 生命游戏 · 256 与 512 位同场对照

Ryzen 7 8745H，Windows x64，Clang 22.1.8。一次固定一个逻辑核，只跑一条计时线程。两种宽度在同一个进程中交替计算同一块 4096 × 512 双向环绕棋盘，规则为 Conway B3/S23。每个格子占一位，每一代都更新全部格子。

## 先复算，再决定是否重测

[指南第 38–41 页](https://github.com/JDK8u341/zen4-vector-lab/blob/v1.2.0/GUIDE.md#同场对决) · [下载离线交互图表](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.2.0/Zen4-Life-Duel.html) · [完整源码和数据包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.2.0/Zen4-Life-Duel.zip)

在本目录运行 `python verify.py`，或从仓库根目录运行 `python experiments/duel/verify.py`。只用 Python 3.10+ 标准库，不要求 Windows 或 AVX-512。程序核对 13 份原始文件的 SHA-256、出场顺序及终盘摘要，在临时目录重算四张表，逐项与存档比较。绝对和相对容差均为 1e-10。不会覆盖存档或启动跑分。

| 读数 | ZMM 相对 YMM 的配对中位变化 | ZMM 胜场 |
| --- | ---: | ---: |
| 4,096 代，默认入口 | +5.63% | 53 / 80 |
| 4,096 代，都用单行展开 9 次 | −0.98% | 22 / 48 |
| 4,096 代，都用双行展开 7 次 | −0.35% | 22 / 48 |
| 千万代分段交替 | −1.06% | 23 / 50 |
| 百万代连续调用 | +18.64% | 3 / 4 |

千万代按总用时算，YMM 为 213.42 Gcell/s，ZMM 为 205.95 Gcell/s。交换谁先跑后，配对中位变化方向翻转。百万代若看线程执行时间，ZMM 优势缩到 4.87%。这些结果受批次长度、遍历方式与系统调度影响。

## 先读哪份数据

- 离线图表见 [Zen4-Life-Duel.html](Zen4-Life-Duel.html)。成对统计见 [summary.csv](results/summary.csv)，每组读数见 [blocks.csv](results/blocks.csv)。
- short 的 1、8、32、63、64、257、4,096、65,536 代分别比较两个头文件的默认入口。每个核的每个长度有 20 个四段组，65,536 代为 2 组。
- chain 把一千万代分成 100 次各十万代。每段由两版各算一次，结果逐字节相等才推进到下一段。每个四段组比较两个连续时段。两边各计一千万代，段间拷贝与校验在计时外，每段的进出转换都在计时内。首段用种子 20261226，末段摘要核对历史千万代结果。不要把它当作一次不间断调用。
- long 一次调用完整跑 1,048,576 代。逻辑核 4、8 使用种子 5162389，6、12 使用 5162390。四个核逐个跑，每核一组，各核同组输入一致。
- control 交叉核对算法选择。模式 1 固定两边都一次处理一行、内层展开 9 次。模式 2 都一次两行、展开 7 次。模式 3 统一走分块路径，分别保留各自原有的展开方式。共同测试 32、64、4,096、16,384 代。不同宽度的通道数、网格高度、边界重排和生成指令仍有差异。
- bycpu.csv 给出不同核的分组结果。sensitivity.csv 对较长时段列出 Windows 线程时间以及四段各自占用计时区间至少 90% 或 95% 的子集。没有合格记录的子集不显示。所有主结果保留全部记录。

## 计时和复算

以 YMM 先跑为例，一组依次执行 256、512、512、256，下一组反转。short 与 control 在每轮里随机排列条件，并轮换首发。两边共享相同的输入和输出地址，缓冲区间隔 16 MiB + 64 KiB。在每段开始前重置初盘并预热对应实现。随机填充、恢复输入、结果比对、终盘摘要和文件输出不计时。QueryPerformanceCounter 计时覆盖调用、全部演化、格式转换与末尾存储栅栏。

每组把同一版本两段的耗时相加，再用两段的格子更新总数除以合计时间。速度单位为十亿格每秒。ratio 为两段 YMM 总用时除以两段 ZMM 总用时，超过 1 代表 ZMM 更快。gain 表示这些比值的中位数相对 1 的百分比变化。ymed、zmed 是两列各自的中位数，直接相除不一定等于配对结果。allgain 使用全部读数总时间，geogain 改用每组两段时长的几何平均。

线程时间只用于交叉检查。GetThreadTimes 的粒度较粗，短样本不适合据此换算吞吐。busy_pct 是全机占用，包含本次运行，不能代替频率、温度或同核争用的直接测量。各组共享同一台机器，胜场和波动只描述这次测试。

## 自己运行

在实验目录中执行。前三行用 Python 3.10+ 标准库核对原始记录并重建派生表和交互版。只想验证时用上面的 verify.py 即可。

```powershell
python report.py results
python check_inputs.py results
python page.py
python build.py
python run.py fresh
python report.py fresh
python check_inputs.py fresh
```

重测需要支持相应 ISA 的 x86-64 Windows、Clang、Windows SDK、C++ 标准库、GNU objdump 与 llvm-objdump。build.py 独立编译三个对象，不使用链接时优化。两个内核以各自原先的选项编译，反汇编查验 YMM 对象无 ZMM 操作数，ZMM 对象含 512 位三输入布尔指令。原始反汇编和宽度核对结果保存在 [evidence](evidence) 中。重建的记录位于 bin。脚本还把前四代与逐格标量规则比较。

run.py 只新建文件，不覆盖原始计时。完整计划需要逻辑核 4、6、8、12 可用。要只测一个条件组，可用 `bin\duel.exe 4 short 5162389 0 0`。各参数依次为逻辑核、测试组、种子、首发顺序和第二缓冲区额外字节偏移。顺序 0 为 YMM 先，1 为 ZMM 先。统计程序默认核对原计划。使用 [run.py](run.py) 重测时选一个新目录。实验包仅分发源码、说明、数据与反汇编，跑分程序需要在本机编译。

两个内核分别见 [zen4_life256.hpp](zen4_life256.hpp) 与 [zen4_life_max.hpp](zen4_life_max.hpp)，许可见 [LICENSE](LICENSE)。
