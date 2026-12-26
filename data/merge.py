from further import *
def all_dense():
    d={}
    for cc in ['clang','gcc']:
        for rep in range(-1,4):
            f='core_'+cc+'.csv' if rep==-1 else 'repeat_%s_%d.csv'%(cc,rep)
            data=rows(f)
            assert len(data)==240
            for row in data:
                test='stage' if row['test']=='stage' else 'torus'+row['gens']
                key=(test,cc,row['cpu'],str(rep)+'-'+row['block'])
                d[key]={'stock':float(row['original']),'challenger':float(row['challenger'])}
    return d
def main():
    d=all_dense()
    for test in ('stage','torus32','torus256'):
        for cc in ['clang','gcc']:
            v=metrics(d,cc,test)
            print(test,cc,'%.2f %.2f %.4f [%.4f,%.4f] %d/%d'%v)
            print('  rounds',*[round(metrics({k:v for k,v in d.items() if k[3].startswith(str(i)+'-')},cc,test)[2],3) for i in range(-1,4)])
if __name__=='__main__':main()
