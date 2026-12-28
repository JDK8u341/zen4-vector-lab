from pcm import *
import wide
def schedule(i,cpu,g):
    for t,w,d,x,y in [('b','z',128,'m','e'),('w','z',128,'m','e'),('d','z',128,'m','e'),('q','z',128,'m','e'),('d','y',128,'m','e'),
                         ('d','z',0,'m','e'),('d','z',1,'m','e'),('d','z',16,'m','e'),('d','z',128,'e','e')]:
        name=f'{t}_{w}{x}{w}{y}_{d:03}'
        a,b=('wd'+t+w+v for v in (x,y))
        yield name,256,0,a,d,b,d,193
if __name__=='__main__'and'run'in sys.argv:measure('wide',schedule,('micro',),(4,10,2,8,12,6,4,10))
