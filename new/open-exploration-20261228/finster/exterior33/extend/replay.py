"""Independent full six-coordinate exterior algebra and characteristic polynomials."""
from itertools import product,combinations
from flint import fmpz_mat as Mat
import json
from math import gcd
assert __debug__
def dot(x,y):return sum(a*b for a,b in zip(x,y,strict=True))
U=[[int(i==j)-int(j==5) for j in range(6)] for i in range(5)]
E=[list(v) for v in product([1,-1],repeat=6) if sum(v)==0]
P=list(combinations(U,2))
G=Mat([[dot(i,k)*dot(j,l)-dot(i,l)*dot(j,k) for i,j in P]for k,l in P])
T=[]
for s in E:
    Z=Mat([[dot(i,s)*a-dot(j,s)*b for a,b in zip(j,i)] for i,j in P])
    L=Mat([[Mat([i,j,k,l,s,[1]*6]).det() for i,j in P]for k,l in P])
    T.append((6*G-Z*Z.transpose(),L))
den=600000000000
def certify(tree,R):
    if len(tree)==5:
        i,j,k,L,H=tree
        mid=[(u<<max(0,k))+(v<<max(0,-k)) for u,v in zip(R[i],R[j])]
        mid=[v//gcd(*mid) for v in mid]
        return certify(L,[mid if l==i else x for l,x in enumerate(R)])+certify(H,[mid if l==j else x for l,x in enumerate(R)])
    tn,W=tree
    assert len(W)==20 and all(min(w)>=0 and sum(w)==10**8 for w in W)
    F=[300*c+192*d for a,b,c,d,e in W]
    aa=[f+42*b+128*e for f,(a,b,c,d,e) in zip(F,W)]
    neg=sum(516*c+192*d for a,b,c,d,e in W)
    pos=sum(84*a-108*d-172*e for a,b,c,d,e in W)
    th=min(6000*tn,-neg,-neg+pos)
    B=sum((f*m for f,(m,_) in zip(F,T)),Mat(10,10))
    D=sum((f*m for f,(_,m) in zip(F,T)),Mat(10,10))
    R=Mat(R)
    t=Mat([[1]+[0]*6])
    V=2*Mat([[int(i==j!=0) for i in range(7)] for j in range(7)])
    M=t.transpose()*t
    values=[]
    for h in (999,1000,1001):
        A=Mat([[1000]+[x*h for x in s] for s in E])
        diag=Mat([[int(i==j)*aa[j] for i in range(20)] for j in range(20)])
        # Double the polar at odd h to avoid rounding.
        p=2*A.transpose()*diag*A+th*(3*h*h-10**6)*(V-M)-2*den*(950001*M+V)
        forms=[R*p*R.transpose()]
        for d in (-1732051,1732051):
            forms.append(3*10**6*(h*h*B+(th*(3*h*h-10**6)-2*den)*G)+1000*h*d*D)
        values.append(forms)
    for l,m,h in zip(*values):
        for A in (l,4*m-l-h,h):
            if A.nrows()==6:assert min(A.entries())>0
            else:assert A==A.transpose() and min((-A).charpoly().coeffs())>0
    return 1
R=[[1]+[0]*6]+[[0]+[6*int(i<j)-j for i in range(6)] for j in range(1,6)]
with open('cover.json') as f:assert certify(json.load(f),R)==127
print('127 cones independently verified by full exterior determinants and characteristic polynomials')
