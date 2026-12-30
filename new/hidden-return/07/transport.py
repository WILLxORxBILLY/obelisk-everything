"""Exact finite certificates for balanced windows, recurrence and naming.
All signs in the window routines are ordinary -1,1 coordinates."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product,combinations
from recurrent import save
from pathlib import Path
import sys
sys.path.insert(0,str(Path('../06').resolve()))
from decide import simplex

def rank(rows):
    basis={}
    for x in rows:
        v=list(map(F,x))
        for i in range(len(v)):
            if not v[i]:continue
            a=v[i]
            if i not in basis:
                basis[i]=[t/a for t in v];break
            v=[t-a*s for t,s in zip(v,basis[i])]
    return len(basis)
def flat(W):
    # W is a positive law on lists of simultaneous sign vectors.
    assert W and all(p>0 for p in W.values()) and sum(W.values())==1
    head,tail=defaultdict(F),defaultdict(F)
    for w,p in W.items():head[w[:-1]]+=p;tail[w[1:]]+=p
    assert head==tail
    a,b=[rank([[1]+[x for col in u for x in col] for u in family]) for family in (head,W)]
    if a!=b:return a,b,None
    # A later value must be predicted by that name's OWN earlier columns.
    # Mixed rank alone allows a different probe to supply the next value.
    for j in range(len(next(iter(W))[0])):
        r=[rank([[1]+[col[j] for col in u] for u in family]) for family in (head,W)]
        if r[0]!=r[1]:return a,b,None
    succ={w[:-1]:w[1:] for w in W}
    assert len(succ)==len(W)==len(set(succ.values()))
    assert all(head[u]==head[v] for u,v in succ.items())
    return a,b,succ

def window(width,n,local,edge,stars,*,exact=False,budget=None):
    """Solve the outer LP at n sign vectors (n>=2), one public vertex.
    Input triples i,j,rho specify correlations. Every name has fair margins.
    For stars, allow every signed displacement. Returns a law or a dual.
    With exact=True search all possible flat supports at this depth by
    branching only on excluded sets of positive words. None then means no
    certificate at this depth, not an unrestricted rejection."""
    assert n>=2
    U=list(product((-1,1),repeat=width))
    words=list(product(U,repeat=n))
    M=[[1]*len(words)];b=[F(1)]
    def add(f,r):
        M.append([f(w) for w in words]);b.append(F(r))
    for u in product(U,repeat=n-1):add(lambda w:int(w[:-1]==u)-int(w[1:]==u),0)
    for i in range(width):add(lambda w:int(w[0][i]>0),F(1,2))
    for rows,offsets in ((local,[0]),(edge,[1]),(stars,range(-n+1,n))):
        for i,j,g in rows:
            for k in offsets:
                add(lambda w:int(w[max(-k,0)][i]==w[max(0,k)][j]),(1+F(g))/2)
    if exact:
        # A deficient relation on S is still deficient on any superset.
        # No flat witness can contain the offending support, so try excluding
        # each of its columns. A finite search, including degenerate faces.
        seen=set()
        def visit(J):
            if not J or J in seen:return None
            seen.add(J)
            w,_=simplex([[row[i] for i in J] for row in M],b)
            if w is None:return None
            W={words[J[i]]:p for i,p in w.items()}
            if (budget is None or len(W)<=budget) and flat(W)[2]:
                return W
            for k in w:
                found=visit(J[:k]+J[k+1:])
                if found:return found
        return visit(tuple(range(len(words)))),len(seen)
    assert budget is None
    w,y=simplex(M,b)
    if w is None:return None,y
    return {words[i]:p for i,p in w.items()},None

def aligned(a,b,k):
    """One cross-star correlation k and two marginal stay probabilities."""
    if abs(k)>min(a,b):return None
    assert 0<=a<=1 and 0<=b<=1
    # First mass |k| is locked. On the remainder use nested stay flags and
    # fair independent signs. Every selected pair is a period <=2 orbit.
    h=abs(k);out=defaultdict(F)
    for s in (-1,1):
        if h:out[((s,s if k>0 else -s),)*2]+=h/2
    cut=sorted({h,a,b,F(1)})
    for x,y in zip(cut,cut[1:]):
        for s,t in product((-1,1),repeat=2):
            out[((s,t),(s if x<a else -s,t if x<b else -t))]+=(y-x)/4
    for i in (0,1):
        for j in (0,1):
            assert sum(p*w[i][0]*w[j][1] for w,p in out.items())==k
        assert sum(p for w,p in out.items() if w[0][i]==w[1][i])==(a,b)[i]
        for j in (0,1):assert sum(p*w[i][j] for w,p in out.items())==0
    assert sum(out.values())==1 and all(out[w]==out[w[::-1]] for w in out)
    return out

def pair(m):
    x=y=(1,)
    while len(x)<m:x,y=x+y,x+tuple(-i for i in y)
    assert len(x)==m
    return x,y
def ring(m):
    W=defaultdict(F)
    for v in pair(m):
        for e in (-1,1):
            for r in range(m):
                W[tuple((e*v[(r+j)%m],) for j in range(m+1))]+=F(1,4*m)
    a,b,w=flat(W)
    assert a==b==m+1 and w
    assert all(sum(p*u[0][0]*u[j][0] for u,p in W.items())==int(j%m==0) for j in range(m+1))
    assert all(sum(p*u[j][0] for u,p in W.items())==0 for j in range(m+1))
    return dict(m=m,words=pair(m),profiles=len(w),rank=a)
def identify(n,labels,arrows,merges):
    """Least equivalence forced by candidate identifications and partial
    permutation letters. Put required inverse arrows in forward orientation."""
    g=list(range(n))
    edges=list(arrows)+[(j,('rev',a),i) for i,a,j in arrows]
    def union(i,j):
        a,b=g[i],g[j]
        if a!=b:g[:]=[a if v==b else v for v in g]
    for i,j in merges:union(i,j)
    while True:
        before=g[:];targets={}
        for i,a,j in edges:union(j,targets.setdefault((g[i],a),j))
        if before==g:break
    req={}
    for i,name,v in labels:
        if req.setdefault((g[i],name),v)!=v:return None
    return g
def port(n,b):
    # b distinct command classes, upstream U_i and endpoint E_i.
    records=[(i,'stage',int(i>=n)) for i in range(2*n)]+[(i,'code',i) for i in range(n)]
    moves=[(i,i%b,n+i) for i in range(n)]
    legal=0
    for i,j in combinations(range(n),2):
        ok=identify(2*n,records,moves,[(n+i,n+j)]) is not None
        assert ok==(i%b!=j%b)
        legal+=int(ok)
    merges=[(n+i,n+j) for i,j in combinations(range(n),2) if i//b==j//b]
    g=identify(2*n,records,moves,merges)
    assert g and len(set(g))==n+(n+b-1)//b
    return dict(n=n,commands=b,endpoint=[i//b for i in range(n)],allowed=legal,points=len(set(g)))

if __name__=='__main__':
    # Three-phase carousel. The columns are two successive singleton marks.
    # Combined rank is already 3, but the first mark alone still gains rank.
    U=((1,-1),(-1,-1),(-1,1))
    assert flat({(U[i],U[(i+1)%3]):F(1,3) for i in range(3)})==(3,3,None)
    assert flat({U[i:]+U[:i]:F(1,3) for i in range(3)})[2]
    # Fair sign, zero autocorrelation after one step. A 2-point wait
    # fixes or flips, and flatness at two dates would imply the same.
    audit=[]
    for n,k,ok in [(2,None,False),(3,2,False),(3,3,False),(3,4,True)]:
        W,nodes=window(1,n,[],[(0,0,0)],[],exact=True,budget=k)
        assert bool(W)==ok
        audit.append(dict(dates=n,budget=k,nodes=nodes,witness=list((W or {}).items())))
    save('flat',audit)
    out=[]
    for a,b,k in product([F(i,4) for i in range(5)],[F(i,4) for i in range(5)],[F(i,4) for i in range(-4,5)]):
        law=aligned(a,b,k)
        W,y=window(2,2,[],[(0,0,2*a-1),(1,1,2*b-1)],[(0,1,k)])
        assert (W is None)==(law is None)
        if W:flat(W)
        out.append([a,b,k,bool(W)])
    save('two',out)
    save('clocks',[ring(m) for m in (2,4,8,16,32)])
    save('ports',[port(n,b) for n in range(1,10) for b in range(1,n+1)])
    # Local pairwise tests with perfect anticorrelation form an impossible triangle.
    assert window(3,2,[(0,1,-1),(1,2,-1),(2,0,-1)],[],[])[0] is None
    print('225 two-name menus vs exact primal/dual LP, odd obstruction, 5 flat clocks, 45 inverse partitions')
