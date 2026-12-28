# Zen 4 单线程实验 · 筛选、指令并行与访存

对应[指南第 22–37 页](https://github.com/JDK8u341/zen4-vector-lab/blob/v1.1.0/GUIDE.md#进阶实测)。先看 [chapters.md](chapters.md)，再按每节末尾的文件名查 [result](result)。所有测量来自同一台 Ryzen 7 8745H。

## 先读两个结果

在本目录执行 `python quick.py`。只需 Python 3.10 或更新版本的标准库。第一组是稳定筛选，每 4096 个 uint32 随机排列，留一半。第二组固定每批 16 个留 8 个，比较相同算法不同输出偏移。程序还会打印每个比较的配对数。

| Windows 单线程，B 相对 A 的吞吐 | GCC | Clang |
| --- | ---: | ---: |
| 256 KiB，AVX2 预留尾段 → ZMM 寄存器压紧再精确写 | 1.306× | 1.563× |
| 64 MiB，相同对照 | 1.045× | 1.091× |
| 256 KiB，固定留 8 个，对齐输出 → 输出加 4 字节 | 0.853× | 0.877× |
| 同一试验，输出加 32 字节 | 0.974× | 0.975× |

分布和基准算法是对照条件的一部分。随机保留一半时，单批实际留下几个会变，不能套用固定留 8 个的曲线。

## 从原始数据重新计算

[完整实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.1.0/Zen4-Traits-Lab.zip)包含源码、汇编摘录、原始计时、uProf 数值导出、结果表和逐文件校验值。也可[浏览数据快照](https://github.com/JDK8u341/zen4-vector-lab/tree/data-traits-v1/data)。从仓库根目录运行以下命令下载，手动解压的读者直接在解压目录执行最后两行。

```sh
python tools/fetch.py traits
cd datasets/traits
python recompute.py --check-only
python recompute.py rebuilt
```

第一步校验 ZIP，解压后的清单由 recompute.py 再次核对。重算在新目录进行，不需要 AVX-512、编译器、驱动或联网。目录已存在时请换新名字。默认逐行比较 177 张表，数值允许的绝对误差和相对误差均为 1e-9。输入分布表 occupancy.csv 来自 [empty.c](empty.c) 的确定性生成器，直接作为输入。汇编摘录、环境记录等随包保留，重算不调用编译器。

## 选择实验

| 指南页 | 入口文件，省略 .py | 关注的变量 |
| --- | --- | --- |
| 22–23、26–27 | real、fair、bridge、cppselect、merge | 同一批数据和输出约束下，比较编译器、尾段、掩码构造和向量宽度 |
| 23–25 | pack、filter、exact、fixedmask、wide、narrow、expand、empties、opmodel | 元素宽度、保留率、顺序、写入边界、压紧和展开 |
| 28 | phasegrid | 每批留 1–16 项，输出偏移 0–60 字节，每 4 字节一点 |
| 29–30 | breaks、schedule、dest、maskmove、isolate | 寄存器复用、依赖链、目标寄存器和掩码搬运 |
| 31–33 | blend、forms、cpp、capacity | 指令交错、移位量的来源、工作集大小 |
| 34–36 | return8、cadence、fetch、record | 步长、预读距离、结果依赖和实际求和 |
| 37 | duration、checks、pmcread、windows | 计时开销、分组敏感性、窗口筛选 |

- [pair.py](pair.py) 调度 ABBA 或 BAAB，每块四段。原始文件在 raw/*.csv.gz。列 line 按字节计，具体作用看各实验的地址生成。delta 的含义由各自的 design 和 patch 决定。跨步测试中的 GB/s 会包括跳过的地址跨度，不能当成有效负载或总线流量。
- 表里的 A 为基准，B 为候选。Windows 的 speed 按耗时比较，WSL2 的 rate 按计数周期比较。大于 1 代表 B 较快。请直接看配对统计，分别求吞吐中位数再相除可能得到不同数字。
- 在 fair 中，buop 比较预留尾段的 AVX2 和精确 ZMM，vlop 比较 256 位和 512 位压紧，avbu 比较 AVX2 两种写法。rank 除以 256 是保留率。u、r、b、g 依次为均匀、打乱、分块打乱和排序，见 [filter_data.h](filter_data.h)。grid 表的 split 由地址算得，未测量硬件跨行事件。
- [inventory.csv](result/inventory.csv) 可按平台和运行批次汇总。[sensitivity.csv](result/sensitivity.csv) 用于查结果对分组的敏感性。uProf 的 58 次会话单列在 raw/pcm，按 .marks 与 .counts 配对。严格比较要求四段退休指令偏差都在 ±3% 以内，详见 [windows.py](windows.py) 和 [pmcread.py](pmcread.py)。

## 在自己的机器上重新测量

请复制本目录的顶层源码、头文件、Python 脚本和 ref 到单独的工作目录，保持 ref 的目录结构。使用全新的 raw、result 和 bin，避免与历史记录混合。以下命令从该工作目录运行。

需要 x86-64 Zen 4、操作系统的向量状态支持、Python 3.10+、GCC/G++、GNU 汇编器和 objdump。双编译器对照还需 clang++。部分程序直接发出 AVX-512 指令，运行前核对 CPU 功能与可用逻辑核编号，默认核心列表见 pair.py 和各入口。Windows 使用 MinGW-w64，按安装位置调整 real.py、cpp.py 和 cppselect.py 里的 Clang 头文件路径。Linux 或 WSL2 需能使用 perf_event_open 和所选原始事件，事件表在 [ref/events.py](ref/events.py)。

```sh
python validate.py blend forms pack record filter exact fixedmask wide narrow expand schedule breaks maskmove
python real.py run
python fair.py run
python phasegrid.py run
python quick.py
```

最后一行读取 Windows 表。上述命令只重测筛选和偏移，并检查若干底层内核。其余实验按上表选择入口，先看脚本末尾的参数与平台。例子包括 WSL2 上的 `python blend.py run`、`python cadence.py step run` 和两端的 `python record.py run`。全套复算需要两种平台的完整原始记录。

Windows 的硬件计数实验还要安装 AMD uProf 6.0 和可用驱动，检查 [pcm.py](pcm.py)、[phases.py](phases.py) 的路径和核心配置。采集入口有 pcm、pinstride、pinpack、pinwide、pinbreaks，按各脚本的 run 分支执行。不要与其他占用计数器的工具同时采集。这里只分发数值记录，不含厂商程序、驱动和本机会话目录。
