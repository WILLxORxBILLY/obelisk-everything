"""Independent positive closure, presentation test and stable partition checks."""
from itertools import combinations
from collections import Counter, defaultdict
from pathlib import Path
from json import dumps

def parity(a): return a.bit_count() % 2

def table(n,w):
    D=[0]*n
    for i,(a,b) in enumerate(combinations(range(n),2)):
        if w>>i&1:
            D[a]|=1<<b
            D[b]|=1<<a
    return D

def bits(d,n): return ''.join(str(d>>i&1) for i in range(n))

def row(D,m):
    r=0
    for i,d in enumerate(D):
        if m>>i&1:r^=d
    return r

def span(S):
    V={0}
    for x in S:
        if x not in V:V|={x^t for t in V}
    return V

def compute(D):
    # Enumerate all reachable masks by products on positive pairs.
    n=len(D)
    M={1<<i:d for i,d in enumerate(D)}
    while True:
        old=len(M)
        for a,b in combinations(list(M),2):
            assert parity(M[a]&b)==parity(M[b]&a)
            if parity(M[a]&b):M[a^b]=M[a]^M[b]
        if old==len(M):break
    assert all(M[a]==row(D,a) for a in M)
    F=defaultdict(set)
    for a,r in M.items():F[r].add(a)
    # Build a second positive closure, keeping only one lift per row.
    l={d:1<<i for i,d in enumerate(D)}
    while True:
        old=len(l)
        for q,r in combinations(list(l),2):
            if parity(q&l[r]) and q^r not in l:l[q^r]=l[q]^l[r]
        if old==len(l):break
    assert set(l)==set(F) and all(a in F[q] for q,a in l.items())
    N={q:{r for r in l if parity(q&l[r])} for q in l}
    pending=set(l)-{0}
    components=[]
    while pending:
        start=pending.pop()
        C={start}
        while True:
            more=set.union(*(N[q] for q in C))-C
            if not more:break
            C|=more
            pending-=more
        defects={l[d]^(1<<i) for i,d in enumerate(D) if d in C}
        for q in C:
            assert N[q]
            for r in N[q]:
                assert q^r in C
                defects.add(l[q]^l[r]^l[q^r])
        W=span(defects)
        assert all(row(D,t)==0 for t in W)
        for q in C:assert F[q]=={l[q]^t for t in W}
        # For each ordered pair of masks in this component, there is a
        # transport context of at most two positive joins. Its direction
        # on a second equal-row input is independent of the first mask.
        for q in C:
            for x in F[q]:
                one={x^y for y in M if parity(q&y)}
                two={z^y for z in one for y in M if parity(M[z]&y)}
                assert one|two==set.union(*(F[r] for r in C))
        components.append((C,W))
    if 0 in l:
        assert F[0]=={1<<i for i,d in enumerate(D) if d==0}
    all_defects={x^l[q] for q,f in F.items() for x in f}
    Wgen=span(all_defects)
    return M,F,l,components,Wgen

def extension(D,M,F,C,W):
    good=0
    n=len(D)
    for c in range(1<<n):
        # Repeat every old-mask comparison in the enlarged table.
        E=[d|((c>>i&1)<<n) for i,d in enumerate(D)]+[c]
        f=defaultdict(set)
        for x,q in M.items():
            y=row(E,x)
            assert y&((1<<n)-1)==q
            f[q].add(y)
        ok=all(len(u)==1 for u in f.values())
        assert ok==all(not parity(c&t) for t in W)
        good+=ok
        for A,V in C:
            split=any(parity(c&t) for t in V)
            assert all(len(f[q])==1+split for q in A)
    assert good*len(W)==(1<<n)
    return good

def refine(M,S):
    # Coarsest stable refinement by explicit old-label contexts.
    # All positive neighbors (including constructed peers) are allowed.
    label={a:(q,a in S) for a,q in M.items()}
    while True:
        ids={}
        finer={}
        for a,q in M.items():
            k=(label[a],tuple(label[a^b] for b in M if parity(b&q)))
            finer[a]=ids.setdefault(k,len(ids))
        if len(ids)==len(set(label.values())):return finer
        label=finer

def star():
    D=[14,1,1,1]
    M,F,l,C,W=compute(D)
    assert len(M)==12 and len(C)==1
    count=Counter()
    # Enumerate all 0-,1-,2-column comparison refinements on the old masks.
    prices={}
    pairs=[(a,b) for f in F.values() for a,b in combinations(f,2)]
    for n in range(3):
        for cols in combinations(range(1<<len(D)),n):
            k=tuple(all(not parity((a^b)&c) for c in cols) for a,b in pairs)
            prices.setdefault(k,n)
    for w in range(1<<len(M)):
        S={a for i,a in enumerate(M) if w>>i&1}
        V={d for d in W if all((a in S)==(a^d in S) for a in M)}
        r=refine(M,S)
        assert all(len({r[a] for a in f})==len(W)//len(V) for f in F.values())
        assert all((r[a]==r[b])==((a^b) in V) for f in F.values() for a,b in combinations(f,2))
        key=tuple(r[a]==r[b] for a,b in pairs)
        assert 1<<prices[key]==len(W)//len(V)
        count[len(W)//len(V)]+=1
    print('K1,3 all Boolean test subsets, stable multiplicity histogram',dict(sorted(count.items())))
    return dict(sorted(count.items()))

def supports():
    # Attained families of subsets of a two-point transcript space.
    n=0; stable=0; gap=0
    for m in range(16):
        M={s for s in range(4) if m>>s&1}
        for b in range(4):
            gen=all(any(p&t and (t&~b)==0 for t in M) for p in (1,2) if p&b)
            for w in range(16):
                S={s for s in range(4) if w>>s&1}
                cells=defaultdict(set)
                for u in S:cells[tuple(bool(u&t) for t in M)].add(u)
                ok=all(len({bool(u&b) for u in f})==1 for f in cells.values())
                lower=all(not any(u&b for u in f) or all(u&b for u in f) for f in cells.values())
                assert ok==lower and (not gen or ok)
                if w==15:assert gen==ok
                n+=1;stable+=ok;gap+=ok and not gen
    print('Support tests, stable, stable without union cover',n,stable,gap)
    return [n,stable,gap]

def example(D):
    M,F,l,C,W=compute(D)
    n=len(D)
    return dict(rows=[bits(v,n) for v in D],fibres={bits(q,n):sorted(bits(a,n) for a in f)
        for q,f in F.items()},defect_span=sorted(bits(v,n) for v in W))

def run():
    hist={}
    for n in range(2,6):
        graphs=(1<<(n*(n-1)//2))-1
        valid=deficient=0
        for w in range(1,graphs+1):
            D=table(n,w)
            M,F,l,C,W=compute(D)
            valid+=extension(D,M,F,C,W)
            deficient+=len(W)<sum(row(D,i)==0 for i in range(1<<n))
        hist[n]=[graphs,graphs*(1<<n),valid,deficient]
        print('n, tables, columns, good, proper defect space in radical',n,*hist[n])
    ex={'path':example([2,5,2]),'star':example([14,1,1,1]),'K5':example([31^(1<<i) for i in range(5)])}
    assert ex['path']['defect_span']==['000','101']
    assert ex['K5']['defect_span']==['00000']
    doc=dict(census=hist,star=star(),supports=supports(),examples=ex)
    Path('checks.json').write_text(dumps(doc,sort_keys=True,indent=2)+'\n')

if __name__=='__main__':run()
