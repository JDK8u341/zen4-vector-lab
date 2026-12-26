"""Generate the SVG used in the guide, directly from the paired results."""
from pathlib import Path
import sys
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "examples"))
from read_results import paired, SIZES

data = paired()
lines = ['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 392" role="img" aria-labelledby="title desc">
<title id="title">逐字节计数时，向量从 256 位加宽到 512 位对吞吐的影响</title>
<desc id="desc">8 KiB 和 256 KiB 接近持平。4 MiB 提升约 4% 到 9%。64 MiB 下降约 10% 到 16%。</desc>
<rect width="920" height="392" rx="14" fill="#f4f8f7"/>
<g font-family="Segoe UI, Microsoft YaHei, Noto Sans CJK SC, sans-serif" fill="#173d40">
<text x="27" y="38" font-weight="700" font-size="23">同一段字节计数，向量加宽后快了多少？</text>
<text x="27" y="66" font-size="15">Ryzen 7 8745H 单线程 · 以 256 位 AVX-512 为基准 · 每项 108 组配对</text>
<circle cx="683" cy="34" r="7" fill="#006957"/><text x="697" y="40" font-size="16">GCC 15.2</text>
<circle cx="793" cy="34" r="7" fill="#345eaa"/><text x="807" y="40" font-size="16">Clang 22.1</text>''']
for p in range(-20,11,5):
    x=602+p*21
    color='#708b87' if p==0 else '#d4e1df'
    lines.append(f'<path d="M{x} 104V351" stroke="{color}"/><text x="{x}" y="96" text-anchor="middle" font-size="15">{p:+d}%</text>'.replace('>+0%','>0%'))
for i,size in enumerate(SIZES):
    y=136+i*61
    label=size.replace("KiB"," KiB").replace("MiB"," MiB")
    lines.append(f'<text x="27" y="{y+5}" font-size="18" font-weight="600">{label}</text>')
    for j,cc in enumerate(sorted({c for c,s in data},reverse=True)):
        delta=(data[cc,size][1]-1)*100
        x=602+delta*21
        cy=y-11+22*j
        color=['#006957','#345eaa'][j]
        offset,anchor=(10,'start') if delta>=0 else (-10,'end')
        lines.append(f'<path d="M602 {cy}H{x:.2f}" stroke="{color}" stroke-width="11"/><text x="{x+offset:.2f}" y="{cy+5}" fill="{color}" font-size="15" font-weight="600" text-anchor="{anchor}">{delta:+.2f}%</text>')
lines.append('<text x="27" y="376" font-size="15">左侧更慢，右侧更快。容量为单个输入数组的大小，另有同样大小的输出数组。</text></g></svg>\n')
target=ROOT/'assets/width.svg'
target.parent.mkdir(exist_ok=True)
target.write_bytes(('\n'.join(lines)).encode())
