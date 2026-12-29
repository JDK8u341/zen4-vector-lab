# Zen 4 向量计算优化指南

**一条指令能处理两倍的数据，程序就能快两倍吗？** 试着给一串字节数一数其中的 1。只换一种计数指令，小数组就能快约 69%。继续把向量从 256 位加宽到 512 位，小数组几乎没变，大数组反而慢了约一成。

这里用 AMD Ryzen 7 8745H 的单线程实测，介绍 SIMD 如何让一条指令同时处理多个数，以及怎样判断程序在等待计算还是等待数据。读指南、看图和复算已有数据都不需要 Zen 4 处理器。

**[从零开始读 SIMD](GUIDE.md)**　·　[翻阅完整指南 PDF](reports/Zen4-Guide.pdf)　·　[复现实验](REPRODUCE.md)　·　[下载报告、源码和数据](https://github.com/JDK8u341/zen4-vector-lab/releases/tag/v1.2.0)

![逐字节计数时，向量变宽的收益随工作集变化。8 KiB 接近持平，4 MiB 有时更快，64 MiB 更慢。](assets/width.svg)

图中两版都使用 AVX-512 字节计数指令。每个点来自同一编译器、同一容量的 108 组配对。开头提到的 69% 来自另一个对照，比较的是 AVX2 查表和 256 位 AVX-512。[怎样读这张图](GUIDE.md#同一份数据做两次比较) · [查看计时记录](experiments/initial/outputs/samples.csv)

## 两种向量宽度同场跑，哪一种更快？

在同一个线程里轮流演化 4096 × 512 的生命游戏棋盘。每次算 4,096 代，默认 512 位版的配对中位优势是 **5.63%**。两边都用单行展开 9 次或双行展开 7 次，差距都缩到 **1% 以内**。长跑里，交换出场顺序后领先方向还会翻转。

[指南第 38–41 页](GUIDE.md#同场对决) · [下载交互图表](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.2.0/Zen4-Life-Duel.html) · [源码和 4,792 段原始计时](experiments/duel) · [下载实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.2.0/Zen4-Life-Duel.zip)

在仓库根目录运行 `python experiments/duel/verify.py` 即可核对数据和四张结果表。只用 Python 标准库。

## 同一份筛选代码，为什么有人测到十几倍，有人只测到三成？

在这台 8745H 上，Windows 单线程从 256 KiB 的无符号 32 位整数中随机保留一半。用寄存器压紧后再精确写回，相对直接压缩写入内存，GCC 测到 16.22×。换成预留尾段的 AVX2 作基准，优势缩到 **1.31×**。把输入增至 64 MiB，仅剩 **1.05×**。比较完整程序时，先让两边都用上合理的写回方法。

[进阶实测，第 22–37 页](GUIDE.md#进阶实测) · [C++ 头文件](include) · [原始记录与复算](experiments/traits) · [下载实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.1.0/Zen4-Traits-Lab.zip)

运行 `python experiments/traits/quick.py` 即可核对两款编译器的结果。交互版可切换输入分布、编译器、输出地址和指令组合。

## 选一条阅读路线

| 你想了解什么 | 从这里开始 |
| --- | --- |
| 我刚接触 SIMD，想知道这些数字代表什么 | [入门图解与三个小实验](GUIDE.md) |
| 我在写 C++，想试试求和、计数和读写优化 | [41 页完整指南](reports/Zen4-Guide.pdf) · [交互版下载](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.2.0/Zen4-Guide.html) · [示例代码](examples) |
| 为什么多读一个字节、只改一位机器码，速度就变了 | [25 页 AMD uProf 研究报告](reports/Zen4-PMC.pdf) · [交互版下载](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-PMC.html) · [如何读计数器](GUIDE.md#用硬件计数器查原因) |
| 为什么两个数组挪开 64 字节，性能会大变 | [地址偏移扫描](reports/offset-results.md) · [加载与写回调查](reports/Zen4-investigation.md) |
| 256 位和 512 位该怎么选 | [同场对决](GUIDE.md#同场对决) · [YMM](include/zen4_life256.hpp) · [ZMM](include/zen4_life_max.hpp) · [按组读数](experiments/duel/results/blocks.csv) |
| 怎么把这些方法用到完整程序 | [生命游戏案例](REPORT.md) · [密集棋盘交互版](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-Life.html) |
| 我想查实验设计、换自己的数据或重算图表 | [源码与结果索引](experiments) · [复现步骤和数据下载](REPRODUCE.md) |

PDF 可在 GitHub 上预览。HTML 请下载后用浏览器打开，交互图表可以离线使用。如果附件下载失败，可改用[主分支 ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/heads/main.zip)，解压后打开 `reports` 目录。[原始数据也可按实验浏览和下载](REPRODUCE.md#如果-release-附件下载遇到-502)。

## 一分钟复算上图

下载或克隆仓库后，在根目录运行下方命令。只需 Python 3.10 或更新版本。

```sh
python examples/read_results.py
```

它会读取测量时保存的 CSV，输出两次比较的倍率。想让自己的处理器真正执行向量运算，可以继续试 [C++17 小程序](examples/README.md)。

## 怎么看这些数字

测试机是 Ryzen 7 8745H，主要使用 Windows x64 的 GCC 15.2 与 Clang 22.1.8。硬件计数实验还在同机 WSL2 下做过交叉检查。文中记录的是特定程序与输入上的结果。换了处理器、编译器或数据布局，请先校验结果，再比较耗时。

## 许可

本项目的文档、示例、实验代码和测量数据采用 [Apache License 2.0](LICENSE)。案例中引用的上游代码与补丁保留[原项目许可](experiments/gol/LICENSE.gol-search)。AMD uProf 等外部工具请从各自的发布方获取。
