from pcm import *
import pack
def schedule(i,cpu,g):
    for w,f,u,k,x,y in [('z','p',2,12,'r','v'),('z','t',2,12,'r','v'),('z','p',2,12,'r','i'),('z','t',2,12,'r','i'),
                         ('y','p',4,12,'r','v'),('y','t',4,12,'r','v'),('z','p',2,256,'r','v'),('z','t',2,256,'r','v'),
                         ('z','p',2,12,'r','r')]:
        tag=f'{w}{f}{u}a_{x}{y}_{k}'
        off=64*((i*17+7)%64);gap=64*(1+(i*7+11)%61)
        a,b=(pack.fname(w,f,v,u,'a') for v in (x,y))
        yield tag,k,off,a,gap,b,gap,171
if __name__=='__main__'and'run'in sys.argv:measure('pack',schedule,('check',),(4,10,2,8,12,6,4,10))
