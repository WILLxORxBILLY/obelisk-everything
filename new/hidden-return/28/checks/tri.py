from itertools import combinations
from math import gcd
from fractions import Fraction as F
import sys
sys.path.insert(0,'.')
from rigidity import E,V,Q,B
S=[x for x in V if x and not Q[x]]
def orbit(seed):
    todo=[seed];seen={seed}
    for u in todo:
        for a in E:
            y=tuple(sorted(x^(a*B[a][x])for x in u))
            if y not in seen:seen.add(y);todo.append(y)
    return seen
assert len(S)==135==len(orbit((6,)))
tri={t for t in combinations(S,3)if all(B[i][j]for i,j in combinations(t,2))}
assert len(tri)==40320 and orbit((6,33,36))==tri
hits=[]
for t in range(1,256):
    for d in range(2,14):
        if d*t%135:continue
        for x in range(d*(d-1)//2+1):
            if t*x%4725==t*(d*(d-1)//2-x)%4320==0:hits.append((t,d,x))
assert hits==[(120,9,0),(240,9,0)] and all(t*84%40320 for t,_,_ in hits)
assert 2*(F(1)+F(134,13))/225 < F(1- F(761,1000))/2
print('40320 even triangles in one orbit. Only two pair survivors, both impossible. Heavy overlap excluded.')
