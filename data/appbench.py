# Order randomized inside each CPU block, same line start for each compiler and flag.
import random
from native import run
for j,c in enumerate([10,14,4,12,8,6,12,4,8,14]):
    seq=['cg','cc','cgu','ccu']
    random.Random(j+3829).shuffle(seq)
    for cc in seq:run('native',cc,'trace',c,j,'app-'+cc+'.exe')
