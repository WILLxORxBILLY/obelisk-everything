"""Certified bounds from arbitrary compatible triples. Assumes the usual n-cell label basis."""
from derive import B,rank,incidence,constraints,kernel,matrix,fold,bits,zero,count
from itertools import combinations,permutations
from functools import lru_cache
from derive import span
from math import comb
from pathlib import Path
import json,argparse

def line(x,y):return tuple(sorted((x,y,x^y)))
def match(adj):
    n=len(adj);right=[None]*n
    def find(i,seen):
        for j in sorted(adj[i]):
            if j in seen:continue
            seen.add(j)
            if right[j] is None or find(right[j],seen):
                right[j]=i;return True
        return False
    for i in range(n):find(i,set())
    return [(i,j) for j,i in enumerate(right) if i is not None]
def support(x):return sum(1<<(j//2) for j in set(i-(i%2) for i in bits(x)))
def profiles(s):
    V=[0]
    for i in bits(s):V+=[x^(k<<(2*i)) for x in V for k in (1,2,3)]
    return V[1:]
def sector(M,n):
    # Lists are checked by counts when the required family cannot fit.
    size=len(M)
    def complete(s):
        a=4**count(s)
        if (a-1)*(a//2-2)//6>size:return False
        return all(B(x,y) or line(x,y) in M for x,y in combinations(profiles(s),2))
    best=(n,0,(1<<n)-1)
    for s in range(1,1<<n):
        k=count(s)
        if k==1 and not any(complete(s|(1<<i)) for i in range(n) if not s>>i&1):continue
        if k>1 and not complete(s):continue
        r=((1<<n)-1)^s
        while True:
            b=2*k+count(r)
            if b>best[0] and (4**k-1)*(4**count(r)-1)<=size:
                if not r or all(line(x,y) in M for x in profiles(s) for y in profiles(r)):
                    best=(b,s,r)
            if not r:break
            r=(r-1)&~s
    return best
def floor(M,r,limit):
    _,_,deps=incidence(M)
    if not deps:return True,0
    eq=constraints(M,range(1<<r),deps)
    G=list(kernel(eq,r*(r-1)//2));d=len(G)
    work=0
    for k in range(1,min(d,r//2)+1):
        for v in combinations(G,k):
            if work>=limit:return None,work
            work+=1
            if rank(matrix(fold(v),r))==r:return True,work
    return False,work
@lru_cache(None)
def words():
    # Orbit of the two associative word templates certified in Menus.lean.
    src=Path(__file__).with_name('Menus.lean').read_text().splitlines()
    templates=[json.loads(next(l for l in src if l.startswith('def '+name+' ')).split(':=')[1]) for name in ['grid','extra']]
    masks=set()
    for a,b in permutations(range(1,16),2):
        if not B(a,b):continue
        for c,d in permutations([x for x in range(1,16) if not B(a,x) and not B(b,x)],2):
            if not B(c,d):continue
            vals=[fold((a,b,c,d)[i] for i in bits(x)) for x in range(16)]
            for temp in templates:
                masks.add(frozenset(line(vals[x],vals[y]) for x,y,z in temp))
    assert len(masks)==40
    return masks

def lift_extra(M,r,limit):
    labels,rows,deps=incidence(M)
    U=list(kernel(rows,len(labels)))
    w=len(U)
    v={x:sum(((a>>j)&1)<<i for i,a in enumerate(U)) for j,x in enumerate(labels)}
    eq=constraints(M,v,deps)
    if r==4 and w==6:
        # Full-rank K on W is an adequate upper witness for the six Petersen cases.
        for i,k in enumerate(span(kernel(eq,15))):
            if i>=limit:break
            if rank(matrix(k,w))==6:return k
    return None

def solve(triples,n,limit=100000,extra_limit=6):
    if n<1:raise ValueError('Need at least one cell')
    M=set()
    for t in triples:
        a,b,c=sorted(t)
        if not (0<a<b<c<4**n and a^b==c and not B(a,b)):raise ValueError(t)
        M.add((a,b,c))
    r=2*n
    adj=[set(range(n)) for i in range(n)]
    for a,b,_ in M:
        for i in range(n):
            for j in list(adj[i]):
                if (((a>>(2*i))&(b>>(2*j+1)))^((b>>(2*i))&(a>>(2*j+1))))&1:
                    adj[i].remove(j)
    pairs=match(adj)
    labels=sorted({x for t in M for x in t});h=rank(labels)
    hi=min(r-len(pairs),max(n,h))
    lo,s,t=sector(M,n)
    out={'cells':n,'lines':len(M),'pairs':pairs,'span':h,'S':list(bits(s)),'R':list(bits(t))}
    if n==2 and any(p<=M for p in words()):
        out['word_bound']=16
        lo=4
    if lo<hi and lo==n:
        yes,work=floor(sorted(M),r,limit)
        out['floor_test']=yes;out['forms_tested']=work
        if yes:hi=n
        if yes is False:lo=n+1
    if n==2 and hi>max(n+1,lo) and h==r:
        k=lift_extra(sorted(M),r,limit)
        if k is not None:
            out['lift_form']=k
            hi=n+1
    if hi>max(n+1,lo) and h==r:
        dim=len(labels)-rank(sum(1<<x for x in t) for t in M)
        if dim-r<=extra_limit:
            try:z=zero(sorted(M),r,limit)
            except ValueError:out['zero_search']='unresolved'
            else:
                hi=n+1;out['zero_trials']=z['trials']
    assert lo<=hi
    out.update(lower=2**lo,upper=2**hi,beta=2**lo if lo==hi else None)
    return out
if __name__=='__main__':
    p=argparse.ArgumentParser(description='Exact dimension when certificates meet, or a certified interval.')
    p.add_argument('n',type=int);p.add_argument('file',type=Path)
    p.add_argument('--limit',type=int,default=100000)
    a=p.parse_args()
    print(json.dumps(solve(json.loads(a.file.read_text()),a.n,a.limit),indent=2))
