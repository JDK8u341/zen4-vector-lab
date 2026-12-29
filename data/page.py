"""Render offline report from actual QPC readings."""
import json
from report import collect,stats,Path,crosscheck
rows=collect(Path("results"))
chain=[r for r in rows if r['test']=='chain']
assert len(chain)==50
summary=stats(chain)
data=[ [r[k]for k in ('test','k','n','cpu','block','first','y','z','ys','zs','load','minshare')]for r in rows]
s=Path("template.html").read_text(encoding='utf8')
s=s.replace('/*DATA*/',json.dumps(data,separators=(',',':')))
for name in ['yall','zall','yseconds','zseconds','gain','zwins']:
    s=s.replace('@'+name+'@',f'{summary[name]:.2f}')
million=next(x for x in crosscheck(rows) if x['test']=='long' and x['subset']=='full')
for key,v in {'zw':summary['zwins'],'yw':len(chain)-summary['zwins']-summary['ties']}.items():
    s=s.replace('@'+key+'@',str(v))
for key,v in {'yf':100*(summary['yfirst']-1),'zf':100*(summary['zfirst']-1),'wall':million['wallgain'],'thread':million['threadgain']}.items():
    s=s.replace('@'+key+'@',f'{v:+.2f}')
Path('Zen4-Life-Duel.html').write_bytes(s.encode('utf8'))
