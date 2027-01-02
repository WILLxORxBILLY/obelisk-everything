"""Independent fmpq reader. Interpolate the residual at actual probes of the proof polynomial."""
from itertools import product
from flint import fmpq as F
import json
assert __debug__
n=mind=0
small=F(1)
eps=F(1,100000)
def check(tree,lo,hi):
 global n,mind,small
 if len(tree)==3 and type(tree[1])!=list:raise ValueError
 k,p,Q=tree
 if k<3:
  ab=lo.copy();bc=hi.copy()
  ab[k]=bc[k]=(lo[k]+hi[k])//2
  check(p,lo,bc);check(Q,ab,hi)
  return
 l,w,h=[F(z,16) for z in lo]
 r,j,f=[F(z,16) for z in hi]
 eta=F(k,10**5)
 assert (1+eta*l*F(10,3))**2>=r*r/3+j-h/2
 p=[F(z,10**8) for z in p];p[15]-=F(1,10**5)
 assert p[17]>=0
 assert all(min(wt)>=0 and sum(wt)==10**8 for wt in Q)
 N=16
 # Combine angular endpoints of each affine mixture in the five-price basis.
 M=[]
 for i in range(N):
  for t in range(4):
   a,b,c,d,e=[F((3-t)*v+t*o,3*10**8) for v,o in zip(Q[i],Q[i+1])]
   x=F(i*3+t,24)-1
   M.append((x,x*x-F(1,5),x**3,(42*b+300*c+192*d+128*e)/300,
             (-258*c-96*d)/300,(42*a-54*d-86*e)/300,c+16*d/25))
 for S,z,U,y in product((w,j),(0,F(4733,1000)),(-F(1733,1000),F(1733,1000)),(h,f)):
  Z=S*z
  H={}
  for i,B in enumerate([l,(l+r)/2,r]):
   V=B*B/3;D=V+S-1
   L=[p[h]+B*p[h+3]+V*p[h+6]+S*p[h+9]+y*p[h+12] for h in range(3)]
   if i!=1:
    assert p[15]-eps*(sum(map(abs,L))+S*(8*abs(p[16])+32*p[17]))>F(9401,10000)
   L[0]+=p[17]*Z
   c=p[15]+p[16]*(Z-9*S/5)+p[17]*eta*y
   for a,u in enumerate((F(249,250),F(1),F(251,250))):
    R=3*u*u-1
    b=u*u*Z+(u-u*u)*U*S
    residual=[]
    for x,x2,x3,g,d0,d1,d2 in M:
     C=g*(1+u*B*x)**2+R*(d0*D+d1*(D-y))+d2*b
     residual.append(C-c-x*L[0]-x2*L[1]-x3*L[2])
    H[(i,a)]=residual
  def polar(x,y,z):return 2*y-(x+z)/2
  for i in range(3):
   H[(i,1)]=list(map(polar,H[(i,0)],H[(i,1)],H[(i,2)]))
  for a in range(3):
   H[(1,a)]=list(map(polar,H[(0,a)],H[(1,a)],H[(2,a)]))
  for v in H.values():
   for i in range(0,len(v),4):
    a,b,c,d=v[i:i+4]
    # Cubic interpolation from fractions 0,1/3,2/3,1
    s=min(a,(-5*a+18*b-9*c+2*d)/6,(2*a-9*b+18*c-5*d)/6,d)
    assert s>0
    small=min(s,small);mind+=4
 n+=1
check(json.load(open('turn.json')),[32,0,0],[88,128,288])
print(n,mind,'independent rational interpolation coefficients. All positive. Minimum',small)
