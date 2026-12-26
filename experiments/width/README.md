> 这是原始实验包的说明。仓库目录供浏览源码，原始输入和校验清单位于[完整实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-lab.zip)。请在新目录解压后运行下文命令。另见[复现导航](../../REPRODUCE.md)。

# Ryzen 7 8745H 向量宽度实验室

主报告见 [Zen4-investigation.md](../../reports/Zen4-investigation.md)。本包包含原始计时、分析脚本、C++ 头文件、汇编生成器和可直接编译的例子。没有预编译的可执行文件，无需联网。

## 先看一次

在 Windows x86-64 的 PowerShell 中进入解压后的 Zen4-lab 目录。最小复现只需要带 GNU 内联汇编的 GCC 或 Clang。

~~~powershell
g++ -O3 -std=c++17 src/repro.cpp -o repro.exe
.\repro.exe 4
~~~

末尾数字是逻辑 CPU 编号，可以省略。程序先找 128 个候选输出页中的一组慢样本和一组普通样本，再单独跑 24 轮。表里的 `Z/Y` 是 512 位复制相对 256 位复制的同轮倍率，`mix/Y` 改用两个 YMM 读和一个 ZMM 写。不同分配可能没有慢样本，此时程序会如实报告。这个简化版每次循环的展开量较小，绝对速度会与正式版本有差异。

## 核对原始结果

分析只需要 Python 3.10 或更新版本的标准库。实测环境是 Windows 上的 Python 3.14.2。以下命令均在本目录执行。

~~~powershell
python lab.py verify
python lab.py analyze
~~~

`verify` 用 SHA-256 清单检查缺失和意外改动。`analyze` 在新目录中从原始 CSV 重算所有汇总，输出核心检查结果，再与存档逐字节比较。Python 版本差异可能影响浮点格式或输出顺序。程序还会独立分析额外的 CPU 8 复验。检查单个新样本可以执行以下命令。

~~~powershell
python src/contrast.py samples/cpu8/holdout-51.csv
~~~

## 重新编译和测量

已验证 GCC 15.2.0（MinGW-w64）和 Clang 22.1.8 的 Windows GNU 环境。确保 `g++`、`clang++`、MinGW 的运行库及 `python` 在 PATH 内。本机完整编译时优先使用 MinGW 的 bin 目录。无需管理员权限。驱动只在自己的进程里绑核，所有新文件在 `runs` 的独立子目录中，原始结果不会被覆盖。

~~~powershell
python lab.py demo --cpu 4
python lab.py demo --cpu 4 --compiler clang
python lab.py build --cpu 4
python lab.py run 51 --cpu 8
python lab.py run matrix
python lab.py run direction
python lab.py run life
python lab.py run all
~~~

- `demo` 编译头文件示例和最小复现。`build` 编译全部程序，进行小规模的正确性测试。完整复测用 `run all`。若机器没有原始逻辑 CPU 编号，用例如 `--cpu 2` 指定可用的核心。
- `run` 接受 [inventory.csv](results/inventory.csv) 中的实验名称或种子。实验程序需要 x86-64 Windows、AVX2、AVX-512F/BW/VL/BITALG 和系统对 ZMM 状态的支持。生命游戏还需 VBMI2。校验程序会先检查对应功能。单个实验只用一个工作线程，最大常驻测试缓冲区约 129 MiB。
- `python lab.py analyze runs/新目录` 可分析一次完整的 `run all`。新机器没筛出慢样本时，依赖两种样本齐全的统计不能生成。查看该目录中的筛选记录即可诊断。脚本不把缺失样本填成零。
- 归档中保留测量期间的上一版反向循环 `src/baseline`。151–154 使用最终版。101–104 和 141–144 用旧版循环复跑。随着实验增加，汇编函数和校验项曾追加，完整重编译的二进制布局可能变化。不要预期重复计时完全相同。
- 只有 `repro.cpp` 包含 Linux 绑核分支，本次只验证了 Windows。不要给整份代码强加 `-march=native` 再依赖通用 CPU 回退。

## 代码入口

- [zen4_bytes.hpp](src/zen4_bytes.hpp) 对每个输入字节独立求置位数，允许不同长度、非对齐和原地计算。两段内存须互不相交或起点相同。默认 `zen4::mode::ymm`，CPU 不支持时回退标量。其他选项有 `zmm`、`split_load`、`reverse_zmm`、`directional_ymm`、`directional_zmm`、`stream`。
- [life_step.hpp](src/life_step.hpp) 与前一个头文件放在同一目录。`zenlife::supported()` 成功后才可调用。横向小端位序，行宽为 512 的正整数倍，高度至少 3 行，不设行间填充。双缓冲区不能重叠。见 [example.cpp](src/example.cpp)。
- [bench.cpp](src/bench.cpp) 负责计时和筛选。[generate.py](src/generate.py) 生成 Windows x64 GNU 汇编与函数表，[plans.py](src/plans.py) 生成测试计划。五组附加实验各自生成专用汇编，须与对应的测试计划配套。`lab.py` 会自动处理。配套程序还有 [layout.cpp](src/layout.cpp) 和 [life.cpp](src/life.cpp)。
- [assembly.txt](assembly.txt) 摘自本机实际反汇编，包含两套编译器的拆读路径、同一行与固定位置的字节读、复制矩阵、固定两地址循环和正反向 k=5 的调度。

## 数据检索

| 目录 | 内容 |
|---|---|
| `raw/` | 83 个主体测量 CSV，36 个独立筛选记录 `.screen` |
| `results/` | 26 份 CSV 或 JSON 汇总，`inventory.csv` 给出每个文件的编译器、核心、轮数和行数 |
| `samples/cpu8/` | 用打包代码在逻辑 CPU 8 对种子 51 的额外复验，未混入主体数据 |
| `samples/previous/` | 之前的 AVX2 基线与向量宽度对照，单独保留原始结果、源码和说明 |
| `samples/repro-*.log` | 最小复现的两次示例输出 |

普通记录的有效 GB/s 等于 `bytes × passes × qpc_hz / ticks / 10^9`。时间来自 QueryPerformanceCounter，`thread_cycles` 仅是操作系统的线程计账值，分析脚本没有把它当作硬件周期。`gap` 是两块分离数组的实际起点间距。`start` 是输入起点相对测试缓冲区的偏移。筛选实验里 `delta` 取间距对 4096 的有符号余数，未筛选实验保留额外的整页数。`natural` 中的 `pair_index` 是 8 KiB 区间第一页的序号。

固定地址实验 `tiny_*` 的每次重复按 64 B 记账，报告换算为 ns/次。单字节或半行探针、重复读取和多流实验按唯一行覆盖量计入有效吞吐，不能据此推算实际内存总线流量。`walk` 与 `padding` 只在计划的大尺寸上执行指定顺序，小尺寸自检走常规只读分支，生成器另做地址覆盖检查。`layout` 每行是 4 个计时，`life` 的有效更新数等于宽 × 高 × 迭代代数。

`matrix-results.csv` 与 `order-results.csv` 的 `run1…4` 记录各次的同轮中位倍率。`fixed-results.csv` 的 `run1…4` 是 ns/次，`ratio` 仍对照 `y_copy`。`holdout-absolute.csv` 同时列出绝对吞吐和相对吞吐的最慢偏移。`curve.json` 对 4 次各自的配对中位数再取中位数，各数组从 −1024 到 +1024 B，每项相距 64 B。`matched-results.csv` 比较最终版本中慢页对和对照页对在完全相同偏移下的表现。`matched-runs.csv` 保留分次统计。
