"""Exact controls for Report 61."""
import sys,csv,io,itertools as it
from pathlib import Path
from fractions import Fraction as Q
from math import prod
import sympy as sp
if not __debug__:raise RuntimeError('Assertions required')
def eq(x,y=0):assert not sp.cancel(x-y)
def elem(v,i):return sum(prod(g) for g in it.combinations(v,i))
def triple(v):return [elem(v,i) for i in range(1,4)]
p,u,a,b,A,B,S,x,P,G=sp.symbols('p u a b A B S x P G')
er=p*b+u*a;el=p*B+u*A
T=A+B;s=a+b
for h in (1,-1):eq(p*(s-h*T)-(er-h*el),(p-u)*(a-h*A))
eq(s*el-T*er,(p-u)*(a*B-b*A))
eq(s*s-T*T,(a*a-A*A)+(b*b-B*B)+2*(a*b-A*B))
eq((a*b-A*B)**2-(a*B-b*A)**2,(a*a-A*A)*(b*b-B*B))
t,z,w,c0,c1,D,E,Z=sp.symbols('t z w c0 c1 D E Z')
J=lambda t:c0+c1*t+(1-t*t)*(D+t*E)
eq((w-z)*J(t)-(w-t)*J(z)-(t-z)*J(w),(w-z)*(t-z)*(w-t)*(D+E*(t+z+w)))
fun=lambda r:P*(2*r*S-3*r*r+Z/r**2)+G*(r*r*S-2*r**3+2*Z/r)
eq(sp.diff(fun(x),x),2*(P+G*x)*(S-3*x-Z/x**3))
q=p+u
pen=P*(q+S**2/4-x*x)+G*(q*S/2-x*(p-u))
eq(pen+(2*P*x+G*(p-u))**2/(4*P),P*S**2/4+(P+G*S/2)*q+G**2*(q**2-4*p*u)/(4*P))
def score(p):
 s=p+Q(1,625)/p
 return (1-3*Q(21,40))*s+Q(9,4)*(s*s-Q(4,625))
gap=score(Q(1,25))-max(score(Q(361,10000)),score(Q(441,10000)))
assert gap>Q(1,20000)
print("Pair and slab algebra exact. Interior p maximum beats both endpoints by",gap)
d,b,A,B,s,p,q=sp.symbols('d b A B s p q')
c=d+b
Y=[A+p,A-p,-B+q,-B-q]
D=A*B+(A*A+B*B-p*p-q*q)/2
g=(A*A-p*p-B*B+q*q)/4
v=[g-B*p,g+B*p,-g+A*q,-g-A*q]
ell=[c*c*r-b*c*y*(sum(Y)-y) for r,y in zip(v,Y)]
for i,j in it.combinations(range(4),2):
 vals=[y*(d if h in (i,j) else -b) for h,y in enumerate(Y)]
 t,e2,e3=triple(vals)
 same=int((i<2)==(j<2))
 C=(1 if (i+j)%2==0 else -1)*(1-same)
 eq(e2,b*b*elem(Y,2)+ell[i]+ell[j]+c*c*(-A*B+D*same+p*q*C))
 y=[A,B,-s,-s];vals=[z*(d if h in (i,j) else -b) for h,z in enumerate(y)]
 t,e2,e3=triple(vals)
 f=e2+(d-b)*s*t/2-(d-b)*e3/(2*d*b*s)
 if i==0 and j==1:height=f
 eq(f,height-(1-same)*c*c*(A+s)*(B+s)/2)
print("Unequal-cell correction, repeated sign score and all six incidence columns verified.")
Y=[4,2,-1,-1];X=[3,3,-1,-1]
hull=sorted(set(tuple(triple([u*v for u,v in zip(X,Y0)])) for Y0 in it.permutations(Y)))
assert hull==[(-12,53,-102),(0,-31,42),(8,-47,18),(20,109,162)]
assert all(g<=6*t+42 for t,e,g in hull)
def abc(t,e2,e3):
 a,b=sp.symbols('a b')
 sol=sp.solve([20*a+12*b+t-20,120*a+144*b+e3-162],[a,b])
 A,B=Q(sol[a]),Q(sol[b])
 return A,B,((13-20*A)*(7-12*B)+18-e2)/240
def scoreF(t,k,l):return k+t-Q(l,3)
assert sorted(scoreF(*h) for h in hull)==[-45,-45,75,75]
a,b,p,u=Q(239,20),Q(141,20),Q(23,2),Q(144,23)
wc=(a+b,p+u+a*b,p*b+u*a)
assert wc==(19,Q(938477,9200),Q(143421,920)) and p*u==72
A,B,G=abc(*wc)
weights=[A*B-G,A*(1-B)+G,(1-A)*B+G,(1-A)*(1-B)-G]
assert min(weights)>0 and sum(weights)==1 and G==-Q(13321,32501760)
assert tuple(sum(a*b for a,b in zip(weights,row)) for row in zip(*hull))==wc
assert 2*(wc[1]-102)==Q(77,4600)
for x,p,lo in [(a,p,10),(b,u,6)]:
 h=lambda t:t*t-x*t+p
 assert h(1)>0>h(Q(11,10)) and h(lo)<0<h(lo+1)
assert 83**2*2>Q(469,4)**2
assert (25*19*2/Q(86)-20+Q(5,6)*16)>0
for r in [Q(1),Q(101,100)]:
 L=[9/r,8/r,r,r];t,e,g=triple(L)
 assert g<=162 and g>6*t+42 and e<=109 and t*t<=20*22 and t<=20
 assert all(prod(L[:k])<=c for k,c in enumerate([12,72,72,72],1))
 assert prod(L)==72 and L[0]*L[3]==9 and L[1]*L[2]==8
assert triple([9,8,1,1])==[19,107,161]
print("Joint facets, root isolation and nonrealizability exact. False weights",*[str(j) for j in weights])
print("Fixed-trace sharp cost improvement over the stronger false roots",2*(wc[1]-102))
s=io.StringIO()
w=csv.writer(s,lineterminator='\n')
w.writerow(['point','trace','e2','e3','F','alpha','beta','gamma','sign'])
rows=[('permutation_'+str(i),list(map(Q,row)),'permutation') for i,row in enumerate(hull)]
rows += [('cube_only',[19,107,161],'excluded_by_joint_trace'),
         ('convex_hull',wc,'excluded_by_compression'),('true_minimum',[19,102,156],'realized')]
for title,v,status in rows:w.writerow([title,*v,scoreF(*v),*abc(*v),status])
f=Path('controls.csv')
if '--write' in sys.argv:f.write_text(s.getvalue())
assert f.read_text()==s.getvalue()
print("Exact control table matches.")
