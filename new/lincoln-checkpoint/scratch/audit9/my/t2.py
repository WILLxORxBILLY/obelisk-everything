# visits: a visitor turns everything present. formula, 1 and 2 visitors, closure, my quadratic rule
import itertools, random
from fractions import Fraction as F
from base import *
def visit(w,z,b): return [w[s]+(w[s^z] if b[s][z] else 0) for s in range(len(w))]
rnd=random.Random(5)
def rank(vs):
    vs=list(vs); r=0
    while vs:
        p=vs.pop()
        if p:
            r+=1; l=p&-p; vs=[v^p if v&l else v for v in vs]
    return r
def rule(zs,r,b): # independent visitors: span elements with q=1, q(visitor)=1, polar form B
    out=set()
    for m in range(1,2**len(zs)):
        T=[z for i,z in enumerate(zs) if m>>i&1]; y=0
        for t in T: y^=t
        q=(len(T)+sum(b[u][v] for u,v in itertools.combinations(T,2)))%2
        if q: out.add(y)
    return frozenset(out)
def paths(zs,b): # all visitors: signed path sum in units (1/2)^L : unused silent 3, unused other 1, used silent -1, used other +1
    N=len(b); d=[0]*N; d[0]=1
    for z in zs: d=[(1 if b[z][y] else 3)*d[y]+(1 if b[z][y] else -1)*d[y^z] for y in range(N)]
    return d
for r in (1,2,3):
    N,b=tab(r); bad=0; n=0
    for _ in range(300):
        w=[rnd.randrange(5) for _ in range(N)]; z=rnd.randrange(1,N); d=D(w,b); e=D(visit(w,z,b),b)
        for y in range(N): n+=1; bad+= 2*e[y]!=2*d[y]+(-1 if b[z][y] else 1)*(d[y]-d[y^z])
    one=all(yes(visit([1]*N,z,b),b)=={z} for z in range(1,N))
    two=[(b[z][v],yes(visit(visit([1]*N,z,b),v,b),b)=={z,v},yes(visit(visit([1]*N,z,b),v,b),b)=={z,v,z^v}) for z in range(1,N) for v in range(1,N) if z!=v]
    print(r,'pairs: visit formula mismatches',bad,'of',n,'| one visitor exact:',one,'| two silent -> exactly the two:',all(x[1] for x in two if not x[0]),'| two other -> the two and the sum:',all(x[2] for x in two if x[0]))
    m=t=mp=0
    for _ in range(1500 if r<3 else 400):
        L=rnd.randint(1,2*r); zs=[rnd.randrange(1,N) for _ in range(L)]
        w=[1]*N
        for z in zs: w=visit(w,z,b)
        mp+= yes(w,b)!=frozenset(y for y,x in enumerate(paths(zs,b)) if x<0)
        if rank(zs)==L: t+=1; m+= yes(w,b)!=rule(zs,r,b)
    print('   independent visitors: remembered = {q=1 in their span}:',t,'histories,',m,'failures | path sum for any visitors: failures',mp)
# smallest non-closed example by number of visits, two pairs
N,b=tab(2)
def closed(Y): return all(not b[y][z] or y^z in Y for y in Y for z in Y)
for L in range(1,6):
    ex=None; tot=non=0
    it=itertools.product(range(1,N),repeat=L) if L<=4 else ([rnd.randrange(1,N) for _ in range(L)] for _ in range(20000))
    for zs in it:
        w=[1]*N
        for z in zs: w=visit(w,z,b)
        Y=yes(w,b); tot+=1
        if not closed(Y): non+=1; ex=ex or (zs,sorted(Y))
    print('two pairs,',L,'visits:',tot,'histories, not closed:',non,ex)
# three pairs, three visits
# one pair: exact reach
N,b=tab(1); seen=set(); fr={(1,)*4}
for L in range(9):
    for w in fr: seen.add(yes(w,b))
    fr={tuple(visit(w,z,b)) for w in fr for z in range(1,4)}
print('one pair, up to 8 visits, sets:',sorted(map(sorted,seen)))
