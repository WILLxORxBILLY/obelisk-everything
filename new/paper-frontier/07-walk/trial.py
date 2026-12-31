"""Finite support tests. Zero followed by ten individual square directions."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import *
print('model Taps {\n  port [a, b]\n  compare = [[0,1],[1,0]]\n}')
labels=[]
for (t,i),r in zip(plan(5),rows(5,plan(5))):
    name=f'cut{t}{i}'
    labels.append(name)
    print(f'read {name} =',[0]+[int(v>0)for v in r])
print('read corner =',[0]+[int(p==(0,4)) for p in cells(5)])
print('read square =',list(range(11)))
def test(ok,x,y):
    print(('prove' if ok else 'refute')+' covers(['+','.join(x)+'],'+y+')')
test(False,labels[:-2],'corner')
test(False,labels[-2:],'corner')
test(True,labels,'corner')
test(True,labels,'square')
test(True,['square'],'['+','.join(labels)+']')
