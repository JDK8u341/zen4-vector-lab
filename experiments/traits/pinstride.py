from pmcread import *
def schedule(i,cpu,g):
    for s,d,k in [(3,8,5040),(3,8,12288),(3,8,64512),(3,9,64512),(1,8,5040)]:
        a=tag(4,2,0,'z',s)
        yield f's{s}d{d}k{k}',k,64*((i*13+7)%64),a+'0',d*64,a+'1',d*64,250
if __name__=='__main__' and 'run'in sys.argv:
    measure('stride2',schedule,('burstmem','origins'),(10,4,2,12,8,6,4,10))
