"""Check detector fibres and prices. Old support is regenerated and pinned, not fitted."""
from bank import *
assert __debug__
def spanK(F):
    cols=[column[x]&31 for x in F]
    return [sorted(set(table([c for j,c in enumerate(cols) if j!=k and not c>>k&1]))) for k in range(5)]
def charge_count(c,internal):
    R=rows([(i,i+1) for i in range(4)]+[(i,j+5) for j,u in enumerate(c) for i in ones(u)]+
           [p for k,p in enumerate(combinations(range(5,8),2)) if internal>>k&1])
    return sum(charge(R))
def graphs(frames):
    assert spanK(cubeF)==spanK(twin)
    common={m for m,l in frames.items() if spanK(l[0])==spanK(cubeF)}
    assert len(common)==21
    print('K',spanK(cubeF),'five-sensor locality fibre',len(common))
    groups=defaultdict(dict)
    for m,lifts in frames.items():
        F=lifts[0];c=tuple(outside(F))
        assert c==tuple(sorted(c))
        k=sum(polar(A,F[u],F[v])<<i for i,(u,v) in enumerate(combinations(range(5,8),2)))
        assert k not in groups[c]
        groups[c][k]=m
    assert len(groups)==3722 and groups[tuple(outside(cubeF))]=={1:C}
    print('Unlabelled boundary completion counts',sorted(Counter(map(len,groups.values())).items()))
    # Stable channels can be ordered. Equal columns still permit distinct labelled tables.
    ordered=defaultdict(set)
    for lifts in frames.values():
        for u in permutations(lifts[0][5:]):
            ordered[tuple(column[x]&31 for x in u)].add(sum(polar(A,x,y)<<i for i,(x,y) in enumerate(combinations(u,2))))
    def separating(v):
        gaps=[x^y for x,y in combinations(v,2)]
        return solve(gaps)[0]
    def depth(v):
        if len(v)<2:return 0
        return 1+min(max(depth([i for i in v if i>>k&1==z]) for z in (0,1))
                     for k in range(3) if len({i>>k&1 for i in v})==2)
    counts=Counter((len(v),separating(v),depth(v)) for v in ordered.values())
    print('Stable triples',len(ordered),'(tables, fixed tests, adaptive tests)',sorted(counts.items()))
    k=max(groups,key=lambda c:(len(groups[c]),len(set(c)),len({len(edges(x)) for x in groups[c].values()})))
    example=[[h,m,frames[m][0],len(edges(m))] for h,m in sorted(groups[k].items())]
    print('Residual example',k,example)
    dump('data/completions.json',[[c,sorted(v.items())] for c,v in sorted(groups.items())])
    dump('data/fibre.json',dict(example=example,columns=k,groups=sorted(Counter(map(len,groups.values())).items()),
         labelled=[[list(u),n] for u,n in sorted(counts.items())]))
    return groups,common,ordered
def costs(groups,common,ordered):
    c=tuple(outside(cubeF));answers={a:from_outside(a) for a in groups}
    proj=lambda h,u:sorted(min(x,x^h) for x in u)
    rivals=[]
    for h in J:
        v=next(u for u in sorted(groups) if u!=c and proj(h,u)==proj(h,c))
        perm=next(p for p in permutations(v) if all(x^y in (0,h) for x,y in zip(p,c)))
        rivals.append([h,next(iter(groups[v].values())),perm])
    dump('data/rivals.json',rivals)
    channels={'parity':'0101','E':'0100','E+parity':'0102','count':'0123','changed':'0111','E+changed':'0122'}
    costs={}
    for scope in ['all','local']:
        allow=[a for a,v in groups.items() if scope=='all' or common.intersection(v.values())]
        for name,v in channels.items():
            gaps={sum(1<<i for i in J if v[answers[a][i-1]]!=v[answers[c][i-1]]) for a in allow if a!=c}
            results=[]
            for menu in (J,interval,panels['unique']):
                u=sum(1<<i for i in menu)
                result=solve({h&u for h in gaps})
                results.append([result[0],result[1],list(ones(result[2]))] if result else None)
            costs[scope+' '+name]=results
            print(scope,name,[r[0] if r else '-' for r in results],results[0])
    assert costs['all E'][0][:2]==[7,128] and costs['all count'][0][0]==5
    # Five stable replies from positive intervals with a single fixed reader f.
    sample=panels['unique'][:5]
    assert rank(sample)==5 and all(b(128,chart[D[h]]) for h in sample)
    for v in [cubeF,twin]:
        assert rank(v)==8 and close(A,v)==S
    # If the question specifies a labelled cube, optimize individual scalar captures.
    for i in range(3):
        shifts=[h for h in J if tuple(x^(h if k==i else 0) for k,x in enumerate(c)) in ordered]
        print('Single-column legal shifts',i,shifts)
    dump('data/price.json',costs)
def small():
    for n in (2,3,4):
        M=table(rows([(i,i+1) for i in range(n-1)],n))
        F=axes(n);G=[3]+F[1:]
        assert rank(F)==rank(G)==n and close(M,F)==close(M,G)
        print('Minimal',n,'Gram rows',gram(M,F),gram(M,G),'orbit',len(close(M,F)))
    for n in (2,4,6):
        # Hyperbolic standard bank. Exhaust all independent seeds through rank four.
        H=[x for x in range(1<<n) if (x&(x>>1)&85).bit_count()&1]
        if n<=4:
            U=[u for u in combinations(H,n) if rank(u)==n]
            assert not U if n==2 else all(sorted(r.bit_count() for r in gram(table([partner(i) for i in axes(n)]),u))==[1]*4 for u in U)
        else:assert len(H)==28
    a,b0,w=97,113,16
    assert a^b0==w and [chart[v] for v in [a,b0,w]]==[80,97,49]
    assert [qd(v) for v in [a,b0,w]]==[0,0,1]
    assert [turn(A,a,v) for v in [a,b0,w]]==[a,w,b0]
    assert all(Q[turn(A,a,v)]^polar(A,turn(A,a,30),turn(A,a,v))==qd(v) for v in range(256))
    print('Radical 97, role flip with fixed reader only. Covariance checked at 256 inputs.')
if __name__=='__main__':
    verify()
    small()
    frames=census()
    costs(*graphs(frames))
