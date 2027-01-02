import math
from fractions import Fraction as F
# Prime 3 tests are enough for W3; verify the general local arithmetic condition at several primes 3 mod 4.
for p in [3,7,11,19,31]:
 n=0
 for a in range(65):
  for b in range(65):
   if not (a or b):continue
   g=math.gcd(a,b);u=a//g;v=b//g;D=u*u+v*v
   assert D%p!=0
   n+=1
 print("prime",p,"primitive count norms checked",n)
# Exact four-mode amplitude after three 1:1 rotations is 1/2 on every mode.
# Represent in the formal field Q(sqrt(2)).
import sympy as S
v=S.Matrix([1,0,0,0])
def turn(v,i,j):
 w=v.copy();w[i]=S.simplify((v[i]-v[j])/S.sqrt(2));w[j]=S.simplify((v[i]+v[j])/S.sqrt(2));return w
for i,j in [(0,2),(0,1),(2,3)]:v=turn(v,i,j)
assert v==S.ones(4,1)/2
u=v.copy();u[3]=0;prob=(u.T*u)[0]
assert prob==F(3,4)
assert (u/S.sqrt(prob))==S.Matrix([1,1,1,0])/S.sqrt(3)
print("one attempt success",prob,"conditional W3",u/S.sqrt(prob))
for k in range(1,9):
 print("attempts",k,"failure",F(1,4)**k)
