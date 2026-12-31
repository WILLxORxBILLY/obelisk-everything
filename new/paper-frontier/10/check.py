"""Checks independent of the component generators. Run from this directory."""
import sys,json,math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
import sympy as S
from panel import tensor
from itertools import permutations
assert __debug__

# Genuine row identities and substitutions, re-derived in the common bank.
for F0 in (E,U):
    assert all(same(F0,x,x)==dual(x)for x in range(256))
    for x,y in product(E,repeat=2):
        assert echo(F0,x,y)==(x*hit(dual(x),y))^(dual(x)*hit(x,y))^same(F0,x,y)
    for x,y in product(range(256),repeat=2):
        assert product_word(F0,x,product_word(F0,x,y))==product_word(F0,x,y)
assert [echo(F0,16,32)for F0 in (E,U)]==[97,109]
assert [hit(64,echo(F0,16,32))for F0 in (E,U)]==[0,1]
assert echo(U,16,32,E)==97 and echo(U,16,32,U.copy())==109
assert all(sum(hit(v,w)for v,w in combinations(f,2))==k for f,k in [(E,12),(U,20)])
print('echo 97/109, mixed return 97, copy 109, both full 256² reuse tables')

# Rank controls over exact rational matrices.
for m in range(2,11):
    for start in [1,2,7,40,101]:
        k=m//2
        pool=[(t,i)for t in range(start,start+2*k)for i in range((m+1)//2)]
        R=S.Matrix(rows(m,pool))
        for s in [0,1]:
            A=R[[i for i,(t,j)in enumerate(pool)if t%2==s],:]
            assert A.to_DM().rank()==sum((a+b)%2==s for a,b in cells(m))
            # wedge map, nonzero anchor on both sides
            def col(j):return [int(b==j)-int(a==j)for a,b in cells(m)]
            assert (A*S.Matrix([col(j)for j in range(m)]).T).to_DM().rank()==m-2+s
print('90 aged ranks and 90 dense-anchor ranks over Q')

# Check winning late panels from actual nonnegative mass transport.
P=json.loads(Path('panel.json').read_text())
Z=set(P['frames'])|set(w for w,_ in P['bad'])
for p,D in enumerate(P['late']):
    panel=D['basis']['panel']
    sig=[]
    for id in sorted(Z):
        M=tensor(6,id)
        v=[]
        for u,t,i in panel:
            T=[[0]*7 for _ in range(7)]
            for a,b in cells(6):
                bit=M[u][a]>>b&1
                T[a][b+1-bit]+=1
                T[a+1][b+bit]+=1
            assert sum(map(sum,T))==30
            v.append(int(trace(T,t)[t][i]*4**13))
        sig.append(v)
    gap=min(max(abs(a-b)for a,b in zip(r,s))for r,s in combinations(sig,2))
    assert gap==D['basis']['gap']
    print('actual positive winner',p,len(sig),F(gap,P['den']))
# Gram matrix of the four projected vectors before normalization.
Q=S.eye(4)-S.ones(4)/4
assert Q*Q==Q and Q.rank()==3 and all(Q[i,i]==S.Rational(3,4) for i in range(4))
# Only XOR and its complement.
ok=[a for a in product([0,1],repeat=4) if all(a[i]!=a[i^j]for i in range(4)for j in [1,2])]
assert ok==[(0,1,1,0),(1,0,0,1)]
# Five-start lower bound using H² <= chi².
M=numerators(6,13)
assert M[8][1]==[11159,11159,12439,12439] and M[9][1]==[56151,55255,56151,55255]
for t in (9,11,13):
    for a,b,c,d in M[t]:
        assert 180*(a-b)**2 < a*(6*4**t-a)
print('two encoders, tetrahedral projection, five-start separation')
# Two-sector leakage identity, including boundary cases, with integer weights.
for u in range(11):
    for a,b in product(range(11),repeat=2):
        f=(math.sqrt(a*b)+math.sqrt((10-a)*(10-b)))/10
        kept=sum(((u*math.sqrt(i)+(10-u)*math.sqrt(j))**2)/1000 for i,j in [(a,b),(10-a,10-b)])
        assert abs(1-kept-2*u*(10-u)/100*(1-f))<1e-12
print('1331 matched apparatus checks')
