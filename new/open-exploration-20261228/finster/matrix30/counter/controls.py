"""Boundary, actual iid and inconsistent-moment controls, exact rationals."""
from fractions import Fraction as F
from itertools import product
def sq(x): return x*x
def avg(xs): return sum(xs,F(0))/len(xs)
def B(x): return F('1.06')+2*x+F('.14')*x*x
def price(X,Y):
    radii=[abs(x*y) for x,y in zip(X,Y)]
    M=avg(radii)
    V=avg([sq(l-M) for l in radii])
    return F('.86')*V+F('.14')*M*M
A=list(map(F,['2.6','2.4','-.1','-.9']))
atoms=[A,A[2:]+A[:2]]
J=avg([price(X,Y) for X,Y in product(atoms,repeat=2)])
W=F(13,4)
S=avg([sq(F('.1')),sq(F('.4'))])
d=F('.04')
u=F('.25')
b=F('-.225')
assert 50*u*u>S and u*b<0 # both signs after reversing b
gap=J-F('.94')-B(W-2+d)-F('.93')*u*u-W*2*S/25
assert gap>0
print('Two split shapes | iid price, diagonal surplus after reserve:',J,gap)
assert F(9,16)**2>F(1,5)
print('Tilted collision from one 9/16 carrier atom alone:',F(9,16)**2)
# A marginal envelope can falsely claim a saving in the same-plane test.
h,x=F('.1'),F('.004')
# Feasible split magnitudes at r^2=11/9. Check sqrt(11/9)-1 >= sqrt(2/225).
assert F(11,9)-1-F(2,225)>0 and sq(F(11,9)-1-F(2,225))>=4*F(2,225)
k=F('.45')
t=1-F('.2325')*(1-h)
beta=F('.4872')
assert (2*k+t)**2 < t*t+F('2.4234')*(1-h*h)
assert k*x<beta*h*h
g=F('.5')-F('.36')*h+F('.07')*x
# Even paying full rank-one quartic, ignore the simultaneous contact test.
false=2*x*(F('.86')+F('.07')*x-k-g)
C=F('.86')-F('.04')-F('.26334')*x
det=C*C-g*g
schur=det-beta*C-beta*g*h
assert false<0 and schur>0
print('Separate loss, joint Schur slack:',false,schur)
# The two unrestricted equality constructions, by their exact cosine rows.
def balanced(a,c):
    q=a-1
    H=abs(1+a*c)
    return F('.14')*q*q+max(0,H*H-q*q)
for a,row in [(2,[1,-1]+8*[0]), (F(5,2),[1]+10*[F(1,5)]+5*[F(-3,5)])]:
    L=avg([balanced(a,c) for c in row])
    assert L==F('.94')
    print('Signed row length, actual iid price:',len(row),L)
assert (F('.14')+F(4,6))<F('.94')
print('Six-label virtual floor (not an iid price):',F('.14')+F(4,6))

# Ten distinct sign planes. Balance mean and keep strictly positive splitting.
levels=[F(1,10000),F(3),F(4000)]
eps=F(1,100000)
for x in levels: assert 1+x-eps**2>(1+eps)**2
total=F(36)
for i,j,q,t in [(0,1,F('.018'),F('.37')),(1,2,F(110),F('.45')),(0,2,F('.64'),F('.002'))]:
    assert q*q>=levels[i]*levels[j]
    assert B(q)**2<t*t*B(levels[i])*B(levels[j])
    total+=(32 if j-i==2 else 16)*t
assert total<50
print('Ten equal tilted labels, center norm squared below:',total/100)
assert F(5)**2*F('.1484')<4<sq(F(21,4))*F('.1484')
