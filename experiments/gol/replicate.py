"""Repeat the complete dense measurements, alternating compiler order."""
from make_duel import *
def replicate():
    for rep in range(4):
        for cc in (('clang','gcc') if rep in (0,3) else ('gcc','clang')):
            with open('repeat_%s_%d.csv'%(cc,rep),'w')as f:
                sp.run([Path(cc)/'duel_stock.exe'],stdout=f,check=True)
if __name__=='__main__':replicate()
