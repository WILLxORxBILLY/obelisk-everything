"""Local controls for bounded trace depth. No square extension asserted."""
from pathlib import Path
import sys,itertools
sys.path.insert(0,str(Path(__file__).resolve().parent))
from compile4 import matrix,mul,one4,neg
I=((1,0),(0,1))
X=((0,1),(1,0))
Z=((1,0),(0,-1))
R=((1,1),(0,-1))
J=((0,1),(-1,0))
K=((1,2),(-1,-1))
def kron(a,b):return matrix(lambda i,j:a[i//2][j//2]*b[i%2][j%2])
def tr(x):return sum(x[i][i]for i in range(4))
def trace(w):
 m=one4
 for u in w:m=mul(m,u)
 return tr(m)
a,b=[kron(u,I)for u in [X,Z]]
assert mul(a,b)==neg(mul(b,a))
p=[(),(a,),(b,),(a,b)]
c,d,e=[kron(I,u)for u in (X,Z,R)]
assert all(mul(u,u)==one4 and tr(u)==0 for u in (a,b,c,d,e))
blocks=[w+(u,)for w in p for u in (a,b,c,d,e)]
for n in [1,2]:
 for z in itertools.product(blocks,repeat=n):
    w=sum(z,())
    assert trace(w)==trace(w[::-1])
print('Depths 1 and 2 passed',len(blocks)+len(blocks)**2)
assert trace([c,d,e])==2 and trace([e,d,c])==-2
print('Depth 3 mismatch',trace([c,d,e]),trace([e,d,c]))
omega=kron(I,J)
for u in [a,b,omega,kron(I,K)]:
 v=matrix(lambda i,j:u[j][i])
 assert mul(mul(v,omega),u)==omega
print('Fixed alternating form control passed')
