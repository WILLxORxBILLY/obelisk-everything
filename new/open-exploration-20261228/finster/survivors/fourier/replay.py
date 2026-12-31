"""Real Clifford words, exact trace extraction and a rational doubled form."""
from fractions import Fraction as R
from itertools import combinations,product
import csv
if not __debug__:raise RuntimeError
def mul(x,y):
    a={}
    for i,b in x.items():
        for j,c in y.items():
            n=sum((j&((1<<h)-1)).bit_count() for h in range(5)if i>>h&1)
            a[i^j]=a.get(i^j,0)+(-1)**n*b*c
    return {i:v for i,v in a.items()if v}
# Both bivectors carry i. The five-generator product is minus the identity.
def t(*x):
    a={0:1}
    for u in x:a=mul(a,u)
    return a.get(31,0)-a.get(0,0)
def vec(s):return {1<<j:v for j,v in enumerate(s)}
def axes(s):
    v=[{1<<j:s[j],16:-s[4]} for j in range(4)]
    return [{k:a for k,a in mul(x,y).items()if k}for x,y in combinations(v,2)]
def check(A):
    for i in range(12):
        x=A[i][i];assert x>=0
        if not x:
            assert all(v==0 for v in A[i][i:])
        else:
            for j in range(i+1,12):
                y=A[i][j]/x
                for k in range(j,12):
                    A[j][k]-=y*A[i][k]
    return sum(A[i][i]==0 for i in range(12))
s=(1,)*5;X=vec(s);e=axes(s)
near=[a for a in product((1,-1),repeat=5) if a.count(-1)==2]
F={a:axes(a) for a in near}
def pair(i,j):
    u,v=e[i],e[j];l=t(u,v);d=R(t(u,v,X),2)
    M=N=0;B=[]
    for a in near:
        y=vec(a);w=F[a][j]
        M+=l+R(t(u,y,v,y),2)
        N+=R(t(u,v,y)+t(u,y,v),2)
        B.append((2*t(u,w)+t(u,w,X,y),t(u,w,X)+t(u,w,y)))
    # determinant coefficient -2.1 + 5*.9
    return l,d,M,N,B
data={(i,j):pair(i,j)for j in range(6)for i in range(j+1)}
modes=['noise']+['c'+''.join(map(str,a)) for k in range(3)for a in combinations(range(5),k)]
with open('blocks.csv')as f:
    it=csv.reader(f);next(it)
    for name in modes:
        H=[[R(0)]*12 for j in range(12)]
        for i in range(6):
            for j in range(i,6):
                l,d,M,N,B=data[i,j]
                if name=='noise':
                    x=R('1.72')*R('3.5')*l
                    y=R('3.44')*d
                else:
                    x=R('13.02')*l
                    y=R('10.32')*d
                    for a,(b,c)in zip(near,B,strict=True):
                        sg=(-1)**sum(a[int(k)]<0 for k in name[1:])
                        M+=sg*b;N+=sg*c
                x+=R('2.4')*7*l+R('.9')*M
                y+=-R('9.6')*d+R('.9')*N
                mode,r,h,p,q=next(it)
                assert (mode,int(r),int(h),R(p),R(q))==(name,i,j,x,y)
                x-=R('6.24')*l
                for a,b in [(i,j),(j,i)]:
                    H[a][b]=x;H[6+a][6+b]=2*x
                    H[a][b+6]=H[a+6][b]=2*y
        n=check(H)
        assert (n>0)==(len(name)==3)
        print(name,n,'zero pivots')
    assert next(it,None) is None
u=R(1,64)
assert 56*u+249*u*u<1
assert (10-3-281*u*u)*(R('6.24')-1-2)>(281*u)**2
print('All 357 entries and the error budget passed.')
