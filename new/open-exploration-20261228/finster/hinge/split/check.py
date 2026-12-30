"""Exact Pauli traces and principal minors over Q(sqrt(2)), report 52."""
import csv,itertools as it,sys
from fractions import Fraction as Q
from pathlib import Path
import numpy as np
if not __debug__:raise SystemExit('assertions required')
pairs=list(it.combinations(range(5),2))
U=np.eye(5,dtype=int)[:4]-np.eye(5,dtype=int)[4]
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);i=np.eye(2,dtype=int)
# Gaussian integer arrays are ordered (real,imaginary).
Y=np.array([[0,-1],[1,0]])
zero=np.zeros((4,4),dtype=np.int64)
k=np.kron
G=np.array([(k(X,i),zero),(zero,k(Y,i)),(k(Z,X),zero),(zero,k(Z,Y)),(k(Z,Z),zero)])
I=np.array([np.eye(4,dtype=int),zero])
def mm(A,B):
 a,b=A;c,d=B
 return np.array([a@c-b@d,a@d+b@c])
def L(v):
 return sum(a*g for a,g in zip(v,G))
def basis(s):
 H=[]
 for a,b in it.combinations(U*s,2):
    u=mm(L(a),L(b))-I
    H.append(np.array([-u[1],u[0]]))
 return H
def tr(A):
 return int(np.trace(A[0]))
def gram(X,Y,N):
 t=mm(X,Y);r=mm(Y,X)
 return (2*tr(t)+tr(mm(mm(N,X),mm(N,Y))),-tr(mm(N,t+r)))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(a,b):return (a[0]*b[0]+2*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def sign(a):
 x,y=a
 if y<0:return x>0 and x*x>2*y*y
 return x>0 or 2*y*y>x*x
def minors(G):
 out=[]
 D={(): (1,0)}
 for n in range(1,7):
    for cols in it.combinations(range(6),n):
        d=(0,0)
        for j,c in enumerate(cols):
            d=add(d,mul(mul(D[cols[:j]+cols[j+1:]],((-1)**(n-1-j),0)),G[n-1][c]))
        D[cols]=d
    d=D[tuple(range(n))]
    assert sign(d),d
    out.append(d)
 return out
H=basis(np.ones(5,dtype=int))
M=[[tr(mm(a,b))//4 for b in H] for a in H]
assert all(tr(mm(H[a],H[b]))==4*M[a][b] for a in range(6) for b in range(6))
assert all(not (mm(h,L([1]*5))-mm(L([1]*5),h)).any() for h in H)
S=np.array([s for s in it.product((1,-1),repeat=5) if np.prod(s)==1])
A=(S@S.T==1).astype(int)
assert np.all(A@A==4*np.eye(16)+6*np.ones((16,16))) and np.all(A.sum(1)==10)
systems=[]
for s in S:
 if sum(s)!=1:continue
 N=L((1-s)//2);J=L(1+s)
 assert (mm(N,N)==2*I).all() and (mm(J,J)==12*I).all()
 H2=[mm(mm(J,v),J) for v in basis(s)]
 systems.append((s,N,H2))
rows=['order,character,leading_minor,rational,rho']
for n in range(3):
 for h in it.combinations(range(5),n):
    # The normalizing factor of the Gram is 16*144=2304.
    mat=[[(-2304*4*M[a][b],0) for b in range(6)] for a in range(6)]
    for s,N,H2 in systems:
        eps=int(np.prod([s[j] for j in h]))
        T=[12*u+eps*v for u,v in zip(H,H2)]
        for a,b in it.product(range(6),repeat=2):
            mat[a][b]=add(mat[a][b],mul((5,0),gram(T[a],T[b],N)))
    assert mat==list(map(list,zip(*mat)))
    for j,(a,b) in enumerate(minors(mat)):
        rows.append(f'{n},{"".join(str(i+1) for i in h) or "0"},{j+1},{a},{b}')
data='\n'.join(rows)+'\n'
if '--write' in sys.argv:Path('walsh.csv').write_text(data)
assert data==Path('walsh.csv').read_text()
assert sum(int(u[0]==v[0]==-1 and u@v==1) for u in S for v in S)==48
print('16 commuting-split Walsh blocks, 96 exact positive leading minors, 48 directed low-low edges.')
# Elementary rational reserves
def q(s):return Q(str(s))
r=Q(155,100);R=Q(162,100);e=Q(1,10000)
assert r*r<200*Q(1,83) and R*R>200*Q(1,77)
assert 200*Q(1,83)>q(2.4) and 200*Q(1,77)<q(2.6)
assert R/(2*q(.77))<q(1.06) and 3*R/(8*q(1.58)*q(.77)**2)<q(.66)
assert (R+1)/(R-1)+(R-1)/(R+1)<5 and (r+1)/(r-1)+(r-1)/(r+1)<5
assert 1/(8*q(.77))<q(.17)
assert q(.14)*q(1.6)*5<q(.2)*q(2.4)**2
assert q(3.6)+q(.86)*(q(1.6)+e**2+2*R**2)<2*q(2.4)**2
assert (r+1)/(r-1)/(r-1-e)<q(8.5)
assert (r+1)/(r-1)+q(8.5)*e<q(4.7)
assert q(1.06)*2/(r-1)**2<q(7.1)
assert q(1.06)*q(.06)+q(5.7)*e<q(.07)
assert 4*q(1.06)**2/q(3.8)+2+q(.66)<4
assert 2*(1+q(4.7)**2)/q(3.8)+q(7.1)**2/8+q(8.5)<28
assert q(3.87)*(r+1-e-q(.01))*(r-1-e-q(.01))>2*q(.39)*q(2.6)**2
assert q(1.6)/((r-1-e)*(r-1-e-q(.01)))<q(5.6)
assert q(.8)*q(.3)-abs(q(.268)-q(.8)*q(.3)-q(.2)*q(.39)*q(.625))>q(.21)
assert q(.8)*q(.08)+q(.2)*q(.39)*4<q(.4)
assert q(.8)*2+q(.2)*(q(.2)+q(.39)*28)<4
assert 2*q(3.601)*q(2.88)+q(.86)*10<6*q(2.4)**2
assert q(1.87)**2-1<q(2.5)
assert q(2.5)*(1/q(2.299)+1/q(.299))<10
assert q(1.6)+q(.06)+q(.14)+q(.078)*2*e<2
assert q(.4)+2*(10+q(3.17))<27 and q(3.17)**2>10
assert q(.078)*27/2==q(1.053)
assert q(.16)**2*2+q(3.072)*q(.16)<q(.73)
assert q(1.053)**2<4*q(.75)*q(.37)
assert q(1.936)**2<Q(16,3)*q(.73)
print('Scalar enclosures for spectral ratios, block Schur loss, hinge weights and conditional errors passed.')

# Fixed order on the lower clipping hinge, using individual diagonal entries.
from fractions import Fraction
aa=[Fraction(5,2),Fraction(-1,2)]*2
bb=[Fraction(-1),Fraction(3)]*2
roots=[x*y for x,y in zip(aa,bb)]
pencil=[-x-2/y for x,y in zip(aa,bb)]
assert max(pencil)<0
assert (sum(roots)/4)==-2
price=Fraction(43,50)*sum(x*x for x in roots)/4-Fraction(18,25)*(sum(map(abs,roots))/4)**2
assert price-Fraction(7,50)*Fraction(15,4)==3*max(pencil)*min(pencil)==Fraction(1,4)
print('Lower hinge, fixed order: zero on T, exact 1/4 on -T')
