"""Paired contrasts. Each pair has its own matched reference."""
from pathlib import Path
def cond(x):
    if isinstance(x,str):return (x,0,256)
    if len(x)==2:return (*x,256)
    return x
def plan(name,rows):
    lines=['# tag KiB A_kernel A_probe_delta A_step B_kernel B_probe_delta B_step']
    for tag,kb,a,b in rows:
        lines.append(' '.join(map(str,[tag,kb,*cond(a),*cond(b)])))
    Path(name+'.txt').write_text('\n'.join(lines)+'\n',encoding='ascii')
M=1024
plan('check',[(tag,64*M,a,b)for tag,a,b in [
    ('self','z','z'),('first','z','zbyte'),('last','z','zlate'),('same','z','byte'),
    ('use_y','y','zbyte'),('hot','z','zhot'),('nop','z','extra_nop'),('lea','z','extra_lea'),
    ('lead_over_hot','zhot','zbyte'),('lead_over_late','zlate','zbyte'),
    ('same_binary',('step',0,0),('step',0,256)),
    ('step_cost','z','step'),('lead_base','zbyte','byte'),('Y_over_Z','z','y')]])
ds=[-16384,-8192,-4096,-2048,-1024,-512,-256,-192,-128,-64,-1,0,1,31,32,63,64,128,192,256,512,1024,2048,4096,8192,16384]
plan('distance',[(f'd{d}',64*M,'z',('byte',d))for d in ds]+
     [(f'v{d}',64*M,('byte',0),('byte',d))for d in [-8192,-1024,-256,-64,-1,0,63,64,256,1024,8192]])

plan('edge',[(f'{tag}{d}',64*M,ref,(fn,d*64)) for tag,ref,fn in
             [('forward','z','byte'),('reverse','revz','revbyte'),('late','z','late')] for d in range(-14,15)])
plan('unroll',[(f'u{u}_{d:+}',64*M,f'zbase{u}',(f'zearly{u}',d*64))
              for u in (1,4,16) for d in range(-13,12)]+
     [(f'u{u}_{name}',64*M,f'{w}base{u}',f'{fn}{u}') for u in (1,2,4,8,16,32)
        for name,w,fn in [('hot','z','zhot'),('late','z','zlate'),('Y','z','ybase'),('Ybyte','y','yearly'),('Yhot','y','yhot')]])

# Specific tests selected after 'edge' and 'unroll'. A/B are identical code for
# all tests with a varying distance, including +511 B vs +512 B.
edge_contrasts=[
('same','byte',0,0),('inside','byte',448,511),('prev','byte',447,448),
('exact','byte',511,512),('after','byte',512,575),('next','byte',575,576),
('plus10','byte',639,640),('minus8','byte',-448,-449),
('minus9','byte',-512,-513),('minus10','byte',-576,-577),
('rev8','revbyte',-448,-449),('rev7','revbyte',-384,-385),
('rev9','revbyte',-512,-513),('rev10','revbyte',639,640),
('late8','late',511,512),('late9','late',575,576),
('late_minus8','late',-448,-449),('late_minus9','late',-512,-513)]
plan('border',[(tag,64*M,(fn,a),(fn,b)) for tag,fn,a,b in edge_contrasts]+
     [(tag,64*M,a,b)for tag,a,b in [('base','z','byte'),('hot','z','zhot'),
      ('hot_ctrl',('step',0,0),('step',0,256)),('end7','z',('byte',511)),('start8','z',('byte',512)),
      ('base_dummy','z','extra_nop'),('self','z','z')]])
plan('size',[(f'k{k}_{tag}',k,a,b)
       for k in (8,32,64,256,512,1024,2048,4096,8192,12288,16384,20480,24576,32768,49152,65536,98304)
       for tag,a,b in [('byte','z','byte'),('hot','z','zhot'),('second','z','y'),('cliff',('byte',511),('byte',512)),('ybyte','y','yearly4')]])

comparisons=['byte','extra_word','extra_dword','extra_qword','extra_xmm','extra_ymm','extra_zmm',
             'extra_t0','extra_t1','extra_nta','extra_lea','extra_nop','extra_reg','yearly4']
plan('width',[(f'{fn}_{d}',64*M,'y' if fn=='yearly4' else 'z',(fn,d*64))for fn in comparisons for d in [0,7,8]]+
             [(f'{fn}_edge',64*M,(fn,448),(fn,512))for fn in comparisons]+
             [(f'{fn}_back',64*M,(fn,-7*64),(fn,-10*64)) for fn in comparisons if fn!='extra_reg'])
plan('stride',[(f'{fn}_{step}',64*M,'y'if fn=='ystep' else 'z',(fn,0,step))
        for fn in ['step','stepafter','ystep','steplea']for step in [0,1,4,16,32,64,128,192,224,240,248,252,255,256]]+
    [(f'h{step}',64*M,('step',0,0),('step',0,step))for step in [0,1,4,16,32,64,128,255,256]])

plan('cache',[(f'k{kb}_{tag}',kb,a,b)
             for kb in [512,768,896,960,992,1008,1024,1040,1056,1088,1152,1280,1536,1792,2048,3072,4096,6144,8192,12288,65536]
             for tag,a,b in [('zFirst','z',('byte',511)),('zSecond','z',('byte',512)),('zEdge',('byte',511),('byte',512)),
                            ('yEdge',('yearly4',511),('yearly4',512)),('shift',('byte',447),('byte',448))]])
plan('edge4',[(f'{prefix}{d}',4*M,a,(b,d*64))
       for prefix,a,b in [('front','z','byte'),('after','z','late'),('rev','revz','revbyte'),('y','y','yearly4'),('t0','z','extra_t0'),('t1','z','extra_t1')]
       for d in range(-14,15)])

plan('mask',[(f'k{kb}_{v}_{k}_{off}',kb,'z',(f'mask{v}',off,k))
      for kb in (4*M,64*M) for v in ['z','x'] for k in [0,1,255]for off in [0,448,512,1024]]+
     [(f'k{kb}_{v}_{k}_edge',kb,(f'mask{v}',448,k),(f'mask{v}',512,k))
      for kb in (4*M,64*M) for v in ['z','x'] for k in [0,1,255]]+
     [(f'k{kb}_{v}_{off}_active',kb,(f'mask{v}',off,0),(f'mask{v}',off,1))
      for kb in (4*M,64*M) for v in ['z','x']for off in [0,448,512,1024]])
plan('slots',[(f'k{kb}_{pat}_{n}_{off}',kb,f'slot_{pat}0',(f'slot_{pat}{n}',off))
       for kb in [8,256,4*M,64*M] for pat in ['even','group','hot']for n in [1,2,4,8,12,16]
       for off in ([0]if pat=='hot' else [0,512])]+
     [(f'k{kb}_ctrl_{n}',kb,'zbase16',f'slot_even{n}')for kb in [8,256,4*M,64*M]for n in [0,16]])
plan('rescue',[(f'k{kb}_{hint}_{lead}_{mode}',kb,a,(f'pf_{hint}_{lead}_{int(mode!="plain")}',off))
       for kb in [4*M,64*M] for hint in ('t0','t1','t2') for lead in (4,8,12,16,24,32,48,64,96,128)
       for mode,a,off in [('plain','z',0),('far',('byte',512),512),('close','byte',0)]])

def realplan(ops):
    rows=[]
    for op in ops:
        for n in [8,256,4*M,64*M]:
            for desc,a,b,d in [
                    ('yz','y4_none','z4_none',0),('extra','z4_none','z4_byte',0),
                    ('late','z4_none','z4_late',0),('hot','z4_none','z4_hot',0),
                    ('far','z4_none','z4_byte',512),('ytouch','y4_none','y4_byte',0),
                    ('mixed','y4_none','z4_byte',0),('t0','z4_none','z4_t0',0),('t1','z4_none','z4_t1',2048)]+[
                      (f'{w}{ways}to4',w+str(ways)+'_none',w+'4_none',0) for w in 'yz' for ways in (1,2,8)]:
                rows.append((f'{op}_k{n}_{desc}',n,'real_'+op+'_'+a,('real_'+op+'_'+b,d)))
    return rows
plan('integer',realplan(['xor64','add64','bytesum','pop64']))
plan('fp',realplan(['squares']))


plan('bridge',[(f'{op}_m{m}_d{d}',4*M,'z',(f'bridge_{op}_pbz',64*d,32+m))
                for op in ['t0','byte'] for m in range(0,10) for d in range(5,19)])
plan('phase',[(f'k{k}_{op}_{order}_m{m}',k,('byte',512),(f'bridge_{op}_{order}',512,32+m))
      for k in [4*M,64*M] for op in ['t0','byte','t1','lea','xmm']
      for order in ['pbz','bpz','bzp'] for m in ([0,2,4,6,8] if k==4*M else [4])]+
     [(f'k{k}_{op}_{order}_vs_pbz',k,(f'bridge_{op}_pbz',512,36),(f'bridge_{op}_{order}',512,36))
      for k in [4*M,64*M] for op in ['t0','byte','t1','lea','xmm'] for order in ['bpz','bzp']])

plan('registers',[(f'{op}_w{ch}',1024,f'reg_{op}_y{ch}',f'reg_{op}_z{ch}')
    for op in ['fmadd','fadd','iadd','imul','popb','popq','tern','permb','shufb','dot','and','shift']
    for ch in [1,2,4,8,16]]+
    [(f'{op}_{w}1to8',1024,f'reg_{op}_{w}1',f'reg_{op}_{w}8')
    for op in ['fmadd','fadd','iadd','imul','popb','popq','tern','permb','shufb','dot','and','shift']
    for w in 'yz'])
for ops,name in [(['squares'],'accfp'),(['pop64','bytesum','add64'],'accint')]:
    plan(name,[(f'{op}_k{n}_{a}_{b}',n,f'fixed_{op}_{a}_none',f'fixed_{op}_{b}_none')
       for op in ops for n in (8,16,256,4096,65536)
       for a,b in [('y1','z1'),('y2','z2'),('y4','z4'),('y8','z8'),('y8','z4'),('y1','y4'),('y4','y8'),('z1','z4'),('z4','z8')]])

plan('sad',[(f'k{kb}_{w}_{style}',kb,(f'sad_{w}_first',512),(f'sad_{w}_{style}',512))
          for kb in (8,256,4096,8192,65536) for w in 'yz' for style in ['last','carry','t0','t1','separateFirst','separateLast']]+
     [(f'k{kb}_y2z_{style}',kb,(f'sad_y_{style}',512),(f'sad_z_{style}',512))
          for kb in (8,256,4096,8192,65536) for style in ['first','last','carry']]+
     [(f'k{kb}_{w}_carryVsLast',kb,(f'sad_{w}_last',512),(f'sad_{w}_carry',512))
          for kb in (8,256,4096,8192,65536) for w in 'yz'])
plan('sadlag',[(f'k{kb}_{w}_{lag}',kb,(f'sad_{w}_first',lag),(f'sad_{w}_last',lag))
             for kb in (4*M,64*M)for w in 'yz' for lag in (128,256,320,384,448,480,511,512,513,544,575,576,640,704,768,1024,2048,4096)])

plan('pace',[(f'k{k}_{kind}_{lag}',k,'pace_plain_0',f'pace_{kind}_{lag}')for k in [8,4096,65536]
             for kind in ['plain','extra','hot','two']for lag in [0,2,4,6,8,12,16,24,32]]+
     [(f'k{k}_paired_{lag}',k,f'pace_plain_{lag}',f'pace_extra_{lag}')for k in [8,4096,65536]for lag in [0,2,4,6,8,12,16,24,32]])
plan('fences',[(f'k{k}_{code}_{kind}_{step}',k,(f'gate_plain_{code}',0,step),(f'gate_{kind}_{code}',0,step))
       for k in [4*M,64*M] for code in ['mfence','nop']for kind in ['extra','hot','two']for step in [0,1,2,4,8,16,32,64,128]])

plan('nativeint',[(f'k{k}_{tag}',k,(a,d),(b,d))for k in (8,16,256,4096,65536)
    for tag,a,b,d in [('bits','fixed_pop64_y4_none','api_bits',0),('sad','api_carry_plain','api_carry_reuse',512),
                     ('reused','sad_z_carry','api_carry_reuse',512),('plain','sad_z_last','api_carry_plain',512)]])
plan('nativefp',[(f'k{k}_{tag}',k,a,b)for k in (8,16,256,4096,65536)
   for tag,a,b in [('native','api_sqy','api_sqz'),('Y','fixed_squares_y8_none','api_sqy'),('Z','fixed_squares_z4_none','api_sqz')]])


for name,pre,ref in [('replay','replay_','fixed_squares_z4_none'),('orderonly','loadplay_','z')]:
    plan(name,[(f'k{k}_{kind}',k,a,b)for k in (8,256,4096,65536)
        for kind,a,b in [('baseline',ref,pre+'orig'),('fixed',ref,pre+'seq'),('pair2',pre+'orig2',pre+'seq2'),('null',pre+'orig2',pre+'orig')]
            +[(key,pre+'orig',pre+key)for key in ('seq','w4','w8','w16','minus')]
            +[('outlier',pre+'seq',pre+'outlier')]])
plan('fixfp',[(f'k{k}_{tag}',k,a,'api_after_sqz') for k in (8,16,256,4096,65536)
    for tag,a in [('fix','api_sqz'),('native','api_sqy'),('Z','fixed_squares_z4_none')]])


plan('confirm',[(f'k{k}_{tag}',k,a,b) for k in (4096,65536)
     for tag,a,b in [('null','z','z'),('same','z','zbyte'),('late','z','zlate'),
        ('far','z',('byte',512)),('hot','z','zhot'),('currentHot','zhot','zbyte'),
        ('step',('step',0,0),('step',0,256)),('nop','z','extra_nop'),('ymm','z','y'),
        ('ymmByte','y','yearly4'),('mixed','y','zbyte'),('edge',('byte',511),('byte',512)),
        ('near',('byte',447),('byte',448)),('onemask',('maskx',0,0),('maskx',0,1)),
        ('zeroedge',('maskx',448,0),('maskx',512,0)),
        ('t0edge',('extra_t0',448),('extra_t0',512)),('t1edge',('extra_t1',448),('extra_t1',512))]])
plan('steadyfp',[(f'k{k}_{tag}',k,a,b)for k in (4096,65536)
    for tag,a,b in [('fix','api_sqz','api_after_sqz'),('native','api_sqy','api_after_sqz'),
        ('pair','replay_orig','replay_seq'),('null','replay_orig','replay_orig2')]])


plan('walk',[(f'k{k}_c{chunk}_s{step}_{rel}',k,(f'walk_{a}_{chunk}',da,step),(f'walk_{b}_{chunk}',db,step))
    for k in [4096,65536] for chunk in (256,1024,4096)for step in (1,3,127)
    for rel,a,b,da,db in [('byte','z','extra',0,0),('hot','z','hot',0,0),('y','z','y',0,0),('edge','extra','extra',511,512)]])


for name,ops in [('autoint',['pop64','bytesum']),('autofp',['squares'])]:
    rows=[]
    for op in ops:
        for k in (8,256,4096,65536):
            for cc in ('g','c'):
                options=[('auto','base','auto','fast','relax')] if op=='squares' else []
                for model in (['base','fast']if op=='squares'else ['base']):
                    options+=[('256',model,'512',model,'w_'+model),('auto',model,'256',model,'toY_'+model),('auto',model,'512',model,'toZ_'+model)]
                for x,a,y,b,tag in options:
                    rows.append((f'{cc}_{op}_k{k}_{tag}',k,f'{cc}_{x}_{a}_{op}',f'{cc}_{y}_{b}_{op}'))
                model='fast'if op=='squares'else 'base'
                ref='z4'if op=='squares'else 'y4'
                rows.append((f'{cc}_{op}_k{k}_vsfixed',k,f'fixed_{op}_{ref}_none',f'{cc}_auto_{model}_{op}'))
    plan(name,rows)


plan('segments',[(f'k{k}_c{256<<shift}_s{stride}_{rel}',k,
       ('segment_'+a,da,16*t+shift),('segment_extra',db,16*t+shift))for k in [4096,65536]
       for shift in ([0,2,4,5,6,7,8,9,10,11,12]if k==4096 else [2,4,6,8,10,12])
       for stride,t in [(1,0),(3,1),(127,15)]
       for rel,a,da,db in [('edge','extra',511,512),('byte','z',0,0)]])


for cc in ['g','c']:
    plan('bytes'+cc,[(f'{cc}_k{kb}_{tag}',kb,a,b) for kb in [4,8,16,256,4096,65536]
    for tag,a,b in [('toY',cc+'_auto_base_bytesum',cc+'_sumy'),('toZ',cc+'_auto_base_bytesum',cc+'_sumz'),
        ('width',cc+'_sumy',cc+'_sumz'),('vsasm','fixed_bytesum_y4_none',cc+'_sumy')]])


plan('pulse',[(f'k{k}_p{4<<shift}_{label}',k,('pulse',d,16+shift),('pulse',d,16*t+shift))
    for k in [4096,65536]for shift in (list(range(0,13)) if k==4096 else [0,2,4,6,8,10])
    for label,d,t in [('advance',511,2),('within',511,0),('back',512,0),('jump',511,4)]]+
    [(f'k{k}_plain',k,('pulse',511,16),('pulse',512,16))for k in [4096,65536]])


def pt(slot,d,period,delta):
    t=[0,-1,1,-64,64,63,-65,-128,-512,512,4096,-4096,-8,8,128,192].index(delta)
    return (f'periodic_{slot}',d,16*t+period.bit_length()-3)
plan('periodic',[(f'd{d}_p{p}_f{slot}_m{delta}',4096,pt(slot,d,p,0),pt(slot,d,p,delta))
     for d in (512,576,640,768,1024)
     for p in [4,64,256]
     for slot in ([0,1,2,3] if d==512 else [0])
     for delta in ([-1,1,-64,64,-512]if slot else [0,-1,1,-64,64,63,-65,-128,-512,512,4096])]+
    [(f'd511_p{p}_f{slot}_m1',4096,pt(slot,511,p,0),pt(slot,511,p,1))for p in [4,64,256]for slot in range(4)])


plan('link',[(f'f{slot}_a{pad}_{tag}',4096,(f'link_{a}_{slot}_{pad}',x),(f'link_{b}_{slot}_{pad}',y))
    for pad in range(0,64,8)for slot in range(4)for tag,a,b,x,y in [
        ('linked','linked','linked',511,512),('free','free','free',511,512),
        ('d512','free','linked',512,512),('d511','free','linked',511,511)]])


plan('equal',[(f'k{k}_{op}_d{d}_f{p}_l{layout}',k,(f'equal_{op}_{layout}_{p}_0',d),(f'equal_{op}_{layout}_{p}_1',d))
   for k in [4096,65536]for op in ['extra','z','sum']for d in ([0,511,512]if op=='extra'else[0])
   for p in range(4)for layout in [0,1]]+
   [(f'k{k}_{op}_base_f{p}',k,a,f'equal_{op}_0_{p}_1')for k in [4096,65536]for op,a in [('z','z'),('sum','real_bytesum_z4_none'),('extra','zbyte')]for p in [0,2]])


plan('alignment',[(f'k{k}_d{d}_{tag}',k,('unaligned_'+a,0 if a==b else d),('unaligned_'+b,d))
    for k in (8,256,4096,65536)for d in ([0,1,8,16,31,32,33,48,63,64]if k in (8,256)else [0,1,32,64])
    for tag,a,b in [('V','v','v'),('Y','e','e'),('Z','z','z'),('VtoY','v','e'),('YtoZ','e','z')]])


plan('rotation',[(f'k{k}_d{d}_{tag}',k,(a,0),(b,d))
    for k in [8,4096,65536]
    for d in [0,1,16,31,32,33,63,64]
    for tag,a,b in [('Z','shift_z','shift_z'),('Y','shift_y','shift_y'),('mixed','shift_y','shift_z'),('read','unaligned_z','unaligned_z')]])


plan('forms',[(f'k{k}_{form}{r}_{tag}',k,(f'form_{form}_{r}_{a}',da),(f'form_{form}_{r}_{b}',db))
    for k in (4096,65536) for form in ['index','pointer']for r in [1,4]
    for tag,a,b,da,db in [('same','z','same',0,0),('byte','z','byte',0,0),('late','z','late',0,0),('y','z','y',0,0),
       ('edge','byte','byte',511,512),('link','direct','via',512,512),('mixed','y','same',0,0)]]+
    [(f'k{k}_idx2ptr_{r}_{tag}',k,(f'form_index_{r}_{tag}',0),(f'form_pointer_{r}_{tag}',0))
    for k in (4096,65536) for r in [1,4] for tag in ['z','y','same']])


def flagcond(form,pos,mode,d=512,mask=63):
    return (f'flag_{form}_{pos}_{mode}',d,mask)
plan('flags',[(f'{form}_f{p}_d{d}_{tag}',4096,flagcond(form,p,a,d),flagcond(form,p,b,d,mask))
      for form in ('index','pointer')for p in range(4)for d in (511,512)
      for tag,a,b,mask in [('via','fixed_via','moving_via',63),('direct','fixed_direct','moving_direct',63),
       ('fixed','fixed_direct','fixed_via',63),('moving','moving_direct','moving_via',63),
       ('alternate','moving_via','moving_via',256),('same','moving_via','moving_via',63)]])
