from search6 import run
lo=(0,1,2);hi=(3,4,5)
for p,t in [([lo,lo,hi],6),([lo,hi,hi],6),([lo,hi],14),([lo],19),([],45)]:
    if run(p,5,t):break
