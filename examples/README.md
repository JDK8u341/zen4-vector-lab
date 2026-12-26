# 先看数字，再跑代码

以下命令在仓库根目录执行。两种练习可以独立完成。

## 练习一　用 Python 读已有数据

```sh
python examples/read_results.py
```

[脚本](read_results.py)只用标准库。打开[计时表](../experiments/initial/outputs/samples.csv)，选择页对齐、没有额外偏移的四种数组容量。编译器、进程编号、容量和轮次相同时，两个实现才组成一对。每对先把吞吐量相除，再取所有倍率的中位数。

例如 GCC 的 8 KiB 行，第一列倍率约为 1.684，意味着换专用指令后每秒处理的数据多了约 68%。第二列约为 1.002，表示保持这条指令再加宽，变化很小。运行 `python tools/chart.py` 可以重建首页的图。

## 练习二　用 C++ 做三件事

[完整例子](first_simd.cpp)准备了 4,099 个字节，重复排列 0、1、3、255，末尾多出三个数。它用两种宽度求和，再对每个字节数 1，最后检查两路不同间隔的求和。第三步特意换成不按四字节重复的数据，避免错误的起点碰巧给出正确答案。

需要 x86-64 上的 GCC 或 Clang 与 C++17。Windows PowerShell 可运行以下命令。

```powershell
g++ -O2 -std=c++17 examples/first_simd.cpp -o first_simd.exe
.\first_simd.exe
```

Linux 上使用以下命令。两处都可将 `g++` 换成 `clang++`。

```sh
g++ -O2 -std=c++17 examples/first_simd.cpp -o first_simd
./first_simd
```

前两行应当是

```text
sum of byte values = 265220
ones per byte = 0 1 2 8 ...
```

随后程序会报告 AVX-512 逐字节计数路径是否可用。最后出现 `PASS` 表示向量版和逐个计算的答案一致。程序会检查所需指令集，保留较窄或标量路径。请使用普通编译目标，避免全局开启目标处理器不支持的指令集。

这是正确性练习。想测速度，需要重复运行、分开预热与计时，并把每组结果配对。详见[复现步骤](../REPRODUCE.md)。

## 按用途找代码

| 用途 | 代码 | 注意事项 |
| --- | --- | --- |
| 字节和、平方和、整块位计数、相隔 512 B 的绝对差 | [zen4_kernels.hpp](../include/zen4_kernels.hpp) | 整数和按 64 位无符号数回绕。浮点结果会受运算顺序影响 |
| 每个字节输出一个计数 | [zen4_bytes.hpp](../include/zen4_bytes.hpp) | 输入输出可相同或完全分离，不能部分重叠 |
| 一路连续求和、一路每隔 64 B 取一个字节 | [zen4_sum_sample.hpp](../include/zen4_sum_sample.hpp) | `direct`、`shifted`、`fused256`、`fused512` 应给出相同的两个和 |
| 应用案例中的密集棋盘 | [zen4_life_max.hpp](../include/zen4_life_max.hpp) | 调用前检查 `supported()`，宽度、边界与缓冲区要求见文件开头 |
