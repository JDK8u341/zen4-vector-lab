> 这是原始实验包的说明。仓库目录供浏览源码，原始输入和校验清单位于[完整实验包](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-vs-gol-search.zip)。请在新目录解压后运行下文命令。另见[复现导航](../../REPRODUCE.md)。

# gol-search 对照实验

先看 Zen4-vs-gol-search.html 或同名 Markdown 报告。生命游戏对照统一使用单线程 B3/S23。离线复算只需要 Python 3.10 或更高版本。

报告第 05 至 07 节汇总了实现方法、同机微基准与 Stage B 的优化方向。第 06 节是独立的向量微基准，使用各自的运算和单位。实验包保留生命游戏对照数据，早期微基准的原始数据仍在对应实验包中。optimization-notes.md 是排版使用的章节模板，种子分组表由 report.py 从配对数据生成。

## 数据

```powershell
python test_logic.py
python stats_duel.py
python further.py
python merge.py
```

- cli.csv 为首轮三版本，factor.csv 为通用接口四版本。stock 是上游，rows 只换通用遍历，logic 换两处判定，stream 合并改动。用 test、cc、cpu、block 配对，pos 是执行顺序。zen4duel_*_census.json.gz 保存除时间外的完整分类结果，cli.csv 保存其摘要。
- paired_*.csv 的 pair 行用 cpu、block 配对，每个版本两次。code 0 是上游，1 仅换搜索引擎判定。thread_ticks 来自 QueryThreadCycleTime，未换算成真实 CPU 主频。profile 行中 b_ns 包含 four_ns 和 finish_ns。a_pairs 是调用两步更新的次数，active_pairs 是其中各步对的活跃通道数之和。tiles 为进入四代函数前活动块数的累计值。
- core_*.csv、repeat_*.csv 保留首轮和四轮独立重测。first 为 0 表示项目原版先跑，为 1 则对照版先跑。stage 的 challenger 是六指令判定版。torus 的 challenger 是 zen4_life_max.hpp。
- suite-result.txt 是上游测试输出。GCC 原版与所有变体在通用规则测试退出，Clang 都通过。B3/S23 有额外的独立标量和完整搜索结果交叉检查。未覆盖 CUDA 和多线程。

## 补丁

上游为 [JDK8u341/gol-search](https://github.com/JDK8u341/gol-search/tree/bd6344feb268264ce9bf8090512e958d4580bb93)，Apache 2.0。包内附原项目许可证 LICENSE.gol-search。补丁为本次实验对上游源码的修改。建议选择一种改动范围，在独立检出中先用 `git apply --check` 核对。

| 文件 | 范围 |
| --- | --- |
| soup-only.patch | 只改搜索内核，最小的完整搜索实验 |
| rows-only.patch | 只改通用八盘的遍历顺序 |
| six-only.patch | 修改搜索和规则库两处判定 |
| stream-extra.patch | 在 six-only.patch 之上叠加遍历改动 |
| combined.patch | 后两者合并后的独立补丁 |

六指令判定使用连续三行的三格计数。每行低位是奇偶性，高位表示至少有两个活格。中间行的计数包含中心格，因此只需覆盖实际可达的输入。test_logic.py 对 512 个邻域验证这一条件。不可直接将六个计数位看成任意独立的输入。

## 重新编译并运行

在独立副本中复测，运行会替换副本内的测量数据。测试机为 Windows x64 和 Ryzen 7 8745H。使用 Git、Python、CMake、MinGW GCC 15.2、Clang 22.1.8 以及 MSVC 链接工具和 Windows SDK。Clang 需带 clang_rt.builtins-x86_64.lib。MinGW 的 bin 目录放入 PATH。固定使用逻辑处理器 4、8、12。其他机器请先核对编号与 AVX-512、VBMI、GFNI 等支持。

```powershell
python make_duel.py gcc clang
python port.py clang gcc
python experiment.py
python build_duel.py
python extra.py
python four.py
python replicate.py
python check_suite.py
```

首条命令在缺少 upstream 时会从 GitHub 下载仓库并检出固定提交。已有 upstream 时校验版本和源码。port.py 从该版本生成独立的本地源码、头文件和补丁，保留原仓库。各 CLI 在每个编译器下用相同的对象文件顺序重新链接。extra.py 对副本改入口名，用同一个进程做配对并另外做计时抽样。check_suite.py 记录每个测试退出状态，含失败时的进度复测。

离线包附带的 report.py 仅用于排版本次实验记录，需 mistune 3。文字与结论基于原始数据。重新测量请以统计脚本输出为准。
