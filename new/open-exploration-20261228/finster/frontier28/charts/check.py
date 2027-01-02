from math import comb,lcm
from fractions import Fraction as F
from itertools import combinations_with_replacement
import sympy as sp
import json,sys
assert __debug__
x,y=sp.symbols('x y')
M=[sp.Matrix(v)/10**9 for v in json.load(open('blocks.json'))]
D=len(M[4].col(0))
L=[1,3,5]
assert [m.rows for m in M]==[D*2,D*3,D*2,D*2,D,D,D,D,D*3-2]
for m in M:
 assert m.is_symmetric() and all(m[:i,:i].det(method="domain-ge")>0 for i in range(1,m.rows+1))
f={1:1,3:F(3,5),5:F(1,2)}
r={i:2*i*f[i]**2 for i in L}
X={1:F(141422,100000),3:F(146970,100000),5:F(158114,100000)}
assert all(X[i]**2>=r[i] for i in L)
u=sp.Matrix([(x-1)**i for i in range(D)]);v=u.subs(x,y)
def blk(j,k,l):
 p=[i for i in L if (i>=j if j else i!=5)]
 if k not in p or l not in p:return sp.zeros(D)
 a=p.index(k)*D;b=p.index(l)*D
 return M[j][a:a+D,b:b+D]
def insert(k):
 P=sp.zeros(D*3-2,D)
 a=sum(D-(i!=3)for i in L if i<k)
 for j in range(int(k!=3),D):
    P[a+j-(k!=3),j]=1
 return P
def relations():
 for k,l in combinations_with_replacement(L,2):
  for h in range(max(0,k+l-5),min(k,l)+1):
   for m in range(h+1):
    yield k,l,h,m
def target(k,l,h,m):
 p=[F(h)-F(k*l,5)]+[sum((-1)**i*comb(m,i)*comb(h-m,j-i)for i in range(j+1))for j in range(1,5)]
 J=insert(k).T*M[8]*insert(l)
 for j in range(5):J+=p[j]*blk(j,k,l)
 if k==l==3:
    J+=p[1]*(h-2)*M[5]+p[2]*(h-2-F(1,3))*M[6]+p[1]*(int(h==3)-F(1,6)-F(h-2,2))*M[7]
 a,b=r[k],r[l];o=(h-2*m)*2*f[k]*f[l]
 H=b*x*x+a*y*y+2*o*x*y-a*b+o*o
 contact=k==l and (k==1 or (k==5 and m%2==0))
 K=F(47,50)*x*x*y*y-F(7,50)*(a-x*x)*(b-y*y)+(u.T*J*v)[0]
 K+=F(1,100000)*(((x-1)**2+(y-1)**2) if contact else 1)
 A=[H-K,-K]
 if contact:
    if o in (0,F(1,2)):
        base=F(17,40) if k==1 else F(67,150)
        lam=base+(K.diff(x,y)-base*H.diff(x,y)).subs({x:1,y:1})/(4*(a+o))*(x+y-2)
        A+=[lam*H-K,lam,1-lam]
        G=A[2]
    else:G=A[int(o==F(-3,2))]
    P=sp.Poly(G.subs({x:x+1,y:y+1}),x,y)
    assert all(P.coeff_monomial(w)==0 for w in [1,x,y])
    assert min(P.coeff_monomial(x*x),P.coeff_monomial(y*y))>abs(P.coeff_monomial(x*y))/2+sum(abs(c)*delta**(i+j-2)for (i,j),c in P.terms() if i+j>2)
    if len(A)>2:assert all(0<=lam.subs({x:1+t,y:1+t})<=1 for t in [delta,-delta])
 return A,contact
delta=F(1,262144)
def bern(p,X,Y):
 P=sp.Poly(p,x,y)
 assert max(P.degree_list())<D
 q={(i,j):F(c)*X**i*Y**j/(comb(D-1,i)*comb(D-1,j))for (i,j),c in P.terms()}
 return [[sum(c*comb(k,i)*comb(l,j)for (i,j),c in q.items()if i<=k and j<=l)for k in range(D)]for l in range(D)]
def halves(B):
 l,r=[],[]
 for row in zip(*B):
    a=list(row);b=[];c=[]
    while a:
        b.append(a[0]<<len(a));c.append(a[-1]<<len(a))
        a=[x+y for x,y in zip(a,a[1:])]
    l.append(b);r.append(c[::-1])
 return l,r
def split(B):return [w for v in halves(B)for w in halves(v)]
def check(q,write):
 k,l,h,m=q;T,ct=target(*q)
 X0,Y0=X[k],X[l]
 A=[]
 for p in T:
    B=bern(p,X0,Y0)
    d=lcm(*(c.denominator for row in B for c in row))
    A.append([[int(c*d)for c in row]for row in B])
 def rec(B,i=0,j=0,path=''):
    low=[min(map(min,b))for b in B];n=2**len(path)
    if any(u==3 and n<z*X[3] and (z+1)*X[3]<F(113*n,100)for u,z in ((k,i),(l,j))):s="outside"
    elif low[0]>=0:s='H'
    elif low[1]>=0:s='zero'
    elif len(B)==5 and min(low[2:])>=0:s='slope'
    elif ct and (1-delta)*n<=min(i*X0,j*Y0) and max((i+1)*X0,(j+1)*Y0)<=(1+delta)*n:s='local'
    else:
        if len(path)>22:raise ValueError((q,path,i*X0/n,j*Y0/n))
        return sum(rec(v,2*i+a%2,2*j+a//2,path+str(a)) for a,v in enumerate(zip(*(split(b)for b in B))))
    write(','.join(map(str,[k,l,h,m,path,s]))+'\n')
    return 1
 return rec(A)
if __name__=='__main__':
 with open('ledger.csv','w') as file:
    file.write('left,right,shared,disagree,path,method\n')
    for q in relations():print(q,check(q,file.write),flush=True)
