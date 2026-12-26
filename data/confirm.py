"""Candidate arrangements selected from the exploratory guest sweep, tested on native Windows."""
def selected(test,add):
    if test in ['cg','cc','cgu','ccu']:
        for kib,d in [(4096,0),(4096,1),(8192,0)]:
            add('cpp'+str(kib)+'x'+str(d),test+'0',test+'1',d,k=kib,ms=170)
    elif test=='perm':
        for v in ('B0312','B0132','Z0132','Z1320','P3201','P1203'):
            add(v,'orig20','perm'+v)
        add('same','orig20','permB0123')
        add('Znear','orig20','permZ0132',511)
        add('Bnear','orig20','permB0312',511)
    elif test=='app':
        for kind,styles in [('sad',['near','staged','lead','carry']),('refbyte',['near','staged']),('sumprobe',['near','t0'])]:
            for s in styles:add(kind+s,kind+'far',kind+s)
        for k in ['sad','refbyte','sumprobe']:add(k+'2',k+'20',k+'21')
    elif test=='hint':
        for op,offsets in [('prefetcht0',[0,128,256,384,512,768]),('prefetcht1',[256]),('prefetchnta',[256])]:
            for d in offsets:add(op+str(d),'pflea20','pf'+op+'20',d)
        add('same','pflea20','pflea20',256)
    elif test=='samehint':
        for d in [0,64,128,192,256,320,384,448,512,576,640,768,1024]:
            add('h'+str(d),'pfprefetcht020','pfprefetcht020',0,d,ms=135)
    elif test=='lag':
        for s in ['bmv1_2','blea4_2','bimul1_0','bimul3_2','vimul3_2','vimul4_2']:
            add(s,'lag'+s+'0','lag'+s+'1')
        add('orig','orig20','orig21')
    elif test=='chunks':
        for lg,stride in [(12,1),(12,3),(13,1),(13,3),(13,17),(14,3),(15,3),(16,3),(17,3),(18,3)]:
            base=f'seg{lg}x{stride}'
            add(base,base+'b0',base+'b1',ms=155)
    elif test=='role':
        for slot in [0,1,2,3]:
            for d in [512,575,576,639,640]:
                nm=f'edgezafter{slot}'
                add(nm+'_'+str(d),nm+'0',nm+'1',d,ms=130)
    elif test=='width':
        for family in ['z','y','yhi','x','u','b','yy']:
            nm='edge'+family+'before2'
            add(nm,nm+'0',nm+'1',ms=130)
        for family in ['flat','plus','add','add2']:
            nm='delay'+family+'2'
            add(nm,nm+'0',nm+'1',ms=130)
    elif test=='step':
        for d in [448,511,512,513,575,576,640,768,1024,4608,66048,4194816]:
            add('d'+str(d),'orig20','orig21',d,ms=145)
    elif test=='span':
        for k in (8,256,1024,2048,4096,8192,16384,65536):add('k'+str(k),'orig20','orig21',k=k)
    else:raise ValueError(test)
