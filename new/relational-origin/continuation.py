"""Exact finite checks of Reports 10-11. Only standard Python dependencies."""
from pathlib import Path
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import product
import json
from spelling import B,vactor

def domain(t):
    return frozenset(x for x,v in enumerate(t) if v)

def test(n):
    m=2**n-1
    d=2**(n-1)
    P=range(1,m+1)
    op={a:vactor(a,n) for a in P}
    identity=bytes(range(m+1))
    r=lambda S:n+1-len(S).bit_length()
    branching=lambda S:d//len(S)
    def canon(S,k):
        return F(len(S),m*d**k)
    effects={identity:1};traces={}
    cells=set()
    for k in range(1,n+1):
        nxt=Counter()
        for t,v in effects.items():
            for a in P:
                u=t.translate(op[a])
                if any(u):nxt[u]+=v
        effects=nxt
        for f in effects:
            A=domain(f)
            cells.add(A)
            traces.setdefault(A,(f,k))
    assert len(cells)=={2:6,4:240}[n] and set(map(domain,effects))==cells
    cells=sorted(cells,key=lambda S:(len(S),sorted(S)))
    assert all(r(A)==k for A,(_,k) in traces.items())
    # Verify extension of each component on each possible prefix effect. The next
    # guard can only shrink the original domain. Count extensions preserving A.
    novel=set(effects)
    while True:
        more={t.translate(o) for t in novel for o in op.values()}
        more={t for t in more if any(t)}-novel
        if not more:break
        novel|=more
    tests=0
    for t in novel|{identity}:
        A=domain(t)
        successors=[domain(t.translate(op[a])) for a in P]
        for D in cells:
            assert sum(D<=E for E in successors)==(branching(D) if D<=A else 0)
            tests+=1
    print('N',n,'cells',len(cells),'component/prefix checks',tests)
    # Any nonnegative rational coefficient vector can be recovered exactly.
    s=sum(range(1,len(cells)+1))
    weights={A:F(i+1,s) for i,A in enumerate(cells)}
    def mix(A,k,mu):
        return sum((v/branching(D)**k for D,v in mu.items() if D<=A),F(0))
    p={A:mix(A,n,weights) for A in cells}
    sol={}
    for A in cells:
        sol[A]=(p[A]-mix(A,n,sol))*branching(A)**n
    assert sol==weights
    assert sum(ct*p[domain(t)] for t,ct in effects.items())==1
    assert all(mix(A,n,{D:F(1,m) for D in cells if len(D)==1})==canon(A,n) for A in cells)
    print('exact triangular recovery',len(sol),'weights, canonical law verified')
    # Exact alternate distributions at N-1. Build a signed perturbation to
    # cancel on every nonsingleton domain, then split positive and negative.
    eps={}
    for A in cells:
        if len(A)==1:eps[A]=F(1 if A=={1} else 0)
        else:eps[A]=-mix(A,n-1,eps)*branching(A)**(n-1)
    assert sum(eps.values())==0
    plus={D:v for D,v in eps.items() if v>0}
    minus={D:-v for D,v in eps.items() if v<0}
    assert all(mix(A,j,plus)==mix(A,j,minus) for j in range(1,n) for A in cells if r(A)<=j)
    assert mix(cells[0],n,plus)!=mix(cells[0],n,minus)
    print('short-window ambiguity, signed weights by rank',dict(sorted({(r(D),str(v)) for D,v in eps.items() if v})))
    # Direct recursion on all word effects. Independently count prefixes of fixed
    # final effects, the rank distribution, and exact total variation distance.
    dp={(identity,0):1}
    rows=[]
    for k in range(1,25):
        nxt=Counter()
        for (t,a),ct in dp.items():
            for b in P:
                u=t.translate(op[b])
                if any(u):nxt[u,a or b]+=ct
        dp=nxt
        count=Counter()
        for (t,a),ct in dp.items():count[t]+=ct
        byrank=Counter()
        for t,c in count.items():byrank[r(domain(t))]+=c
        total=sum(count.values());rooted=m*d**k
        path={j:F(ct*2**(n-j),rooted) for j,ct in byrank.items()}
        assert sum(path.values())==1
        cdf=F(1)
        for i in range(1,n):
            cdf*=1-F(2**i,2**k)
        assert cdf==path.get(n,0)
        tv=sum(abs(path[j]-F(ct,total)) for j,ct in byrank.items())/2
        assert tv<=1-cdf
        # For any effect, the predicted first letters are exactly those with
        # H_a containing its domain. Compare uniform finite bridge to the limit.
        errors=defaultdict(list)
        for t,c in count.items():
            A=domain(t);br=branching(A)
            nums=[dp[t,a] for a in P if all(B(z,a) for z in A)]
            assert len(nums)==br and sum(nums)==c
            errors[r(A)].append(F(sum(abs(br*v-c) for v in nums),2*c*br))
        rows.append(dict(length=k,words=str(total),paths=str(rooted),pinned=str(cdf),
            distance=str(tv),bridge={r:str(max(v)) for r,v in errors.items()}))
    print('at length 24',rows[-1])
    Path(f'evidence/weights-{n}.json').write_text(json.dumps(rows,indent=1)+'\n')
if __name__=='__main__':
    test(2)
    test(4)
