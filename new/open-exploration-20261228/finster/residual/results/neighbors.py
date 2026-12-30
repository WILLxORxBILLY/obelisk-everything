"""Exact checks in trace-four coordinates for the joint 52-atom problem."""
from itertools import product
from fractions import Fraction as Q
import sympy as s
if not __debug__: raise SystemExit(2)
axes=[tuple(e if i==j else 0 for i in range(5)) for j in range(5) for e in (-1,1)]
atoms=[(g,x) for g in 'WP' for x in axes]+[('C',x) for x in product((-1,1),repeat=5)]
assert len(atoms)==52
r=s.sqrt(2)
def cost(i,j):
    a,x=atoms[i];b,y=atoms[j]
    if a>b:return cost(j,i)
    d=sum(z*w for z,w in zip(x,y))
    factor=lambda k:1 if k=='P' else r
    h=1+d*factor(a)*factor(b)
    L={'C':9,'P':0,'W':1}
    D=L[a]*L[b]
    actual=s.expand(4*(h*h-D))
    actual=actual if actual>0 else 0
    expect={'CC':160*(i==j),'CP':12+8*r*d,'CW':0,'PP':4*(1+d)**2,'PW':4*(1+2*r*d+2*d*d),'WW':32*(i==j)}[a+b]
    assert s.expand(actual-expect)==0
    return expect,16*D+4*expect
import csv
with open('pairs.csv','w') as f:
    out=csv.writer(f,lineterminator='\n')
    out.writerow(['i','j','256S','256T'])
    for i in range(52):
        for j in range(52):out.writerow([i,j,*cost(i,j)])
print('verified 2704 ordered costs')
W,P,C,z,k=s.symbols('w p c z k')
B=lambda d: (24*(W+P+C)**2+8*d*(W+P+C)-16*d*d)/5
d=W+9*C
piece=4*P**2+8*P*W+4*(2*W+P)**2/5+24*P*C
assert s.expand(piece-B(d)-32*W*C-240*C**2)==0
x,y,m=s.symbols('x y m')
assert s.expand(8*(y+r*x)**2+16*r*y*m-8*(y+r*x+r*m)**2+32*x*m+16*m*m)==0
assert s.expand((16*d**2+4*B(d)).subs(P,1-W-C)-(96+32*d+16*d**2)/5)==0
assert Q(96+16+4,5*256)==Q(29,320)
print('WP envelope and size, 165 c^2 reserve, switch 29/320')
A=Q(41,5)+64*z
a=Q(16,5)-8*z
F=Q(16,5)+z-a*a/A
assert s.factor((Q(24,5)-F)*A-Q(584,25)-43*z)==0
assert Q(28,5)-Q(18,5)-5*Q(16,41)>0
assert (Q(18,5)-Q(2,3))**2 < Q(584,25)*Q(25,41)**2
assert 12-8*r>Q(2,3)
assert s.factor((a/A).subs(z,16*k/(1+4*k))-(16-576*k)/(41+5284*k))==0
assert all(16*u/(1+4*u)==v for u,v in [(Q(1,36),Q(2,5)),(Q(1,6),Q(8,5))])
print('cube cross term and positive discriminant reserve',Q(584,25)*Q(25,41)**2-(Q(18,5)-Q(2,3))**2)
print('exact interval on the union [1/36,1/6]')
# W and P on one axis system, nonuniform masses and signs.
law=[Q(0)]*52
for i in range(5):
    for j,e in enumerate((-1,1)):
        law[2*i+j]=Q(3,40)
        law[10+2*i+j]=Q(1,40)
law[0]+=Q(1,100);law[1]+=Q(1,100);law[2]-=Q(1,100);law[3]-=Q(1,100)
law[10]-=Q(2,100);law[11]-=Q(2,100);law[12]+=Q(2,100);law[13]+=Q(2,100)
assert sum(law)==1 and min(law)>=0
S,T=(s.expand(sum(law[i]*law[j]*cost(i,j)[k] for i,j in product(range(20),repeat=2)))/256 for k in range(2))
assert S==Q(21,1280) and T==Q(129,1280)
print('nonuniform saturator physical S, T',S,T)
print('global support half-width',Q(1,2**45))
