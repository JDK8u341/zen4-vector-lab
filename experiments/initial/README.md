# 逐字节计数与地址偏移

这两组实验回答两个问题。给每个字节的 1 计数时，换指令和换位宽各有什么用？把两个数组错开一个缓存行，为什么结果会改变？

先看 [位宽对照](outputs/results.md) 与 [偏移扫描](outputs/offset-results.md)。`outputs/samples.csv` 汇集 7,776 条计时。原始计时在 `work`，每个文件对应一次启动。完整原始输入已在这里，可直接复算。

在本目录执行下面三个脚本。只需要 Python 3.10 或更新版本，脚本会覆盖当前副本的派生文件，建议在一个新副本中运行。

```sh
python work/report.py
python work/offset_merge.py
python work/offset_report.py
```

第一条重建 `outputs/samples.csv` 和位宽报告。后两条重建偏移报告、明细和按条件统计的中位数。CSV 的列名见文件首行。倍率先按轮配对再取中位数。

重新测量需在 Windows x64 上使用支持所测 AVX-512 子集的处理器。详细命令在两份报告末尾，编译时进入 `outputs`。示例中 MinGW 安装路径和逻辑处理器编号要改成本机值。若要把新测量交给统计脚本，先把 CSV 放到独立副本的 `work`，第一轮的 `gcc-1.csv`、`clang-1.csv` 分别命名为 `gcc-full.csv`、`clang-full.csv`，偏移实验的 `all-gcc-1.csv`、`all-clang-2.csv` 对应 `off-gcc-1.csv`、`off-clang-2.csv`。脚本中的 CPU 4 与原始输入对应，若改了编号，需要同步调整该项校验。
