"""Independent rank and extremum controls, integer arithmetic and fractions only."""
from csv import DictReader
from itertools import product
from fractions import Fraction as F
from math import comb
if not __debug__:raise SystemExit("enable assertions")
def read(f):return list(DictReader(open(f+'.csv')))
def dot(r,v):return sum(x*y for x,y in zip(r,v))
for row in read('duals'):
    k=int(row['k']);t=F(5,8)**k
    x=[F(w) for w in ['1','3/8','-1/8']]
    h=[F(row[s]) for s in 'abc']
    idx=list(map(int,row['counts']))
    p=[F(row[s]) for s in ['p0','p2','plast']]
    d=lambda n:dot(h,[w**n for w in x])-t**n
    sign=1 if k<=2 else -1
    assert all((d(n)==0 if n in idx else d(n)*sign>0) for n in range(7))
    assert sign*h[0]>abs(h[1])*x[1]**7+abs(h[2])*abs(x[2])**7+t**7
    assert [dot(p,[a**n for n in idx]) for a in x+[t]]==[1,F(3,28),F(1,28),F(row['value'])]
def states(m):
    # Jordan-Wigner frame, low m bits X and high m bits Z.
    D=2**m
    def B(x,y):return (((x%D)&(y//D))^((x//D)&(y%D))).bit_count()%2
    A=[(1<<i)+D*((1<<i)-1+(s<<i)) for i,s in product(range(m),range(2))]+[D*(D-1)]
    assert all(B(x,y)==(x!=y) for x,y in product(A,repeat=2))
    # Partition by number of comparisons with the starting frame.
    W=[sum(B(x,y) for y in A)//2 for x in range(D*D)]
    assert set(A)=={x for x,v in enumerate(W) if v==m}
    rows={}
    for x in range(1,D*D):
        h=[0]*m
        for a in range(D*D):
            y=x^a if B(x,a) else x
            h[W[y]-1]+=1
        assert rows.setdefault(W[x],h)==h
    return [rows[i] for i in range(1,m+1)]
def rank(A):
    # Any full minor over this prime certifies at least that rank over Q.
    p=1000003
    a=[[v%p for v in u] for u in A]
    k=0
    for j in range(len(a[0])):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None:continue
        a[k],a[i]=a[i],a[k]
        c=pow(a[k][j],-1,p)
        for i in range(k+1,len(a)):
            t=a[i][j]*c%p
            a[i]=[(u-v*t)%p for u,v in zip(a[i],a[k])]
        k+=1
        if k==len(a):return k
    return k
ranks={(int(v['m']),int(v['r'])):int(v['rank']) for v in read('hierarchy')}
for m in range(2,5):
    D=1<<m
    P=states(m)
    T=[[0]*(m+1) for _ in range(m+1)]
    for j in range(m+1):
        if j:T[j][j-1]=2*D-2*(D>>j)
        if j<m:T[j][j+1]=(D>>j)-1
        T[j][j]=2*D-sum(T[j])
    for r in range(4):
        n=ranks[m,r]
        v=[0]*(m-1)+[1];u=[0]*m+[1]
        mat=[]
        for _ in range(n):
            # An observation is a fixed sequence of categories and J.
            # Scale each count row by positive denominator (2D)^N (D^2)^(rN).
            a,b,c=v[0],v[-1],sum(v[1:-1])
            row=[]
            for i in range(r+1):
                for j in (range(r-i+1) if m>2 else [r-i]):
                    row.extend(g*a**i*b**j*c**(r-i-j) for g in u)
            mat.append(row)
            v=[dot(v,q) for q in zip(*P)]
            u=[dot(u,q) for q in zip(*T)]
        assert rank(mat)==n
    print("PASS m",m,"full ranks through three visible histories from actual discrete actor counts",[ranks[m,r] for r in range(4)])
for row in read('regimes'):
    E,h,S,T,p=map(F,(row[k] for k in ['collision','mismatch','S','T','price']))
    assert h==(1-5*E)*F(5,4)
    silent=12*h/25
    assert 256*S==16*E+20*silent
    assert 256*T==80*E+64*silent+16*(1-E-silent)
    assert p==S+F(7,172)*T
print('PASS primal masses and infinite tail certificates, independent pair costs via disjoint edge counts')
