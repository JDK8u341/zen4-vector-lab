import random
from native import run
for j,c in enumerate((4,12,10,8,14,6,10,12)):
    modes=['loadx0','loadx1','loads1','loadx2','loads2','loadx3','loads3']
    random.Random(2626+j).shuffle(modes)
    for test in modes:run('native',test,'trace',c,j,'sibling.exe')
