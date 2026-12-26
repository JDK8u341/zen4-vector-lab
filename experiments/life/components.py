from pathlib import Path
import subprocess as sp,statistics as st,csv,os,sys
def build():
    s=Path('zen4_life.hpp').read_text().replace('namespace zen4_life','namespace ablation_life')
    target='    if constexpr(Rule==0) {'
    assert s.count(target)==1
    s=s.replace(target,'''    if constexpr(Rule==2){
        V one=Z4L_T(h.lo,l.hi,h.hi,0x14);
        V two=Z4L_T(h.lo,l.hi,h.hi,0x42);
        return Z4L_T(l.lo,one,_mm512_and_si512(two,mid.center),0xca);
    } else if constexpr(Rule==3){
        return Z4L_T(l.lo,Z4L_T(l.lo,h.hi,mid.center,0x3a),Z4L_T(l.hi,h.lo,h.hi,0xbc),0x84);
    } else if constexpr(Rule==0) {''')
    Path('components_generated.hpp').write_text(s)
    for cc in ['clang','gcc']:
        sp.run(['clang++'if cc=='clang' else 'g++','-std=c++17','-O3','-mtune=znver4','-fno-unroll-loops','-D_CRT_SECURE_NO_WARNINGS','components.cpp','-o',f'comp-{cc}.exe'],check=True)
def run(folder):
    root=Path(folder)
    root.mkdir(parents=True,exist_ok=True)
    for cpu in (4,8,12):
        for cc in (['gcc','clang'] if cpu==8 else ['clang','gcc']):
            path=root/f'components-{cc}-{cpu}.csv'
            if not path.exists():
                sp.run([str(Path('comp-'+cc+'.exe').resolve()),str(cpu),str(cpu+15000),str(path)],check=True)
def summarize(root):
    rows=[]
    for cc in ['clang','gcc']:
        data={}
        for cpu in [4,8,12]:
            rs=list(csv.DictReader(open(Path(root)/f'components-{cc}-{cpu}.csv')))
            assert len(rs)==576 and len({r['digest']for r in rs})==1
            for r in rs:
                block=data.setdefault((cpu,r['round'],r['delta']),{})
                v=4096*512*32*int(r['hz'])/1e9/int(r['ticks'])
                assert abs(v-float(r['rate']))<1e-6 and r['name']not in block
                block[r['name']]=v
        assert len(data)==288 and all(len(x)==6 for x in data.values())
        for name in ['old','fixed','roll4','parallel3','release','wide']:
            z=dict(compiler=cc,name=name,n=len(data),med=st.median(x[name]for x in data.values()))
            for ref in ['old','fixed','roll4','parallel3','release']:
                z['vs_'+ref]=st.median(x[name]/x[ref]for x in data.values())
            print(cc,name,*[round(v,3)for v in list(z.values())[3:]])
            rows.append(z)
    return rows
if __name__=='__main__':
    if len(sys.argv)<2:sys.exit('python components.py directory [run]')
    if 'run'in sys.argv:build();run(sys.argv[1])
    rows=summarize(sys.argv[1])
    with open(Path(sys.argv[1])/'components.csv','w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
