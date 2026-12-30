"""A two-date balanced witness can be flat jointly yet contradict lag two."""
from itertools import product
from fractions import Fraction as F
from transport import flat

def rot(w,j):
    return w[j:]+w[:j]

W={(w,rot(w,1)):F(1,16) for w in product((-1,1),repeat=4)}
assert flat(W)==(5,5,None)
for i in range(4):
    assert sum(p*w[0][i] for w,p in W.items())==0
    assert all(w[1][i]==w[0][(i+1)%4] for w in W)
def corr(j):
    return sum(p*w[0][2]*rot(w[0],j%4)[0] for w,p in W.items())
assert [corr(j) for j in range(-1,3)]==[0,0,0,1]
print('Pooled rank 5 at both dates. Saturated offsets -1,0,1 pass. Actual delay 2 fails.')
