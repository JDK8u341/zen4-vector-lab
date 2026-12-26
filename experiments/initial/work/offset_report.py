from offset_merge import *
md=['''# 8745H 上的向量宽度与读写地址间距

**最慢的偏移随遍历方向翻转。相差 4 KiB 的两个偏移，表现可能完全不同。** 相同的现象在纯复制中也能重现。可以把调查范围收窄到读写循环及地址布局，尚不能把原因归到具体的硬件队列、预取器或地址预测机制。

## 三个能区分假说的实验

1. **只改变间距。** 两块数组始终分离，实际起始地址之差是 64 MiB + 64 KiB + δ。下文所有偏移均指额外的 δ。每次移动 64 B，始终保持 64 B 对齐。GCC 下正向处理 8 KiB，δ 为 +64 B 时，512 位相对 256 位只剩 8.4% 吞吐。δ 为 +4160 B 时回到 100.9%。两组的地址差模 4096 都是 64。仅用低 12 位来预测掉速会给出相同预测，实测不支持这种简单模型。
2. **只反转方向。** 保持数组不动，在同一组地址上从末尾向前遍历。GCC 下 +64 B 的配对比率回到 1.004×，此时 −64 B 降为 0.078×。正向的 +64 B 与反向的 −64 B 均让输出在遍历方向上多偏一个 64 B 块。Clang 的逐字节计数在 ±128 B 附近下降最明显。反汇编中，GCC 的主循环交替计算和写回，Clang 会先连续发出几条计数指令，随后写回。计时不足以证明是哪条调度差异导致了慢点的移动。
3. **去掉计算。** 保留向量读写和遍历方式，直接复制输入。两套编译器在 8 KiB 下正向 +64 B 的配对比率分别是 0.080× 和 0.091×。触发这个现象不需要 VPOPCNTB。

主扫描的 δ 范围是 −8192 至 +8192 B。另一次跨页扫描固定小偏移，额外增加 0 到 32 个整页，再抽查 48、64、128、256、512 和 1024 个整页。部分慢点随独立运行、页号和工作集改变。不能从这些数据断定精确的重复周期或物理地址映射。

## 8 KiB 主扫描

每个单元格为同轮 512 位吞吐量除以 256 位吞吐量，再对 24 轮取中位数。1.000 表示持平。表内偏移单位为字节。
''']
for op,title in [('pop','VPOPCNTB 逐字节计数'),('copy','纯复制对照')]:
    md.extend(['### '+title,'','| 额外偏移 | GCC 正向 | GCC 反向 | Clang 正向 | Clang 反向 |','|---:|---:|---:|---:|---:|'])
    for d in [-4160,-4096,-4032,-512,-256,-192,-128,-64,0,64,128,192,256,512,4032,4096,4160]:
        md.append('| '+str(d)+' | '+' | '.join(f'{value(c,op,8,b,d):.3f}×' for c in ['gcc','clang'] for b in 'fb')+' |')
    md.append('')
md.extend(['''## 绝对吞吐量与大数组

下表的吞吐量单位为十亿个输入字节/秒。逐字节计数每个输入字节代表一个已打包的邻域，每次还写出一个字节。各列分别取中位数，倍率使用同轮配对值。64 MiB 行汇总全部 10 个偏移，其他行为指定偏移。均为正向遍历。

| 编译器 | 单个数组 | 额外偏移 | 256 位 | 512 位 | 配对倍率 |
|---|---:|---:|---:|---:|---:|'''])
for c,name in [('gcc','GCC'),('clang','Clang')]:
    for n,d in [(8,0),(8,64),(8,128),(8,4160),(256,64),(256,4160),(65536,None)]:
        r,y,z=get(c,'pop',n,'f',d) if d!=None else stat([v for k in sweep if k[:4]==(c,'pop',n,'f') for v in sweep[k]])
        md.append(f"| {name} | {str(n)+' KiB' if d!=None else '64 MiB'} | {str(d)+' B' if d!=None else '全部'} | {y:.2f} | {z:.2f} | {r:.3f}× |")
md.append(r'''
64 MiB 的正向遍历在两套编译器下都偏向 256 位，汇总配对倍率分别为 0.876× 和 0.931×。差距比 8 KiB 特殊间距下的骤降小得多。现有数据无法把两种现象归为同一个原因。上轮 4 MiB 的结果离散度很大，也不宜据此断定跨缓存层级的稳定反转。不同机器的结果还受源码、环境和测量方法影响，不能用两台机器相差约 1% 的数字给硬件排名。

## 测试方法与文件

- Ryzen 7 8745H，Windows x64，系统页大小 4096 B。单线程固定在逻辑处理器 4。每个样本预热，组内两种位宽交替先后顺序，随机打乱测试项。使用 QueryPerformanceCounter 计时。没有锁定频率、干预后台程序或读取硬件性能计数器。
- 逐字节计数与纯复制均以 4 个向量为一组，数组无重叠。每个程序启动时对两种位宽、两个方向、两种运算逐项校验结果及输出边界，均通过。已检查两套编译器的反汇编。每份 8 KiB 样本累计处理 64 MiB，256 KiB 样本处理 32 MiB，64 MiB 样本遍历一次。每种宽度计时前均另行预热。
- 主扫描模式 all 含逐字节计数密集扫描、纯复制抽查和 64 MiB 的 10 个偏移。每种编译器 2 个进程，各 12 轮。补充模式 pages 每种编译器 1 个进程，各 12 轮。两种模式分开汇总。补充扫描是在首轮主扫描后加入的，两轮主扫描使用相同内核和参数，随机种子不同。
- 数据包包含 offset-raw.csv 和 offset-medians.csv，分别是 76,512 对原始计时与分组中位数。分组字段是 mode、compiler、operation、array_KiB、direction 和 delta_B。原始计时的 ymm_ticks ÷ zmm_ticks 等于同轮 512 位与 256 位吞吐量之比。绝对吞吐按输入字节计，未把输出写入再算一遍。

## 本机复现

在源码目录打开 PowerShell。编译器版本为 MinGW GCC 15.2.0 和 Clang 22.1.8。首行只在当前终端调整编译器查找顺序。

~~~powershell
$env:Path = "C:\D\mingw64\bin;$env:Path"
$options = @('-O3','-mtune=znver4','-mxsave','-fno-unroll-loops','-std=c++17','-Wall','-Wextra','-D_CRT_SECURE_NO_WARNINGS')
g++ @options .\offset.cpp -o .\offset-gcc.exe
clang++ @options .\offset.cpp -o .\offset-clang.exe
foreach ($spec in @('all-gcc-1','all-clang-2','pages-gcc-3','pages-clang-4','all-gcc-5','all-clang-6')) {
    $mode,$compiler,$seed = $spec.Split('-')
    & ".\offset-$compiler.exe" 4 12 $seed ".\$spec.csv" $mode
}
~~~
''')
(out/'offset-results.md').write_text('\n'.join(md),encoding='utf8')
with zipfile.ZipFile(out/'offset-data.zip','w',compression=zipfile.ZIP_DEFLATED) as bundle:
    for name in ['offset-raw.csv','offset-medians.csv']:
        bundle.write(work/name,name)
with zipfile.ZipFile(out/'offset-data.zip') as z:
    assert z.testzip() is None
    for name in z.namelist(): print(name,len(z.read(name).splitlines())-1)
