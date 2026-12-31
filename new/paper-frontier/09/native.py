"""Compile the order-eight certificate inside its full physical margin fibre."""
from itertools import permutations
from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'07-walk'))
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'08'))
from pairfold import trace
from orders import four
n=6
P=json.loads(Path('six.json').read_text())['cover']
def pair(D,sign,pad):
    return sorted(pad+[(n-1-a,n-1-b)for a,b,w in D for _ in range(sign*w)])
def compile_fibre(D,pad):
    u,v=[pair(D,w,pad)for w in [1,-1]]
    rows,cols=zip(*u)
    fibre=sorted({tuple(zip(rows,C)) for C in permutations(cols) if all(i<=j for i,j in zip(rows,C))})
    assert tuple(u) in fibre and tuple(v) in fibre
    if D==four() and pad==[(0,0)]:assert fibre.index(tuple(u))==4 and fibre.index(tuple(v))==6
    for y in fibre:
        A=[[0]*n for _ in range(n)]
        for i,j in y:A[i][j]+=1
        R=trace(A,max(t for t,i in P))
        yield [int(4**t*R[t][i])for t,i in P]
data=list(compile_fibre(four(),[(0,0)]))
print('model Trade {\n  port [a, b]\n  compare = [[0,1],[1,0]]\n}')
for j,z in enumerate(zip(*data)):print('read q'+str(j)+' =',list(z))
print('read label =',list(range(len(data))))
assert len(set(map(tuple,data)))==len(data)
print('prove covers([q0,q1,q2,q3],label)')
print('prove covers(label,[q0,q1,q2,q3])')
print('read low =',[int(w[0]<50)for w in data])
print('read high =',[int(w[2]>74)for w in data])
print('read plus =',[int(i==4)for i in range(len(data))])
print('refute derive([low],plus)')
print('refute derive([high],plus)')
print('prove derive([low,high],plus)')
