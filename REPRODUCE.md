# 从报告复算到重新测量

**想核对图上的数字**，只需 Python 和保存的 CSV。**想知道自己的 CPU 有多快**，需要编译并实际运行实验。两件事的环境要求不同。下方命令默认从仓库根目录开始，每一节换回根目录再执行。

## 不下载大型数据也能做的检查

用 Python 3.10 或更新版本运行以下命令。除非另有说明，复算只用标准库。

```sh
python examples/read_results.py
python tools/chart.py
```

第一条读取仓库中的 [7,776 行位宽测量](experiments/initial/outputs/samples.csv)，挑出四个容量、两种编译器的页对齐对照。每项应有 108 对。第二条生成 `assets/width.svg`。两者都不检测当前 CPU。想运行向量代码，见 [C++17 示例](examples/README.md)。

## 同场对决，第 38–41 页

[实验目录](experiments/duel)已经包含 13 份原始 CSV 和 256、512 位两个内核。可在仓库根目录执行下面的命令。程序会核对文件校验值和终盘摘要，用临时目录重建四张表，检查 1,198 组配对与 4,792 段计时。不需要重新跑分。

```sh
python experiments/duel/verify.py
```

想在自己的 Windows 机器上重新计时，请先看[硬件要求与构建方法](experiments/duel#自己运行)。交互图表随仓库保存在 [reports](reports/Zen4-Life-Duel.html)，下载后可以离线筛选逻辑核、展开策略和出场顺序。

## 下载和校验

只想下载文档、代码和小型结果表，可以直接用[主分支 ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/heads/main.zip)。使用 Git 时建议只取主分支，先不下载独立的数据标签。

```sh
git clone --depth 1 --single-branch --no-tags https://github.com/JDK8u341/zen4-vector-lab.git
cd zen4-vector-lab
```

同场对决见 [v1.2.0](https://github.com/JDK8u341/zen4-vector-lab/releases/tag/v1.2.0)。进阶实验见 [v1.1.0](https://github.com/JDK8u341/zen4-vector-lab/releases/tag/v1.1.0)。前 21 页和独立报告对应的原始数据见 [v1.0.0](https://github.com/JDK8u341/zen4-vector-lab/releases/tag/v1.0.0)。直接克隆仓库、下载 GitHub 自动生成的 Source code，均可获得文档、源码和部分结果表。大型输入另选一行下载即可。

| 代号 | 实验包 | 主要内容 |
| --- | --- | --- |
| `duel` | [Zen4-Life-Duel.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.2.0/Zen4-Life-Duel.zip) | 第 38–41 页的完整实验目录，含原始计时、反汇编、双版本源码与交互图表 |
| `traits` | [Zen4-Traits-Lab.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.1.0/Zen4-Traits-Lab.zip) | 第 22–37 页的计时、uProf 数值、汇编摘录、头文件与复算程序 |
| `guide` | [Zen4-Guide-Lab.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-Guide-Lab.zip) | 主指南原始计时、汇编、计划、复算程序与上一轮实验包 |
| `pmc` | [Zen4-PMC-Lab.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-PMC-Lab.zip) | uProf 数值导出、进度记录、配置、配对表、统计与报告生成 |
| `pmc-full` | 上一行加 [Zen4-PMC-Raw.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-PMC-Raw.zip) | 额外 132 份压缩的逐次读数，重做端点与探测统计需要这一组 |
| `initial` | [Zen4-Initial.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-Initial.zip) | 两组最初的运行记录、程序和生成报告的脚本。只看偏移结果可取 [offset-data.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/offset-data.zip) |
| `width` | [Zen4-lab.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-lab.zip) | 加载宽度、方向和额外字节。该包也位于主指南的 previous 目录 |
| `life` | [Zen4-Life-Lab.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-Life-Lab.zip) | 密集棋盘的短测、长测、尺寸扫描与局部规则验证 |
| `gol` | [Zen4-vs-gol-search.zip](https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/Zen4-vs-gol-search.zip) | 固定版本对照、分类、配对记录及独立实验补丁 |

使用 [fetch.py](tools/fetch.py) 时，程序按 [SHA256SUMS.txt](SHA256SUMS.txt) 核对每个文件再解压，不会运行包里的程序。默认创建 `datasets/代号`。如果目录已存在，可以加 `--out 新目录名` 保留上次结果。手工下载的 ZIP 放在同一目录后也可离线使用。

```sh
python tools/fetch.py guide --from-dir downloads --out my-guide
```

上例会从 `downloads` 读取现有文件，生成 `my-guide`。完全手工解压时，请进入包含该包 README 的那一层。`pmc-full` 需要合并两个 ZIP，使两个校验清单同级，保留里面的 `.csv.gz` 文件。

### 如果 Release 附件下载遇到 502

主分支的下载工具在网络请求失败时会尝试同仓库的独立数据标签。也可以直接运行 `python tools/fetch.py guide --snapshot`。快照和原 ZIP 的封装不同。工具会校验每个数据文件的相对路径和 SHA-256，再与[发布时保存的清单摘要](tools/datasets.json)比较。校验失败会停止。

下列标签可直接在线浏览。手工下载快照时取 `data/` 里的内容，标签根目录的 README 仅用于说明快照。

| 实验 | 在线浏览数据 | 下载快照 |
| --- | --- | --- |
| 同场对决 | [data-duel-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-duel-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-duel-v1.zip) |
| 进阶实验 | [data-traits-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-traits-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-traits-v1.zip) |
| 主指南 | [data-guide-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-guide-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-guide-v1.zip) |
| uProf 实验 | [data-pmc-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-pmc-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-pmc-v1.zip) |
| uProf 逐次数据 | [data-raw-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-raw-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-raw-v1.zip) |
| 初始位宽实验 | [data-initial-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-initial-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-initial-v1.zip) |
| 地址偏移表 | [data-offset-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-offset-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-offset-v1.zip) |
| 加载与写回 | [data-width-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-width-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-width-v1.zip) |
| 密集演化案例 | [data-life-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-life-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-life-v1.zip) |
| 搜索案例 | [data-gol-v1](https://github.com/JDK8u341/zen4-vector-lab/tree/data-gol-v1/data) | [ZIP](https://github.com/JDK8u341/zen4-vector-lab/archive/refs/tags/data-gol-v1.zip) |

## 进阶实测，第 22–37 页

在仓库根目录执行第一行即可从现有表格核对两个关键实验。接下来三行用完整实验包校验文件并重算 177 张结果表，输出目录必须是新目录。

```sh
python experiments/traits/quick.py
python tools/fetch.py traits
python datasets/traits/recompute.py --check-only
python datasets/traits/recompute.py rebuilt
```

[实验索引](experiments/traits)列出了各页对应的程序、输入分布、计数器筛选规则和重新测量的步骤。脚本按自身所在目录解析输出路径。

## 主指南，第 1–21 页

```sh
python tools/fetch.py guide
cd datasets/guide
python lab.py verify
python lab.py analyze
python lab.py audit
```

发布前重算了 1,051,504 条计时。脚本输出的 51 份清单与汇总文件和归档逐字节一致。audit 检查保留的指令序列。[原实验说明](experiments/guide/README.md)列出每个计划和重测命令。

## AMD uProf 研究报告

若只想重新得到报告，不需要安装 AMD uProf。

```sh
python tools/fetch.py pmc
cd datasets/pmc
python verify_release.py
python rebuild.py --report rebuilt
```

如果要从逐次数据重新分组，在仓库根目录改用下面的完整流程。两种流程任选一种。重算会更新副本内的派生表，先校验再运行。

```sh
python tools/fetch.py pmc-full
cd datasets/pmc-full
python verify_release.py
python rebuild.py --raw --report rebuilt
```

发布前已走过完整流程，核对 379 场 uProf 采集和 130,667 个时间区间，重建了 3,919 条汇总、15,616 行事件结果和 25 页报告。Windows 与 WSL2 是同一处理器上的两组测量。不要合并为两台独立机器的样本。

- [effects.csv](experiments/pmc/results/effects.csv) 中 `speed` 按墙钟时间计算吞吐比，`rate` 比较每行周期。两者大于 1 都表示 B 更快。
- 用 `source, test, tag, group` 对应[事件表](experiments/pmc/results/counters.csv)。汇总前核对函数名、偏移和输出是否等价。[字段说明](experiments/pmc/data-notes.md)解释抽样窗口与限制。
- 重新采集才需要对应平台的工具和权限。采集机使用 Windows 11、AMD uProf 6.0.1520，以及同机 WSL2 的 Linux 用户态计数。实测编号与安装目录是示例。按[实测说明](experiments/pmc/README.md)确认 CPU、指令集、工具链和可用计数器。

## 早期实验与应用案例

下表第一列代号用于 `python tools/fetch.py 代号`。进入对应的 `datasets/代号` 后，按顺序运行第二列中的命令。

| 代号 | 从已有数据复算 | 查看结果 |
| --- | --- | --- |
| `initial` | `python work/report.py` → `python work/offset_merge.py` → `python work/offset_report.py` | [原始记录与文件对应关系](experiments/initial/README.md) |
| `width` | `python lab.py verify` → `python lab.py analyze` | [加载和地址布局说明](experiments/width/README.md) |
| `life` | `python test_logic.py` → `python evidence.py rebuilt.html` | 512 个邻域、8,861 对计时与 5,664 组四版本计时。[构建说明](experiments/life/README.md) |
| `gol` | `python test_logic.py` → `python stats_duel.py` → `python further.py` → `python merge.py` | [编译与统计说明](experiments/gol/README.md)。上游 MinGW GCC 的完整规则测试有已知异常，适用范围见[案例限制](REPORT.md#08-验证与复测) |

## 换成自己的机器

先核对处理器与系统是否支持对应指令集。部分低层实验直接使用 Zen 4 指令。Windows 专用测量还会用到 Windows x64 调用约定和线程亲和性。主要编译器是 MinGW GCC 15.2 与 Clang 22.1.8。涉及 Clang 的部分构建还需要 Windows SDK、链接工具及 LLVM 工具。

先用小输入验证算法和尾部处理，再按工作负载选择数据规模。使用相同初值，轮换先后顺序，记录 CPU 编号、编译器选项和每轮结果。比较吞吐时，先在同一轮求比值，再报告中位数和四分位区间。不要把一次异常的慢样本当作所有程序的基准。

发布物包含数值导出与实验配置。第三方安装包、驱动、可执行程序、个人路径和原生会话目录未随仓库分发。若早期实验包内的离线页面引用本机程序，按包内源码构建即可。
