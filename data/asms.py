from pathlib import Path
import re,sys,subprocess,collections
def read(exe):
 a=subprocess.check_output(['llvm-objdump','-d','--no-show-raw-insn','-C','-M','intel',exe],text=True).splitlines()
 jumps={x.split(':')[0]:i for i,x in enumerate(a)}
 loops=[]
 for i,row in enumerate(a):
    b=re.search(r'j\w+\s+0x([0-9A-Fa-f]+)',row)
    if not b:continue
    j=jumps.get(b[1],i)
    if not 22<i-j<=650:continue
    L=[t.split('#')[0].split(':',1)[-1].strip()for t in a[j:i+1]]
    luts=tuple(list(re.findall(r', (0x[\da-f]+)',x))[-1] for x in L if 'vpternlog' in x)
    if len(luts)<6:continue
    loads=sum('['in t and 'zmmword' in t and not t.split(None,1)[1].startswith('zmmword')for t in L)
    st=sum('['in t and 'zmmword' in t and t.split(None,1)[1].startswith('zmmword') for t in L)
    wr=sum('['in t and ('[rsp'in t or '[rbp'in t)and 'zmmword'in t for t in L)
    cp=sum('vmov'in t and '['not in t for t in L)
    block=(b[1],len(L),len(luts),loads,st,cp,wr)
    loops.append((block,L))
 return loops
if __name__=='__main__':
 for exe in sys.argv[1:]:
    loops=read(exe)
    print(exe,len(loops),'addr ins luts ld st mov stack')
    for a,b in loops[:4]:print(*a)
    Path('art',Path(exe).stem+'-loops.txt').write_text('\n\n'.join(' '.join(map(str,a))+'\n'+'\n'.join(b)for a,b in loops))
