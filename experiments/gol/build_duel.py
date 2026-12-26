from make_duel import *
def make(cc):
    o=Path(cc)/'duel.obj'
    compile(cc,Path('duel.cpp'),o)
    for suffix in ('stock','logic','stream'):
        replace={src/'cli/main.cpp':o}
        if suffix!='stock':
            replace[rule]=Path(cc)/(suffix+'_avx512.obj')
            replace[soup]=Path(cc)/'soup_engine_p.obj'
        link(cc,'duel_'+suffix+'.exe',replace)
def verify(cc):
    for suffix in ('logic','stream'):
        sp.run([Path(cc)/('duel_'+suffix+'.exe'),'test'],check=True)
    with open('core_'+cc+'.csv','w') as f:sp.run([Path(cc)/'duel_stock.exe'],stdout=f,check=True)
if __name__=='__main__':
    prepare()
    cc=sys.argv[1:] or ['clang','gcc']
    with cf.ThreadPoolExecutor(max_workers=2)as pool:list(pool.map(make,cc))
    for c in cc:verify(c)
