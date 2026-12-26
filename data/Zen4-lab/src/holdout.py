from stats import *
def predict(files):
    out=[]
    for f in files:
        for label in ['slow','neutral']:
            ds=labels(f,label)
            if not ds:continue
            for sign,dir in [(1,'up'),(-1,'down')]:
                for op in ['copy','constant','pop']:
                    for k in [3,5,7,9,11,13,15]:
                        key=dir+str(k)+'_'+op
                        forecast=k*64*sign
                        ratios={d:ratio(g,key,'y_copy') for d,g in ds.items()}
                        m=min(ratios,key=ratios.get)
                        out.append((f,label,dir,op,k,forecast,m,ratios[forecast],ratios[forecast-64*sign],ratios[forecast+64*sign]))
    return out
if __name__=='__main__':
    files=['holdout-'+str(i) for i in range(51,55)]
    vals=predict(files)
    for f in files:
        for label in ['slow','neutral']:
            rows=[r for r in vals if r[0]==f and r[1]==label]
            print(f,label,len(rows),'hits',sum(r[5]==r[6] for r in rows),'median target',round(med([r[7] for r in rows]),3),'before',round(med([r[8] for r in rows]),3),'after',round(med([r[9] for r in rows]),3))
            for r in rows:
                if label=='slow' and r[5]!=r[6]:print('miss',r)
    with open('holdout-results.csv','w',newline='') as f:
        w=csv.writer(f)
        w.writerow(['run','layout','traversal','operation','k','predicted_B','measured_B','ratio_at_predicted','ratio_one_line_earlier','ratio_one_line_later'])
        w.writerows(vals)
