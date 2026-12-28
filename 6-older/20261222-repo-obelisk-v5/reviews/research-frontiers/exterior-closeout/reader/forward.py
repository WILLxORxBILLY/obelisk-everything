import subprocess
import numpy as np
from reader import ROOT, gram_matrix

gram=gram_matrix()
p=np.eye(6)[1]
d=np.array([0,-1,1,1,-1,0])
q=p-2*(p@gram@d)/(d@gram@d)*d
for label,coeff in [('pure-13',p),('reflected-13',q)]:
    args=[str(ROOT/'wave'),'768','24','4096',str(ROOT/'reference.csv'),label,*map(str,coeff)]
    print(subprocess.check_output(args,text=True),end='',flush=True)
