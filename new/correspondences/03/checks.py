"""Small complete censuses using rational arithmetic and independent enumerators."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panel import tree,reduce_basis,wedge,best,future,schedule
from fractions import Fraction as F
from itertools import product,combinations
from collections import Counter
from math import comb
assert __debug__
def dot(x,y):return sum(i*j for i,j in zip(x,y))
def W(u,v,i,j):return u[i]*v[j]-u[j]*v[i]
def subs(E):
    for m in range(1<<len(E)):yield [e for i,e in enumerate(E) if m>>i&1]
def count(n,E):
    a=list(range(n))
    for i,j in E:
        s,t=a[i],a[j]
        a=[s if r==t else r for r in a]
    return len(set(a))
def rank(B):return len(reduce_basis(B))
cases=0
for n in range(2,6):
    E=list(combinations(range(n),2))
    for s in range(1,1<<n):
        u=[(i+1)*((s>>i)&1) for i in range(n)]
        for A in subs(E):
            r=rank([wedge(u,*e) for e in A])
            active=[(i,j) for i,j in A if u[i] and u[j]]
            out={j for i,j in A if u[i] and not u[j]}|{i for i,j in A if u[j] and not u[i]}
            assert r==n-count(n,active)+len(out)
            assert (tree(u,{e:1 for e in A}) is not None)==(r==n-1)
            cases+=1
print('retained support and graph combinations',cases)
for s in range(1,16):
    u=[(i+1)*(s>>i&1) for i in range(4)]
    E=list(combinations(range(4),2))
    cost={e:1+(s*i+j)%7 for j,e in enumerate(E) for i in [sum(e)]}
    rows={e:wedge(u,*e) for e in E}
    menu=[(str(e),cost[e],[rows[e]]) for e in E]
    optimum=best(list(rows.values()),menu)
    brute=min(sum(cost[e] for e in A) for A in subs(E) if rank([rows[e] for e in A])==3)
    assert optimum[0]==tree(u,cost)[0]==brute
print('weighted graph optimum vs span search vs exhaustive',15,'continuation panel',schedule())
def adaptive(u,v):
    n=len(u);a=[W(u,v,0,j) for j in range(n)]
    b=max(range(1,n),key=lambda i:abs(a[i]))
    if not a[b]:return [0]*comb(n,2)
    c=[W(u,v,b,j) for j in range(n)]
    return [F(a[i]*c[j]-a[j]*c[i],a[b]) for i,j in combinations(range(n),2)]
nz=[p for p in product([-1,0,1],repeat=2) if any(p)]
for rows in product(nz,repeat=4):
    u,v=zip(*rows)
    w=[W(u,v,i,j) for i,j in combinations(range(4),2)]
    assert adaptive(u,v)==w
    assert dot(u,u)*dot(v,v)-dot(u,v)**2==dot(w,w)
    S=lambda i,j:u[i]*v[j]+v[i]*u[j]
    a,b=max(combinations(range(4),2),key=lambda z:abs(W(u,v,*z)))
    for i,j in combinations(range(4),2):
        assert W(u,v,a,b)*W(u,v,i,j)==S(a,j)*S(b,i)-S(a,i)*S(b,j)
print('adaptive two-star, norm and PairFold products',len(nz)**4)
def connected(n,E):return count(n,E)==1
def cycleClasses(n,E):
    # Enumerate simple cycles as connected 2-regular edge subsets.
    sets=[{e} for e in E];odd=set()
    for A in subs(E):
        D=Counter(i for e in A for i in e)
        if not D or set(D.values())!={2} or count(n,A)!=n-len(D)+1:continue
        x=set(A)
        if len(A)%2:odd.update(x)
        sets=[s for s in sets if not s&x]+[set.union(*(s for s in sets if s&x))]
    return sum(not s&odd for s in sets)
def solutions(n,E):
    # Use distinct primes as v_i/u_i. Test all root choices by actual reconstruction.
    v=[2,3,5,7,11][:n];total=0
    for I in subs(E):
        u=[None]*n;u[0]=F(1)
        for k in range(n):
            for i,j in E:
                r=-F(v[i],v[j]) if (i,j) in I else F(1)
                if u[i] is not None and u[j] is None:u[j]=u[i]/r
                if u[j] is not None and u[i] is None:u[i]=u[j]*r
        if all(u[i]/u[j]==(-F(v[i],v[j]) if (i,j) in I else F(1)) for i,j in E):
            assert all(W(u,[p/x for p,x in zip(v,u)],i,j)==v[j]-v[i] for i,j in E)
            total+=1
    return total
for n in range(2,6):
    C=Counter()
    for E in subs(list(combinations(range(n),2))):
        if not connected(n,E):continue
        b=cycleClasses(n,E)
        if n<5:assert solutions(n,E)==2**b
        D=[(i,n+j) for a,c in E for i,j in [(a,c),(c,a)]]
        rr=count(2*n,D)
        C[rr,b==0]+=1
    print('connected graphs',n,'by cover components and generic uniqueness',sorted(C.items()))
for E in [[(0,1),(1,2),(0,2),(2,3),(3,4)],[(0,1),(1,2),(0,2),(2,3),(3,4),(2,4)]]:
    assert solutions(5,E)==2**cycleClasses(5,E)
# Independent state and fibre control, no floating point.
states=list(product((-1,1),repeat=6))
rot=lambda s:s[:1]+s[2:]+s[1:2]
for name,cols in [('roll',[1,5]),('group',[0,1,2]),('panel',range(6)),('repeat',range(6))]:
    read=lambda s:tuple(s[i] for i in cols)
    pairs={(read(s),read(rot(s))) for s in states}
    print(name,'states',len(set(map(read,states))),'transition pairs',len(pairs))
for s in states:
    t=s;ans=[]
    for _ in range(5):ans.append(t[1]);t=rot(t)
    assert t==s and tuple(ans)==s[1:]
print('all 64 reachable and separated over five reads')
from panel import certify
import json
n=6
u=(1,0,0,0,0,0)
M=tuple(tuple(int(j==(0 if i==0 else i%5+1)) for j in range(n)) for i in range(n))
N=tuple(zip(*M))
edges=list(combinations(range(n),2))
target=[u,wedge(u,0,1)]
def plan(edges):
    return certify(target,[M,N],[(f'{i}-{j}',1,[wedge(u,i,j)]) for i,j in edges],[u])
good=plan(edges)
bad=plan([e for e in edges if e!=(0,3)])
def act(A,v):return tuple(dot(r,v) for r in A)
assert good['cost']==5 and bad['separating_context'][3]!=0
for v in states:
    z=act(good['decoder'],act(good['measure'],v))
    assert act(good['output'],z)==v[:2]
    for i in range(5):
        assert act(good['update'][1],act(good['update'][0],z))==z
        z=act(good['update'][0],z)
        v=rot(v)
        assert act(good['output'],z)==v[:2]
def integer(x):
    assert x.denominator==1
    return int(x)
doc=json.dumps(dict(full=good,missing03=bad),indent=2,default=integer)+'\n'
if '--write' in sys.argv:Path('certificate.json').write_text(doc)
assert Path('certificate.json').read_text()==doc
print('verified decoder, output, both reduced actions and a separating context')
