"""Check whether the store substitution generalizes to byte, word, dword and qword."""
from exact import gen
from machine import *
from ref.events import sets
import filter
sets['micro']='ops ld st brmp'
def revise(src):
    return (src.replace('static size_t limit;','static size_t limit;\n#include "wide_data.h"')
      .replace('size_t bytes=(size_t)kib*1024','size_t bytes=(size_t)kib*5120')
      .replace('base+=PADDING;', 'base+=PADDING;\n    widefill(base,limit);')
      .replace('const B* p=base+line;','const B* p=base+line+fieldid(name[2])*limit;')
      .replace('p+(soft?512:delta);','base+4*limit+4096;')
      .replace('soft?(size_t)(p+delta):4095;', 'widevalue((unsigned)delta);')
      .replace('const int soft=!strncmp(name,"pf",2);','')
      .replace('    guard=sum;', '    if(sum!=passes*(n>>fieldid(name[2]))*delta/256)exit(13);\n    guard=sum;'))
def build():
    fs={'wd'+t+w+m:gen(w,m,kind=t) for w in 'yz'for m in 'mezo'for t in 'bwdq'}
    return kernels('wide',fs,patch=revise,flags=('-I.',))
def design(i,j,cpu,rng):
    for t in 'bwdq':
        for d in [0,1,16,64,128,240,255]:
            for xy in ['zmze','zezz','zezo','zeye','ymye']:
                if d not in (16,128) and xy not in ['zmze','ymye']:continue
                if W and(d not in (0,16,128,255)or xy not in ['zmze','ymye','zezo']):continue
                yield f'{t}_{xy}_{d:03}',256,0,'wd'+t+xy[:2],d,'wd'+t+xy[2:],d,'micro',4
def report(platform):
    rr=summary('wide',platform)
    for r in rr:
        t,xy,d=r['tag'].split('_')
        r.update(t=t,vs=xy,rank=int(d))
    save('result/wide-detail-'+platform+'.csv',rr)
    return rr
if __name__=='__main__':
    if 'run'in sys.argv:run(build(),'wide',design,4,seed=48177)
    if 'build'in sys.argv:build()
    else:report(PLAT)
