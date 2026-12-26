> 这是原始实验包的说明。仓库目录供浏览源码，原始输入和校验清单位于[完整实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-Guide-Lab.zip)。请在新目录解压后运行下文命令。另见[复现导航](../../REPRODUCE.md)。

# Zen 4 向量计算优化指南 · 实验包

这是一台 AMD Ryzen 7 8745H 的单线程记录。主报告见 Zen4-Guide.pdf 或离线版 Zen4-Guide.html。打开网页不需要联网。网页中的每个新实验标签都能在 plans 目录和 CSV 中查到。旧实验保留原包，包括最初的 112 轮。

## 三种用法

在解压后的 Zen4-Guide-Lab 目录打开终端。复算和校验需要 Python 3.10 以上的标准库，无须特定 CPU。分析会在 runs 下建立新的目录。原始 CSV 和发布的统计表保持不变。

~~~text
python lab.py verify
python lab.py analyze
python lab.py audit
~~~

第一条核对 SHA256SUMS 及旧压缩包内部校验。第二条从原始计时重建 inventory.csv 和 results 下全部表格，再逐字节比较。第三条读取保留的反汇编，核对重放、入口位置、地址选择和条件码来源的机器码差异。audit 内的指令检查针对实验记录所用的编译器版本。不同版本可能产生不同循环。

本地跑实验采用 Windows x64 ABI。实测为 Windows 11、MinGW-w64 GCC 15.2.0、Clang 22.1.8（Windows MSVC 目标）和 llvm-objdump。确保相应工具能从当前终端运行。demo 和大多数实验只用 g++。CPU 需要该实验使用的 Zen 4 指令集和操作系统向量状态支持。autoint、autofp 用两套编译器和 llvm-objdump，bytesg、bytesc 分别用对应编译器和 llvm-objdump。-march=znver4 的目标文件仅在兼容机器运行。不要全局打开激进浮点选项。无需管理员权限。

~~~text
python lab.py demo --cpu 4
python lab.py run confirm --seed 311
python lab.py run equal --cpu 4
python lab.py run steadyfp --all
python lab.py run bytesc
python lab.py run rotation
python lab.py list
~~~

- demo 包含 14 个代表性对照，默认逻辑 CPU 4。根据可用逻辑 CPU 选择编号。run 默认只复跑指定计划中第一个进程。用 --seed 指定一次启动，用 --all 按原配置依次重测同计划所有进程。--cpu 覆盖原来的绑定。不同编译器的结果分别存入新目录。
- 实验期间仅绑定当前线程。内存由程序私有分配和初始化。建议接通电源并记录功耗模式，等待机器稳定，再比较多个独立进程。不要把复现相同趋势理解为必须命中原数值。
- 发布的生成器汇集了研究中逐批加入的内核。后来追加的函数可能改变代码位置。早期测量和最终重建的二进制不保证逐字相同。对跨版本敏感的重放实验，原 Clang 负载次序保存在 src/clang-loop.txt。新生成的 read.S 和 functions.inc 在每次运行目录中。
- 手动使用 pairs.exe 时仅用随附计划。接口依次传入计划文本、输出 CSV、逻辑 CPU、种子、偶数区组数、最小 MiB、起点行数、每次计时前预跑次数。高级实验有自己的长度及参数约束。驱动以实验用的可读前后填充保证额外地址合法。不要把这些额外访问直接复制进普通应用。

## 直接使用示例

拷贝 src/zen4_kernels.hpp。GCC 或 Clang 配合 C++17 和常规的 x86-64 编译目标即可。不需要全局 AVX-512。单文件示例及 Windows 边界检查在 src/examples.cpp 与 src/boundary.cpp。

~~~text
python lab.py test
python lab.py test g++
g++ -std=c++17 -O3 src/examples.cpp -o example.exe
g++ -std=c++17 -O3 src/quick.cpp -o quick.exe
.\quick.exe
~~~

src/quick.cpp 将三个头文件放在一起，附带一个跨边界的生命游戏闪烁子。新头文件的函数名在 z4guide 命名空间下。整数和按 64 位无符号加法回绕。只需传入实际可读的 n 个元素，不需要额外填充。double 和 uint64_t 仍应按其 C++ 类型自然对齐。短数组和尾部可走标量路径。不要以同一进程的测试结果推断不同机器的最佳阈值。使用 Z4GUIDE_TEST_SCALAR 可在测试构建中强制走普通 C++ 分支。

| 接口 | n 的单位 | 约定 |
|---|---|---|
| sum_bytes(p,n[,width]) | 无符号字节 | 求和，默认 AVX2，按需尝试 ZMM |
| count_bits(p,n) | uint64_t 字 | 总置位数，用 AVX-512VL 与 VPOPCNTDQ |
| sum_squares(p,n[,width]) | double 元素 | 多链并行平方和，FMA 和求和顺序可能改变舍入 |
| sad512(p,n[,reuse]) | 总字节 | 从 0 到 n−513 对每个 i 累加 abs(p[i]−p[i+512])，n≤512 得 0 |

另外附了上一份工程里的 zen4_bytes.hpp（逐字节置位计数并写回）与 life_step.hpp（位打包生命游戏）。它们各自的约束见文件及 previous/Zen4-investigation.md。

## 从图回到数据

每个 plans/名称.txt 的列为 tag、KiB、A 内核、A 附加偏移、A 控制参数、B 内核、B 附加偏移、B 控制参数。所有偏移以字节计。输入起点行数乘 64 后加到对齐的起点。具体地址看 src/kern.py。# 开头为注释。

raw/名称-种子.csv 每四行为一组 ABBA 或 BAAB。各名称对应不同实验的独立运行，切勿按文件行号跨实验相除。每个计时包含 passes 次完整遍历，单个耗时为 ticks / hz 秒。elapsed_ticks 是到全局起点的累计值。thread_cycles 没有用于推算时钟频率或端口利用率。fault_delta 为整个区组的进程缺页数变化。

- 倍率用 sqrt(tA1 × tA2 / (tB1 × tB2))，大于 1 表示 B 的吞吐更高。results 的 B_over_A 是区组倍率的中位数。A_GBs、B_GBs 分别取中位数，各自先用 bytes × passes / 计时秒数 / 10⁹ 算有效速率。纯读不把重复读取算入分子，SAD 按比较的字节对数量计，寄存器循环按指令处理的向量字节计。没有测总线流量。
- p25/p75 为经验四分位数。wins 和 winning_sessions 分别按区组、按进程中位数计。ABBA、BAAB、first_pair、last_pair、excluding_faults 供交叉检查。s 加种子编号是每个进程的倍率中位数。nativefp、nativeint、fixfp 按编译器拆开统计。
- results/resample.csv 给出选定对照按整个进程重采样 10,000 次的 2.5% 与 97.5% 分位数。每次按有放回的方式抽取原数量的进程，保留各自全部区组后重算中位数。它只刻画已测进程间的波动。同机、共享系统和重复用核造成相关性，不表达跨芯片置信度。
- results/original.csv 从 previous/Zen4-lab.zip 中 leadbyte-181 到 184 的 read_0、64 MiB 直接重算。该批采用同轮不同方法配对。旧包另有自己的 lab.py 和清单，解压后可独立复核生命游戏、双缓冲区、非临时写入等记录。不要把旧包的 walk 和本包的 walk 混为同一实验。

## 计划索引

| 主题 | 计划名 | 关键参数与控制 |
|---|---|---|
| 重复加载 | check、border、confirm | 同行、后置、固定热区、同程序步长、YMM、同参基线 |
| 循环形式 | forms | 下标寻址或推进基址，1 个或 4 个向量目标寄存器。每次计时前预跑 1 遍 |
| 距离与容量 | distance、edge、edge4、unroll、size、cache | 字节或行偏移，改变遍历方向、展开和容量 |
| 负载形式 | width、stride、mask、slots | 不同字宽、独立步进、掩码与固定指令槽 |
| 提示与干预 | rescue、phase、bridge | 参数 m+32，p 表示额外提示或读，b 表示一字节，z 表示主读 |
| 地址可用时机 | pace、fences、pulse、periodic、link、equal、flags | 依赖链、边界、稀疏偏移、位置、使用实际等值的寄存器 |
| 段间跳转 | walk、segments | 在 2 的幂个段中以奇数步长遍历所有段，段内连续。segments 的 step 低四位为段大小相对 256 B 的二进制指数，高四位 t 表示步长 2t+1，t=15 表示 127 |
| 位宽和归约 | integer、fp、accint、accfp、registers | 独立累加器、固定展开和纯寄存器 |
| 两次输入 | sad、sadlag | 相距 d 的无符号绝对差和，正向或反向安排两次读，另测 512 B 复用 |
| 编译器实测 | nativeint、nativefp、fixfp、steadyfp | 原接口和限制外层展开的接口 |
| 加载次序 | replay、orderonly | 保留 32 条 FMA 或删去所有 FMA，改位移，另做同代码对照 |
| 自动向量化 | autoint、autofp、bytesc、bytesg | 只给命名的目标文件指定浮点或位宽参数。g 是 GCC，c 是 Clang。前两项由 GCC 驱动调用不同编译器生成的 Windows x64 C 接口目标文件 |
| 访存起点 | alignment、rotation | 原始流移动或同一组字节的循环移位。V 为 VEX YMM，Y 为 EVEX YMM（alignment），Z 为 ZMM。rotation 的 Y 为 256 位 VPSADBW |

evidence/hypotheses.md 记录探索途中写下的预测，另见正文里的成功与失败案例。evidence/auto-code.csv 是完整函数的寄存器名字出现次数和指令名，不能直接等同于动态执行次数。evidence/header-tests.txt、rounding.csv 和 audit.txt 来自单独的检查。循环的机器码摘录见两个 evidence/*.asm。
