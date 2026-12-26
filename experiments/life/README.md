> 这是原始实验包的说明。仓库目录供浏览源码，原始输入和校验清单位于[完整实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-Life-Lab.zip)。请在新目录解压后运行下文命令。另见[复现导航](../../REPRODUCE.md)。

# Ryzen 7 8745H 单核生命游戏实测

推荐使用 [zen4_life_max.hpp](zen4_life_max.hpp)。这一份文件就能集成。附带的 [example_max.cpp](example_max.cpp) 从一个跨越两条周期边界的滑翔机开始，检查第四代的位置。工程使用 C++17，目标是 x86-64 的 GCC 和 Clang。

## 本机结果

Conway B3/S23，4096 × 512，两个方向环绕。每个格子占 1 bit，双缓冲各 256 KiB。Windows 原生单线程，一次只固定一个逻辑处理器。表中单位为 Gcell/s，1 Gcell/s 表示每秒更新十亿个格子。

| Clang 22.1.8 | 配对数 | 原版中位数 | Max 中位数 | 配对吞吐变化 | Max 合计吞吐 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 32 代，首批 | 1,152 | 110.78 | 188.06 | +68.1% | 188.92 |
| 32 代，复测 | 1,152 | 174.22 | 278.63 | +61.8% | 248.10 |
| 32 代，两批合并 | 2,304 | 152.97 | 239.76 | +64.8% | 214.50 |
| 131,072 代 | 12 | 156.97 | 282.52 | +80.5% | 251.64 |
| 1,048,576 代 | 6 | 181.96 | 330.66 | +80.9% | 329.80 |
| 10,000,000 代 | 1 | 184.80 | 322.93 | +74.75% | 322.93 |

百万代组中每次计算 2,199,023,255,552 次格子更新，六次 Max 都在 323.71 至 333.73 之间。千万代另用种子 20261226，原版 113.4832335 秒，Max 64.9415794 秒。两次计时都包含整个批次的边界处理、必要的格式变换和末尾存储栅栏。没有检测稳定状态或跳代。按位随机初始化、预热、最终比较、显示和文件读写都在计时区外。

原版采用此前报告中的 `zenlife::Rule<zenlife::Zmm,true>::step`，也使用 AVX-512。宽、高由调用点动态传入。Max 固定模板宽度，另有独立对照测量固定宽度的影响。不同实验批次的系统状态会变，比较优化前后请优先看同场配对。每组加速为旧版耗时除以新版耗时，对所有组取中位数后减 1。合计吞吐为有效更新总数除以总耗时。全部样本保留，读数不代表最低速度。

## 复算与构建

在实验包根目录打开终端。复算使用 Python 3.10 或更新版本，只依赖标准库。先校验原始文件，再进行其他操作。网页交互不访问网络。原始数值和计时代码均可单独阅读。

```powershell
python evidence.py rebuilt.html
python test_logic.py
python build.py clang --max --full --cpu 4
.\life_max-clang.exe 4 1 1048576 5162389 - 0
.\life_max-clang.exe 4 1 10000000 20261226 - 0
```

第一条核查包内 SHA-256 清单，从 8,861 组双版本计时、5,664 组四版本计时、拆分实验和硬件事件重建报告。解压目录中的 `Zen4-Life.html` 也能直接打开。工作区内的下载按钮指向同目录发布物。纯源码包省略 Windows 二进制和外层压缩包，编译后按上面的文件名运行。

使用 MinGW-w64 时把 `clang` 换成 `gcc`。Windows 的 Clang 需有可用的 Windows SDK 和 C++ 标准库。使用 `clang++` 驱动，未测试 MSVC 的 cl.exe。Windows 上构建选项为 `-O3 -std=c++17 -mtune=znver4 -fno-unroll-loops -D_CRT_SECURE_NO_WARNINGS -Wall -Wextra`。Linux 也能用构建脚本，省略架构调优选项。WSL2 Ubuntu 22.04 的 GCC 11.4.0 在本机通过验证。脚本不安装软件。

跑分参数依次为逻辑处理器编号、轮数、每轮代数、随机种子、全新的 CSV 文件名和可选偏移。省略所有参数默认 `4 24 32 34629 -`，短横线表示无文件。未指定偏移时每轮测试 0、64、512、2048 字节四种布局。对照两块缓冲区起点相距 16 MiB + 64 KiB + 偏移。每次启动只给自己的计时线程绑定逻辑处理器。如果本机没有编号 4，请换成可用的编号。即使只有一个工作线程，后台任务仍会引入停顿。

## 用在自己的程序里

```cpp
#include "zen4_life_max.hpp"
#include <array>
int main() {
    using namespace zen4_life_max;
    constexpr int W=4096, H=512;
    alignas(64) static std::array<byte,W/8*H> a{},b{};
    // A horizontal blinker. x=0 is the low bit of the first byte.
    a[0]=7;
    byte* end=evolve<W>(a.data(),b.data(),1024,H);
    if(!end)return 2;
    return end==a.data() && end[0]==7 ? 0 : 1;
}
```

* 行连续，无额外填充，左边格子放在低位。两块缓冲区各需 `W/8*H` 字节且不能重叠。推荐 64 字节对齐，允许不对齐。宽度是编译期正数且为 512 的倍数，高度至少 3。正确性检查的宽度覆盖 512 至 32768，包括非二次幂。宽度达到 8192 时按行访问，使用第二个缓冲区的一小部分作为中间行。高度至少 5 可一次扫描推进两代，高度至少 13 可一次扫描推进四代。代数不够时退回单代。
* `step<W>(src,dst,h)` 推进一代并保留输入，返回是否成功。`evolve<W>(a,b,g,h)` 返回结果指针。偶数代含零代指向 a，奇数代指向 b。只读取返回指针代表的结果，另一块可能保留转置格式的工作数据。无效指针、重叠、过低高度或缺少指令支持时返回空指针或 false。调用者负责容量。
* `direct<W>(a,b,g,h)` 强制普通布局。`tiled(a,b,g)` 仅用于 4096 × 512。自动选择只在该尺寸且支持相应 ISA 时启用，Clang 从 64 代起分块，GCC 从 32 代起分块。其他尺寸仍然用普通布局。阈值取自本机测试。若只需最后一代，尽量一次传入整个批次。
* `supported()` 检查操作系统状态和 AVX2、AVX-512F/BW/VL/VBMI2。`supports_tiles()` 额外检查 VBMI 和 GFNI。新头文件不依赖旧头文件。对照程序另外检查原版所需的 BITALG。源码按函数开启扩展指令，以便基础代码先检测能力。

## 如何检查每一种说法

| 文件 | 用途 |
| --- | --- |
| `base/` | 此前发布的原版列求和内核与原有测试程序 |
| `zen4_life.hpp`、`bench.cpp`、`acceptance/` | 中间版，按行复用水平和，七条逻辑指令合并三组计数 |
| `zen4_life_max.hpp`、`bench_max.cpp` | 推荐版，Clang 直接路径和两编译器的分块路径用六条逻辑。GCC 的普通路径保留七条写法 |
| `acceptance_max/`、`acceptance_r2/`、`endurance/` | 首次完整验收、第二轮短测、独立一千万代。原始 CSV 带 QPC 时钟、轮序、布局和摘要。txt 为当次程序输出 |
| `verify_max.cpp`、`verify.cpp` | 每格一字节的独立参考算法、边界穷举、随机图、哨兵与保护页、结果指针检查。Max 另有转置地址和跨块边界检查 |
| `sizes.cpp`、`sizes.py`、`sizes/` | 原项目的四个棋盘尺寸，另测最大棋盘四代。每项每种编译器 144 次配对。method -1 为原版，0 为 Max，使用逐字节比较和按 64 位字累积的独立校验值 |
| `race.cpp`、`compare.py`、`cross/` | 原版、中间版、六条逻辑普通布局、六条逻辑分块布局。每四轮平衡出场次序，包括两次转换。定义 ZEN4_LIFE_COMPARE_SIX 只为这项同场实验 |
| `components.cpp`、`components.py`、`parts/` | 从原版到中间版的独立拆分实验。每个编译器每种实现各有 288 次观测 |
| `synth.cpp`、`search6.py`、`search5.py`、`test_logic.py` | 搜索与校验。只有复跑限时搜索需要 Python 的 z3 包。五条逻辑的部分搜索超时，不能据此证明最优 |
| `profile*.cpp`、`pmc/`、`counters.py`、`run_pcm.py` | uProf 配置、数值导出、时间标记、每阶段结果和复算 |
| `art/`、`asms.py` | 真实验证输出、布尔搜索输出和内循环反汇编。循环摘要为起始地址、指令、VPTERNLOG、内存读、写、寄存器移动、栈访问。自动识别可能同时列出外循环 |

主验收文件的 `digest` 是第一份输出的 FNV-1a 摘要。每组其余结果均通过 memcmp 与它的整份位图比较，然后记录同一摘要。复算程序根据同一个种子与代数核对不同进程输出的一致性。独立参考测试以 8 邻居计数，不使用 SIMD 判定式。跨平台相同结果和运行中完整比较属于不同层次的核验。

## 重新采集

在新的子目录中复测，保留包内原始结果。需 Windows 和可用的逻辑编号 4、8、12。下列命令可能占用一个 CPU 核心数分钟。原始数据已附，日常使用只需前面的复算或短测。

```powershell
python build.py clang --max
python build.py gcc --max
python validate.py fresh --max short odd long million ten
python summarize.py fresh short odd long million ten
python sizes.py fresh-sizes run
python compare.py fresh-layout run
python components.py fresh-parts run
```

单独复测硬件计数时需要 AMD uProfPcm、可用的驱动和本地采集权限。本机使用 AMD uProf 6.0，默认程序位置可用环境变量 `UPROF_PCM` 指定。运行 `python run_pcm.py collect fresh-pmc` 可重新采集 Max 的两条路径。该命令同时拷贝包内中间版的原始标记供历史对照，详见脚本。计数以逻辑处理器为单位，其他用户态任务也会被计入。每批 32 代或 256 代，按标记对齐 16 毫秒采样窗口，距阶段首尾不足 22 毫秒的窗口不纳入。每组 ABBA 或 BAAB 取两个阶段的平均周期后相除，主结果用全部组。敏感性筛选仅用作参考。该算法不把加载派发直接解释为 DRAM 流量。

## 工作区发布物校验

* Windows Clang Max 程序 SHA-256 为 `17B04146833696A18783F9B775B0B280FD69A3BFC0FC13429D14D9B39F9A1B76`。
* Max 头文件 SHA-256 为 `828C4FC98A1A9CC1576F396485316DFC85F98041759DEF53876892ADB7E25FB7`。

补入宽棋盘路径后重新编译，4096 × 512 的 Clang 和 GCC 跑分程序各自的 PE 代码段与实测程序完全相同，记录在 art/codecheck-*.txt。自行编译的程序受工具链和时间戳影响，文件哈希可以不同。优先检查独立正确性测试、每组整板比较和同种子的最终摘要。
