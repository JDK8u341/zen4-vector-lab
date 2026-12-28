from pcm import *
import wide
from breaks import fn
def schedule(i,cpu,g):
    for u,x,y,d in [(1,'copy0','copy1',128),(1,'true0','true1',128),(1,'zero0','zero1',128),(1,'reuse','same',128),
                  (4,'reuse','ring',128),(1,'copy0','copy1',0),(1,'copy0','copy1',256),(1,'same','same',128)]:
        yield f'{u}_0_{x}_{y}_{d}',256,0,fn(u,x,0),d,fn(u,y,0),d,155
if __name__=='__main__'and'run'in sys.argv:
    os.environ['ZEN4_SHAPE']='r'
    measure('breaks',schedule,('micro',),(4,10,2,8,12,6,4,10))
