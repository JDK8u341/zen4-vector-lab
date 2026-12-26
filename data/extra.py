"""Selection of further experiments. For pf* routines d means hint distance,
the actual probe stream stays at +512 in this family only. For all other
experiments d is the secondary source distance."""
from itertools import permutations
def additional(test):
    def compare(x,a,b,d=512,e=None,k=4096,g='trace',m=32):
        return (x,k,a,d,b,d if e is None else e,g,m)
    if test=='order':
        for j in 'BZP':
            for p in permutations('0123'):
                f='perm'+j+''.join(p)
                yield compare(f,'orig20',f)
    elif test=='lags':
        for t in ('b','v'):
            for op in ('mv','lea','imul'):
                for n in ((1,) if op=='mv' else (1,2,3,4,6,8)):
                    for j in range(4):
                        f=f'lag{t}{op}{n}_{j}'
                        yield compare(f,f+'0',f+'1')
        for m in ['idx','stub']:
            for k in range(16):
                f=f'mask{m}{k:02}'
                yield compare(f,'mask'+m+'00',f)
    elif test=='hint':
        for op in ['lea','prefetcht0','prefetcht1','prefetchnta']:
            for j in [0,2]:
                for t in [-64,0,64,128,192,256,320,384,448,512,576,640,768,1024,1536]:
                    a=f'pflea{j}0';b=f'pf{op}{j}0'
                    yield compare(b+'_'+str(t),a,b,t,t)
        for mode in ('prefetcht0','prefetcht1'):
            for j in [0,2]:
                for k in (0,128,256,384,512,640,768):
                    a=f'pflea{j}0';b=f'pf{mode}{j}0'
                    yield compare(b+'_'+str(k),a,b,k,k,g='soft')
    elif test=='functional':
        for name in ('sad','refbyte','sumprobe'):
            for i in range(4):
                yield compare(name+str(i),name+str(i)+'0',name+str(i)+'1')
            for style in ['near','t0','t1','t0x4','perm','revpairs','skip','lead','staged','carry']:
                if style=='carry'and name!='sad' or style=='staged'and name=='sumprobe':continue
                if style=='skip'and name=='sumprobe':continue
                yield compare(name+style,name+'far',name+style)
    elif test=='sizing':
        for k in [8,128,256,512,768,1024,1152,1280,1536,2048,3072,4096,6144,8192,12288,16384,24576,32768,65536]:
            for g in ('trace','pf','req','data'):
                yield compare('n'+str(k),'orig20','orig21',k=k,g=g)
    elif test=='byone':
        for d in range(440,649):
            yield compare('byte'+str(d),'orig20','orig21',d)
    elif test=='nativefast':
        for v in ['orig','alt','reverse','steady','mov','or0','imul']:
            yield compare(v,v+'20',v+'21',m=64)
        for offset in (0,448,511,513,575,576,640,4608):
            yield compare('d'+str(offset),'orig20','orig21',offset)
        for variant in ('B0312','Z0132','Z1320','P1203','B0132','B0123'):
            yield compare(variant,'orig20','perm'+variant)
        for k in (8,256,512,1024,1536,2048,8192,16384,65536):
            yield compare('k'+str(k),'orig20','orig21',k=k)
        for d in (0,128,256,384,512,768,1024):
            yield compare('t'+str(d),'pfprefetcht020','pfprefetcht020',0,d)
        for k in ('sumprobe','refbyte','sad'):
            yield compare(k+'2',k+'20',k+'21')
            yield compare(k+'near',k+'far',k+'near')
            if k!='sumprobe':yield compare(k+'staged',k+'far',k+'staged')
        yield compare('same','orig20','orig20',m=64)
    elif test=='shiftone':
        for d in range(504,657):
            yield compare('late'+str(d),'edgezafter00','edgezafter01',d)
    elif test=='role':
        for m in ('z','y','yhi','yy','x','u','b'):
            for order in ['before','after']:
                for slot in (range(4)if m=='z'else [2]):
                    name=f'edge{m}{order}{slot}'
                    for d in [384,448,511,512,575,576,639,640,704,768]:
                        yield compare(name+'_'+str(d),name+'0',name+'1',d)
    elif test=='delays':
        for typ in ('flat','plus','plus3','add','add2','add4','add8','add16','orr','inx','flags'):
            for j in (0,2):
                nm=f'delay{typ}{j}'
                yield compare(nm,nm+'0',nm+'1')
    elif test=='segment':
        for lg in range(9,23):
            for stride in [1,3,17]:
                v=f'seg{lg}x{stride}'
                yield compare(v,v+'b0',v+'b1',g='trace')
                if stride!=17:yield compare(v,v+'b0',v+'b1',g='sides')
    elif test=='distance':
        vals=set(range(0,4097,64))|set(range(-1024,0,64))|set(range(440,585,4))|{447,449,510,511,513,574,575,577}
        vals|={4096*x+512 for x in [1,2,3,4,5,8,16,32,64,128,192,256,384,512,768,1024]}
        for d in sorted(vals):
            yield compare('d'+str(d),'orig20','orig21',d)
    elif test=='misaligned':
        for k in [8,256,4096,65536]:
            for typ in ['byte','qword','x','y','z']:
                f='probe'+typ
                for d in [0,1,32,63]:
                    yield compare(f'{typ}_{d}_{k}',f,f,0,d,k=k,g='line')
    elif test=='split':
        for g in ('balance70','balance71','aggregate','diag','burden','trace','check'):
            for a,b in [('orig20','orig21'),('reverse20','reverse21'),('steady20','steady21')]:
                yield compare(a,a,b,g=g)
    else:raise ValueError(test)
def extra_native(test,add):
    if test=='ma':
        for typ in ['byte','qword','x','y','z']:
            f='probe'+typ
            for k in (8,4096):
                add(f+str(k),f,f,0,63,k=k,ms=125)
    elif test=='strong':
        add('orig','orig20','orig21')
        add('reverse','reverse20','reverse21')
        add('steady','steady20','steady21')
        add('same','orig20','orig20')
    else:
        from confirm import selected
        selected(test,add)
