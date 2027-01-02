import math
for p in [3,7,11,19,31,43,59,71,83,103]:
 s={x*x%p:x for x in range(p)}
 x,y=next((x,s[(-1-x*x)%p]) for x in range(p) if (-1-x*x)%p in s)
 z=1;D=x*x+y*y+z*z
 assert D%p==0
 if D%(p*p)==0:z+=p;D=x*x+y*y+z*z
 assert D%p==0 and D%(p*p)!=0 and z%p==1
 print("ternary break",p,(x,y,z),D)
# Four-square witnesses. Lagrange's theorem gives all k; this finite scan is a control.
def decomp(k):
 for a in range(math.isqrt(k)+1):
  for b in range(math.isqrt(k-a*a)+1):
   for c in range(math.isqrt(k-a*a-b*b)+1):
    d=math.isqrt(k-a*a-b*b-c*c)
    if a*a+b*b+c*c+d*d==k:return tuple(x for x in (a,b,c,d) if x)
for k in range(2,257):
 r=decomp(k);assert 1<=len(r)<=4 and sum(x*x for x in r)==k and all(x<k for x in r)
 # A branch of mass r_i^2/k, uniformly split into r_i^2 subcoordinates: exact.
assert decomp(7)
print("four-square recursive partitions verified through 256")
