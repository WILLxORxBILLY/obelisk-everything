"""At 8 bins test the optimal Q3 acquisition on one whole six-matching fibre."""
import sys,json
from pathlib import Path
from itertools import permutations
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'07-walk'))
from pairfold import *
assert __debug__
p=next(r for r in json.loads(Path('finite.json').read_text())if r['n']==8 and r['Q']==3)
P=p['cover']
signals=[]
for y in permutations(range(5,8)):
    A=[[0]*8 for _ in range(8)]
    for i,j in enumerate(y):A[i][j]=1
    R=trace(A,max(t for t,i in P))
    signals.append([int(4**t*R[t][i])for t,i in P])
print('model Cycles {\n  port [a, b]\n  compare = [[0,1],[1,0]]\n}')
for j,z in enumerate(zip(*signals)):
    print('read q'+str(j)+' =',list(z))
print('read label = [0,1,2,3,4,5]')
for j,z in enumerate(zip(*signals)):
    print(('prove' if len(set(z))==6 else 'refute')+' covers(q'+str(j)+',label)')
print('prove covers([q0,q1,q2],label)')
print('prove covers(label,[q0,q1,q2])')
