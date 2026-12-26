"""Factorial control. Reverse-balanced order within every CPU and compiler."""
from experiment import *
def main():
    with open('factor.csv','w',newline='')as f:
        w=csv.writer(f);w.writerow('test cc cpu block seed pos code rate seconds digest stabilized promoted objects'.split())
        rng=random.Random(72354)
        for cpu in [4,8,12]:
            pin(cpu)
            for cc in ('clang','gcc'):run('bench',cc,'stock',cpu,'')
            variants=['stock','rows','logic','stream']
            trials=[]
            for cc in ('clang','gcc'):
                for j in range(2):
                    rng.shuffle(variants)
                    for i,p in enumerate(((0,1,3,2),(1,2,0,3),(2,3,1,0),(3,0,2,1))):
                        trials.append((cc,j*4+i,[variants[k]for k in p]))
            rng.shuffle(trials)
            for cc,n,perm in trials:
                for pos,code in enumerate(perm):
                    data=run('bench',cc,code,cpu,'')
                    if data[2]!='0x1806004030e717':raise ValueError(data)
                    w.writerow(['bench',cc,cpu,n,'bench',pos,code]+data);f.flush()
            print('four',cpu,flush=True)
if __name__=='__main__':main()
