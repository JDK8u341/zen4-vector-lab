# 实验导航

[同场对决](duel)包含完整源码和原始读数，可以直接复算。进阶实验包见 [v1.1.0](https://github.com/JDK8u341/zen4-vector-lab/releases/tag/v1.1.0)，早期实验包见 [v1.0.0](https://github.com/JDK8u341/zen4-vector-lab/releases/tag/v1.0.0)，其中包括逐次数据、实验计划和当时用于验证的文件。重算这些早期数据时请使用整包，避免把本目录的源码快照和其他轮次的数据混用。

| 主题 | 阅读代码 | 核对数字 | 下载代号 |
| --- | --- | --- | --- |
| YMM 与 ZMM 同场对决 | [实验索引](duel) · [交替计时](duel/duel.cpp) · [反汇编](duel/evidence) | [原始记录](duel/results) · [复算](duel/verify.py) | `duel` |
| 稳定筛选、依赖链、指令搭配与预读 | [实验索引](traits) · [筛选示例](traits/real.cpp) | [复算](traits/recompute.py) · [汇总表](traits/result) | `traits` |
| AVX2、256 位与 512 位的首轮比较 | [计时程序](initial/outputs/duel.cpp) · [按组配对](initial/work/combine.py) | [原始样本](initial/outputs/samples.csv) · [偏移程序](initial/outputs/offset.cpp) | `initial` |
| 加载宽度、遍历方向与缓存行 | [最小复现](width/src/repro.cpp) · [实验计划](width/src/plans.py) | [统计结果](width/results) · [汇编摘录](width/assembly.txt) | `width` |
| 通用向量计算指南 | [运算内核](guide/src) · [测量计划](guide/plans) | [运算链](guide/results/accfp-results.csv) · [多读一字节](guide/results/original.csv) · [同地址对照](guide/results/equal-results.csv) | `guide` |
| Windows AMD uProf 与 WSL2 交叉检查 | [快速复测](pmc/replay.py) · [数值校验](pmc/verify_release.py) | [实验汇总](pmc/results/effects.csv) · [事件表](pmc/results/counters.csv) · [字段说明](pmc/data-notes.md) | `pmc` 或 `pmc-full` |
| 应用案例一　位图与分块演化 | [短例](life/example_max.cpp) · [演化内核](life/zen4_life_max.hpp) | [局部规则验证](life/test_logic.py) · [整盘复算](life/evidence.py) | `life` |
| 应用案例二　完整搜索 | [八盘和环面对照](gol/duel.cpp) · [阶段计时](gol/extra.py) | [配对数据与独立补丁](gol) · [分组统计](gol/further.py) | `gol` |

在仓库根目录执行 `python tools/fetch.py guide` 可下载第一份完整指南的实验包。其他代号的具体命令和校验方式见[复现说明](../REPRODUCE.md)。

汇编摘录和编译器输出用于说明当时的机器码。编译器版本、构建参数、内存分配和程序布局改变后，绝对速度与异常偏移可能变化。源文件里的路径和逻辑处理器编号是采集机示例。
