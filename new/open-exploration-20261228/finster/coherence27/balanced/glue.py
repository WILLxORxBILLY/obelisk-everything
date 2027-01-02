"""Independent exact Walsh transport, Clifford construction, and obstruction controls."""
import csv
from itertools import combinations,product
from math import comb,prod
from fractions import Fraction as Q
assert __debug__
def matching(V):
    if not V:
        yield {}
        return
    i,*rest=V
    for j in rest:
        for b in matching([k for k in rest if k!=j]):
            for s in [-1,1]:yield b|{i:(j,s),j:(i,-s)}
def law(n,i,j):
    for T in matching([k for k in range(n)if k not in [i,j]]):
        T[j]=(i,-1)
        yield T
def alpha(n,k):
    r=k//2
    return Q((-1)**(k-r)*comb((n-2)//2,r),comb(n-2,2*r))
def q(n,k):return k+1 if k%2 else n-k
with open('degrees.csv','w')as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['N','k','size','cross','parallel','centered','joint'])
    for n in range(2,65,2):
        for k in range(1,n):
            a=alpha(n,k)
            t=1+(q(n,k)-1)*a
            assert 1-a>=0 and ((t<0)==(n%4==2 and n>2 and k==n-1))
            w.writerow([n,k,q(n,k),a,t,1-a,int(n in (2,4,8))])
def test(n):
    count=0
    for i,j in combinations(range(n),2):
        T=list(law(n,i,j))
        A=[x for x in range(n) if x!=i]
        for k in range(1,n):
            for I in combinations(A,k):
                d={}
                for t in T:
                    J=tuple(sorted(t[x][0]for x in I))
                    d[J]=d.get(J,0)+prod(t[x][1]for x in I)
                expected=tuple(sorted(i if x==j else x for x in I))
                if (j in I)!=(k%2==1):
                    assert not any(d.values())
                else:
                    assert d.pop(expected)==len(T)*alpha(n,k) and not any(d.values())
                count+=1
    print('N',n,'exact transported Walsh rows',count)
for n in (2,4,6,8):test(n)
def square(x):return x.bit_count()&1
for d in (1,2,3):
    N=1<<d
    S=[(x,z)for x,z in product(range(N),repeat=2)if square(x&z)]
    def B(u,v):return square((u[0]&v[1])^(u[1]&v[0]))
    F=next(L for L in combinations(S,N-1) if all(B(u,v)for u,v in combinations(L,2)))
    def T(i,j):
        return next((k,(-1)**square(i&z)) for k,(x,z)in enumerate(F) if i^j==x)
    for i,j in combinations(range(N),2):
        assert T(i,j)==(T(j,i)[0],-T(j,i)[1])
        U={a:T(i,a)for a in range(N)if a!=i}
        V={a:T(j,a)for a in range(N)if a!=j}
        R={a:next((b,s*t)for b,(n,t) in V.items() if m==n) for a,(m,s)in U.items()}
        assert R in list(law(N,i,j))
    print('Clifford signed shifts',N,F)
# Finite N=6 direction classes and wedge classification
n=6
sides=list(product((-1,1),repeat=5))
pairs=list(combinations(range(6),2))
def incident(i):return [k for k in range(6)if k!=i]
S=[(i,dict(zip(incident(i),u)))for i in range(6) for u in sides]
for i,j in pairs:
    for x in range(6):
        if x in (i,j):continue
        for y in range(x+1,6):
            if y in (i,j):continue
            R={T[x][0] for T in law(6,i,j)}
            assert y in R and len(R)==3
            assert sum(T[x][0]==y for T in law(6,i,j))==4
for (i,X),(j,Y) in combinations(S,2):
    if i==j:continue
    T=[k for k in range(n)if k!=i and k!=j]
    d2=16-sum(X[z]*Y[z]for z in T)**2
    m=-X[j]*Y[i]
    dots=[]
    for t in law(n,i,j):
        dot=sum(X[z]*Y[k]*s for z,(k,s)in t.items())
        assert (dot-m)**2<=d2
        dots.append(dot)
    assert sum(dots)==len(dots)*m and d2 in [0,12,16]
    if d2:assert m+3>1
print(len(S)+2*len(pairs),'signed rays, all distinct-star sign comparisons checked')

# All Walsh transport operators are unchanged by conditioning on the Pfaffian.
for i,j in combinations(range(6),2):
    V=[x for x in range(6)if x not in (i,j)]
    T=list(law(6,i,j))
    def pf(t):
        P=[(x,t[x][0]) for x in V if x<t[x][0]]
        o=sum((list(y)for y in P),[])
        return (-1)**sum(u>v for u,v in combinations(o,2))*prod(t[x][1]for x,y in P)
    U=[t for t in T if pf(t)==1]
    assert len(U)==6
    for k in range(1,6):
        for I in combinations([x for x in range(6) if x!=i],k):
            d={}
            for t in T:
                J=tuple(sorted(t[x][0] for x in I))
                d[J]=d.get(J,0)+pf(t)*prod(t[x][1]for x in I)
            assert not any(d.values())
    for x in V:assert len({t[x] for t in U})==6
print('Six signed transports per pair suffice, all 465 Walsh rows unchanged')
