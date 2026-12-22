"""Independent exact finite checks for the focused review."""
from fractions import Fraction as F
from itertools import combinations, product
from math import factorial
import json

def rank(a):
    a=[list(row) for row in a]
    n=len(a); m=len(a[0]) if n else 0; r=0
    for j in range(m):
        k=next((k for k in range(r,n) if a[k][j]),None)
        if k is None: continue
        a[r],a[k]=a[k],a[r]
        d=a[r][j]; a[r]=[x/d for x in a[r]]
        for k in range(n):
            if k!=r and a[k][j]:
                d=a[k][j]
                a[k]=[x-d*y for x,y in zip(a[k],a[r])]
        r+=1
    return r

def data(n, edges):
    p=[F(t+1,sum(range(1,len(edges)+1))) for t in range(len(edges))]
    b=[]
    J=[[F(0) for _ in range(n)] for _ in range(n)]
    for (i,j),w in zip(edges,p):
        v=[0]*n; v[i]+=1; v[j]+=1; b.append(v)
        J[i][j]+=w/2; J[j][i]+=w/2
    q=[sum(row) for row in J]
    # Derivative of the normalized weights, summed directly at the detector.
    chi=[[sum(w*F(v[i],2)*(v[j]-2*q[j]) for w,v in zip(p,b))
          for j in range(n)] for i in range(n)]
    return p,b,J,q,chi

counts={"pair_distributions":0,"finite_probe_columns":0,"support_nullity":0,
        "parity_moments":0,"factorial_identifications":0}
for n in range(1,8):
    edges=list(combinations(range(n),2))+[(i,i) for i in range(n)]
    p,b,J,q,chi=data(n,edges)
    for i in range(n):
        for j in range(n):
            assert J[i][j] == chi[i][j]-(q[i] if i==j else 0)+2*q[i]*q[j]
    counts["pair_distributions"]+=1
    for j in range(n):
        a=F(2,3)
        weights=[w*a**v[j] for w,v in zip(p,b)]
        Z=sum(weights)
        qg=[sum(w*F(v[i],2) for w,v in zip(weights,b))/Z for i in range(n)]
        for i in range(n):
            recovered=(Z*qg[i]*(1/a if i==j else 1)-q[i])/(a-1)
            assert recovered==J[i][j]
        counts["finite_probe_columns"]+=1

# Every nonempty support on four labels, including loops. Remove inactive labels.
n=4
all_edges=list(combinations(range(n),2))+[(i,i) for i in range(n)]
for mask in range(1,1<<len(all_edges)):
    edges=[e for t,e in enumerate(all_edges) if mask>>t&1]
    p,b,J,q,chi=data(n,edges)
    active={i for edge in edges for i in edge}
    adj={i:set() for i in active}
    for i,j in edges: adj[i].add(j); adj[j].add(i)
    colors={}; bipartite_components=0
    for start in active:
        if start in colors: continue
        colors[start]=0; stack=[start]; bip=True
        while stack:
            v=stack.pop()
            for w in adj[v]:
                if w in colors:
                    if colors[w]==colors[v]: bip=False
                else: colors[w]=1-colors[v]; stack.append(w)
        bipartite_components+=bip
    assert rank(chi)==len(active)-1-bipartite_components
    counts["support_nullity"]+=1

# The parity family: moments through k-1 agree, one kth-order moment differs.
for k in range(2,6):
    rows=[]
    for s in product((-1,1),repeat=k):
        b=[int(s[a]==sign) for a in range(k) for sign in (-1,1)]
        parity=1
        for x in s: parity*=x
        rows.append((b,F(1,2**k)*(1+F(1,2)*parity),
                       F(1,2**k)*(1-F(1,2)*parity)))
    for degree in range(k):
        for coords in combinations(range(2*k),degree):
            def mon(v):
                ans=1
                for i in coords: ans*=v[i]
                return ans
            assert sum((p1-p2)*mon(v) for v,p1,p2 in rows)==0
            counts["parity_moments"]+=1
    coords=list(range(1,2*k,2))
    assert sum((p1-p2)*int(all(v[i] for i in coords)) for v,p1,p2 in rows)!=0

# Repeated landings, not just 0/1 incidence: k=3 on n=3.
support=[b for b in product(range(4),repeat=3) if sum(b)==3]
weights=[F(t+1,sum(range(1,len(support)+1))) for t in range(len(support))]
for alpha,palpha in zip(support,weights):
    def falling(x,a):
        z=1
        for t in range(a): z*=x-t
        return z
    numerator=F(0)
    for b,p in zip(support,weights):
        z=1
        for x,a in zip(b,alpha): z*=falling(x,a)
        numerator+=p*z
    denominator=1
    for a in alpha: denominator*=factorial(a)
    assert numerator/denominator==palpha
    counts["factorial_identifications"]+=1

print(json.dumps({"status":"PASS","arithmetic":"exact rational","checks":counts},indent=2))

