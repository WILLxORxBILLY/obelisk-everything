from check import *
from itertools import product
import re
a=Path('../concordance-full-29078/Depth15.obl').read_text()
cases=list(product([0,1],repeat=4))
src=re.sub(r'model Deep.*','model Contact { case ['+','.join('c'+''.join(map(str,z))for z in cases)+'] }',a)
src=re.sub(r'(?m)^read (g\d+) = \[(\d),(\d)\]$',lambda m:kernel.col(m[1],[int(m[2+z[0]])for z in cases]),src)
for i,k in enumerate(['alice','bob','event'],1):src+=kernel.col(k,[z[i]for z in cases])+'\n'
src+='''read gate = w332344332212345
read pooled = other(alice,bob)
read leftAnswer = change(gate,alice)
read rightAnswer = change(gate,bob)
read audit = change(gate,event)
read bothAnswers = other(leftAnswer,rightAnswer)
read maskedPool = change(gate,pooled)
read unit = [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1]
prove force(unit,1,other(bothAnswers,maskedPool),0)
prove covers([pooled,gate,leftAnswer,audit],[gate,leftAnswer,rightAnswer,audit])
refute covers([pooled,gate,audit],leftAnswer)
refute covers([pooled,gate,leftAnswer],audit)
refute covers([pooled,leftAnswer,audit],gate)
refute covers([pooled,gate,leftAnswer,audit],alice)
refute covers([pooled,shortQ],gate)
refute covers([pooled,shortQ],leftAnswer)
'''
p=Path('composed/Contact.obl');p.write_text(src)
val,h=kernel.run(src,'.')
for z in (0,1):
 out=set(tuple(val[k][i] for k in ['gate','leftAnswer','rightAnswer','audit'])for i in range(16) if val['pooled'][i]==z)
 assert len(out)==5
print(run(p))
