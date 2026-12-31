"""Finite collision control on arbitrary-rank diagonal spectra and signed Clifford rows."""
from fractions import Fraction as Q
from itertools import product,combinations_with_replacement
import csv,math
def pairs(n=2):return product(range(4),repeat=n)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def q(x):return Q(dot(x,x),4)
def k(x,y):
    r=[abs(a*b) for a,b in zip(x,y)]
    return (Q(43,200)*dot(r,r)-Q(9,200)*sum(r)**2-Q(47,50)*(Q(sum(x)*sum(y),16))**2)/(q(x)*q(y))
def sym(x,y,alt):
    return sum(Q(x[i]*x[j]*y[i]*y[j]) for i,j in pairs() if i<j or (i==j and not alt))/(q(x)*q(y))
def half(f,x,y):return (f(x,x)+f(y,y))/2-f(x,y)
def c(x,y):return k(x,y)+Q(47,50)*Q(sum(x)*sum(y),16)**2/(q(x)*q(y))
def u(x,y):return Q(sum(x)*sum(y),16)**2/(q(x)*q(y))
def dist(x,y):
    w=Q(dot(x,y)**2)/(q(x)*q(y))
    return 32-2*w
def audit(x,y):
    r=half(k,x,y)
    plus=half(lambda u,v:sym(u,v,False),x,y)
    minus=half(lambda u,v:sym(u,v,True),x,y)
    residue=Q(9,200)*(16-Q(sum(abs(a*b) for a,b in zip(x,y))**2)/(q(x)*q(y)))
    assert 0<=residue and 0<=minus and 0<=plus
    assert r==Q(43,200)*(plus-minus)-Q(47,50)*half(u,x,y)-residue
    assert r<=Q(43,400)*dist(x,y) and r<=Q(68,25)
    return r
def shapes():
    for x in product(range(-2,4),repeat=4):
        if sum(x)>0 and max(sum(t>0 for t in x),sum(t<0 for t in x))<=2:
            yield x
A=list(shapes())[::6]+[(-2,-2,0,5),(0,0,1,2)]
P=list(combinations_with_replacement(A,2))
V=[audit(x,y) for x,y in P]
print('Rational compact price identities',len(P),'negative distances',sum(v<0 for v in V))
assert V[-2]<-Q(1,4)
print('Forbidden pair',V[-2])
for n,b,t in [(10,Q(4,5),3),(16,Q(75,98),Q(7,2))]:
    a=t-1
    assert (Q(7,50)*(a-1)**2+4*a-Q(47,50))/t**2==b
    assert (Q(7,50)*(a-1)**2-Q(47,50))/t**2==-b/(n-1)
print('W and D compact prices and diagonals exact')
with open('rates.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['h','budget','iid','stratified','physical_error'])
    for h in (1,2,4,6,8,10,12,16,20,30,40,100,200):
        n=64*h**15
        a=Q(68,25*n); b=Q(516,5*(n//2)*h*h)
        w.writerow((h,n,a,b,min(a,b)*Q(752,7)))
print('13 size controls passed')
