from pathlib import Path
from generate import registry
K=1024; M=K*K
BASE=64*M+64*K
def put(name,rows):
    output=['# tag bytes src_offset gap work_bytes kernels...']
    for tag,n,start,gap,work,names in rows:
        names=names.split() if isinstance(names,str) else names
        assert all(x in dict(registry) or x.startswith(('app_','sum_')) for x in names)
        assert len(set(names))==len(names)
        output.append(' '.join(map(str,[tag,n,start,gap,work,*names])))
    Path(name+'.txt').write_text('\n'.join(output)+'\n',encoding='ascii')

core=[name for name,op in registry][:34]
put('basic',[('basic',n,0,BASE+d,(32 if n==8*K else 16)*M,core)
             for n in (8*K,256*K) for d in [-64,0,64,128,192,512,2048,4160]])

put('pages',[('slice',n,start,BASE+d,16*M,'y_copy z_copy z_copy_rev')
        for n,ps in [(4*K,range(64)),(8*K,range(0,64,2)),(256*K,[0])]
        for start in [p*4096 for p in ps] for d in [0,64,4160]])

put('matrix',[('select_switch',2048,1024,BASE+d,16*M,core)
             for d in [-64,0,64,128,192,512,1024]])
rings=[name for name,_ in registry if name.startswith(('ahead','batch'))]
put('order',[('select_order',2048,1024,BASE+d,16*M,['z_copy','y_copy','z_pop','z_copy_rev','join_mem',*rings])
    for d in [-64]+list(range(0,1025,64))])

unknown=[name for name,_ in registry if name.startswith(('up','down'))]
put('holdout',[('select_holdout',2048,1024,BASE+d,8*M,['y_copy','z_copy',*unknown]) for d in range(-1024,1025,64)])

tiny=[name for name,_ in registry if name.startswith('tiny_')]
put('tiny',[('select_two_lines',2048,1024,BASE+d,16*M,['z_copy','y_copy',*tiny]) for d in [-64,0,64,128]])

put('within',[('select_within',2048,p,BASE+q-p,8*M,'tiny_zz tiny_yy tiny_st1_0 tiny_scalar tiny_xmm tiny_ymm')
             for p in (0,1024,2048,3072) for q in range(0,4096,64)])

streams='y_copy z_copy y_pop z_pop y_pop_rev z_pop_rev y_read z_read y_fill z_fill yz_copy zy_copy yz_pop join_mem'
nt=' y_nt_copy z_nt_copy y_nt_pop z_nt_pop y_nt_fill z_nt_fill'
put('stream',[('stream',n,0,BASE+d,max(16*M,n),streams+(nt if n>=4*M else ''))
              for n in [8*K,32*K,256*K,M,4*M,16*M,64*M] for d in [0,64,2048,4160]])

api='app_y app_z app_mix app_rev app_nt sum_y sum_z sum_mix sum_rev sum_nt'
put('application',[('select_app',2048,1024,BASE+d,16*M,api) for d in [-64,0,64,128,192,512,1024]]+
      [('large_app',n,0,BASE+d,max(16*M,n),api) for n in [8*K,256*K,4*M,16*M,64*M] for d in [0,64,2048]])

# Every consecutive 8 KiB pair, no pilot, 64 slots per layout.
# The two 2 KiB tasks refer to the center of each individual page.
# For the fixed-address kernels only the first 64 bytes are touched.
put('natural',[('predict',2048,p*4096+1024,BASE+shift,8*M,'tiny_zz z_copy')
                for p in range(128) for shift in [0,4096]]
    +[('test',8*K,p*4096,BASE+d,8*M,'y_copy z_copy join_mem y_pop z_pop yz_pop z_pop_rev')
                    for p in range(0,128,2) for d in [0,64,128,192,4160]])

# Vary source start and relative delta independently. The two 2 KiB buffers
# always remain inside the two candidate pages. 1 B grid at aligned source.
put('align',[('select_align',2048,1024+a,BASE+d,8*M,'unal_y unal_z unal_mix')
             for a in [0,1,8,16,31,32,48,63]
             for d in (range(-64,193) if a==0 else [-64,-32,-1,0,1,8,16,31,32,33,48,63,64,65,80,96,112,127,128,129,192,256,512])])

import random as pyrandom
rng=pyrandom.Random(8745128)
shiftset=set()
while len(shiftset)<160:
    shiftset.add((rng.randint(0,63),rng.randint(-960,960)))
patterns=[('aligned',0,d) for d in range(-960,961,64)]
patterns+=[('edge',a,sgn*d)for sgn in [1,-1] for a in [0,1,17,32,55] for d in [1,15,31,32,33,57,63,64,65,95,96,97,127,128,191,192,256,512,830] if not(a==0 and d%64==0)]
patterns+=[('random',a,d)for a,d in sorted(shiftset)]
direct='app_y app_z app_mix app_diry app_dirz'
put('direction',[('select_'+test,2048,1024+a,BASE+d,8*M,direct)for test,a,d in patterns]
      +[('regular',n,0,BASE+d,max(16*M,n),direct)for n in [8192,256*K,4*M,64*M]for d in [-64,0,64,2048]])
