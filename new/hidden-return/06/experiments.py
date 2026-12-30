"""All atlas paths and independent finite controls, exact over Q."""
from pathlib import Path
from itertools import permutations,combinations,product
from fractions import Fraction as F
from math import prod,lcm
from collections import Counter
import json,sys
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path, matrices
def save(name,data):
    Path('data',name+'.json').write_text(json.dumps(data,default=str,sort_keys=True,separators=(',',':'))+'\n')

I=lambda n:matrices(n,lambda i:i)
paths={}
grid=[[F(1,2**max(0,r-(i-r)%4)) for i in range(4)] for r in range(4)]
for r in range(4):
    # Conditional on the first 64 grid sites of row r, group identical thresholds.
    cuts=sorted({F(),*grid[r]})
    w=[b-a for a,b in zip(cuts,cuts[1:])]
    Y=[[int(x<=grid[r][(r+j)%4]) for x in cuts[1:]] for j in range(5)]
    paths['clock/'+str(r)]=path(['≤'+str(q) for q in cuts[1:]],w,[I(len(w))]*4,Y,['W']*4,
      'Private diagnostic inside one unit of row '+str(r)+'. Bins give the upper endpoint of a fixed grid interval. W moves the column, leaving this coordinate fixed.')
save('elapsed',grid)
masks={}
for key in ('both','one'):
    atoms=[]
    for m,z,h in product((0,1),(-1,1),(-1,1)):
        a,b=(1,1) if m else (z,-z)
        e=h if key=='both' else (1 if m else -z)
        atoms.append([m,z,a,b,e])
    scores=[F(sum(s[k]*s[4] for s in atoms),8) for k in (2,3)]
    interior=F(sum(s[0]*(s[4]==1) for s in atoms),4)
    assert sum(scores)==2*interior-1
    assert scores==([0,0] if key=='both' else [0,1])
    masks[key]=dict(atoms=atoms,corr=scores,interior=interior)
    paths['mask/'+key]=path(list('abcdefgh'),[F(1,8)]*8,[I(8)]*2,
        [[int(r[q]>0) for r in atoms] for q in (2,3,4)],['hold']*2,
        'Analyst compares two alternative first probes with one later event on the same eight atoms. The three columns are private tests. No script reads all three.')
save('masks',masks)
checked=0
for P,L in product(range(1,11),repeat=2):
    for B in range(L+1):
        for i in range(3*L+2):
            r=i%L
            u=i if i<B else r+L*P*(B+1)
            assert (u==i or (i>=B and u>=B and u%L==r)) and u%P==r%P
            for j in range(3*L+2):
                s=(i+j)%L
                d=0 if j==0 else s+L*P-r
                assert (j==d==0 or j*d>0) and d%L==j%L and (u+d)%P==s%P
                checked+=1
print('positive delay representatives including transient dates:',checked)
patterns={}
for key,n in [('period',4),('exception',2),('conflict',2)]:
    mark=[1]+[0]*(n-1)
    Y=[mark]*9
    paths['lag/'+key]=path(list(map(str,range(n))),[F(1,n)]*n,[matrices(n,lambda i:(i+1)%n)]*8,Y,
        ['W']*8,'A uniform '+str(n)+'-cycle with one marked point. An identity read and undo leave the phase intact. The displayed bit marks the current phase.')
    same=[F(sum(a==mark[(i+j)%n] for i,a in enumerate(mark)),n) for j in range(9)]
    target=same if n==4 else [1,0]+([1] if key=='conflict' else [None])*7
    patterns[key]=dict(cycle=n,agree=same,require=target)
save('lags',patterns)
def rank(vectors):
    basis={}
    for v in vectors:
        v=list(map(F,v))
        for i in range(len(v)):
            x=v[i]
            if not x:continue
            if i not in basis:
                basis[i]=[z/x for z in v]
                break
            v=[y-x*z for y,z in zip(v,basis[i])]
    return len(basis)

E=list(combinations(range(5),2))
def member(P):
    C=[set(v) for v in zip(P,P[1:]+P[:1])]
    return tuple(1 if set(e) in C else -1 for e in E)
A=sorted({member(p) for p in permutations(range(5)) if sum(a>b for a,b in combinations(p,2))%2==0})
assert len(A)==6
U=A+[tuple(-x for x in row) for row in A]
assert all(sum(x*y for x,y in zip(a,b))==(10 if a==b else -2) for a,b in product(A,repeat=2))
V=[(1,)*12];ranks=[1]
for d in range(3):
    V=list(set(V+[tuple(a*b for a,b in zip(x,y)) for x in V for y in zip(*U)]))
    ranks.append(rank(V))
assert ranks==[1,6,11,12]
edges=[E.index(x) for x in [(0,1),(1,2),(2,3)]]
def signs(u,e):return [u[e]*(1 if a in E[e] else -1) for a in range(5)]
def triple(u,e):return Counter(tuple(signs(u,i)[a] for a in range(5) if a not in E[e]) for i in range(10))
for u in U:
    assert all(sum(signs(u,e)[j] for e in range(10))==0 for j in range(5))
    assert all(sum(prod(k)*n for k,n in triple(u,e).items())==-4*u[e] for e in range(10))
dist={}
for key,ids in [('even',U[:6]),('odd',U[6:]),('fresh',[])]:
    trip=[[triple(u,e) for e in edges] for u in ids]
    if key=='fresh':
        trip=[[sum((triple(u,e) for u in A),Counter()) for e in edges]]
    hist={}
    for y in product((-1,1),repeat=9):
        hist[y]=F(sum(prod(row[i][y[i*3:3*i+3]] for i in range(3)) for row in trip),len(trip)*(10 if ids else 60)**3)
    moment=sum(prod(y)*p for y,p in hist.items())
    assert sum(hist.values())==1 and moment==dict(even=-F(16,375),odd=F(16,375),fresh=0)[key]
    prefix=[sum(p for y,p in hist.items() if all(a==1 for a in y[:j])) for j in range(10)]
    M=[[[1,0],[1-b/a,b/a]] for a,b in zip(prefix,prefix[1:])]
    paths['orbit/'+key]=path(['miss','all +'],[F(),F(1)],M,[[0,1]]*10,
        ['s'+str(a) for e in edges for a in range(5) if a not in E[e]],
        'Exact prefix event in the 512-transcript law. The bit records whether all signs so far were positive. The two-state forecast is a projection of prepared tables.')
    dist[key]=dict(mean=moment,prefix=prefix,law=list(hist.values()))
assert dist['even']['prefix'][:9]==dist['odd']['prefix'][:9]
for j in range(10):
    def pref(k):
        d=dist[k]['law'];n=2**(9-j)
        return [sum(d[i:i+n]) for i in range(0,512,n)]
    assert sum(abs(x-y) for x,y in zip(pref('even'),pref('odd')))/2==(0 if j<9 else F(16,375))
save('designs',dict(ranks=ranks,edges=E,designs=U,detector=edges,groups=dist))
par={}
for n in [10,11,12]:
    tab={}
    for parity in (1,-1):
        words=[a for a in product((1,-1),repeat=n) if prod(a)==parity]
        # Delete any one slot. The remaining (N-1) signs run through the cube once.
        for i in range(n):assert len({a[:i]+a[i+1:] for a in words})==len(words)==2**(n-1)
        tab[parity]=[F(sum(prod(x[:j]) for x in words),len(words)) for j in range(n+1)]
        # Exact projected running parity chain. Initial signs are drawn together.
        z=int(parity>0)
        M=[[[F(1,2)]*2]*2]*(n-1)+[[[1-z,z]]*2]
        key=str(n)+('p' if z else 'm')
        paths['batch/'+key]=path(['minus','plus'],[F(),F(1)],M,[[0,1]]*(n+1),['read']*n,
           'Running product of signs at address zero. This projection of the prepared parity batch is Markov with a supplied step index. The last sign is forced.')
    assert tab[1][:-1]==tab[-1][:-1]
    par[n]=dict(means=tab,strings=2**(n-1))
save('parity',par)
save('paths',paths)
print(len(paths),'new paths,',sum(len(z['f']) for z in paths.values()),'ticks; Gram, ranks, all 512 leaves per family, parity deletions checked')
