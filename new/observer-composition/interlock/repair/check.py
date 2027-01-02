import sys
sys.dont_write_bytecode=True
from contextlib import chdir
from pathlib import Path
folder=Path(__file__).resolve().parents[2]/'encounter'
sys.path.insert(0,str(folder))
with chdir(folder):
    from edge import *
def cuts(g):
    d={}
    queue=[(g,())]
    for v,w in queue:
        if v in d:
            assert d[v]==w
            continue
        d[v]=w
        for e in permits(gram(v)):
            u=step(v,*e)
            if w and w[-1]==e:
                assert u in d and d[u]==w[:-1]
            else:queue.append((u,w+(e,)))
    return d

def opening_bound(b,g):
    A=permits(gram(g));assert set(A)=={e for e in OFFERS if B(g[e[0]],g[e[1]])}
    M=gram(g);orbits={frozenset((p[i],p[j])for p in maps(M,M))for i,j in A}
    assert sorted(map(len,orbits))==([24] if b=='E'else[8,32])
    balls={e:{step(step(g,*e),*f) for f in OFFERS}|{step(g,*e)} for e in A}
    multiplicities=Counter()
    for e in A:
        balls[e].remove(g)
        multiplicities.update(balls[e])
    for (i,j),(k,l) in combinations(A,2):
        X=balls[i,j]&balls[k,l]
        ambiguous=(i!=l and j!=k and (j!=l or not B(g[i],g[k])))
        assert bool(X)==ambiguous
        if X:assert X=={step(step(g,i,j),k,l)}=={step(step(g,k,l),i,j)}
    assert all(any(balls[e]&balls[f] and e!=f[::-1]for e,f in combinations(orbit,2))for orbit in orbits)
    C=Counter(multiplicities.values())
    assert C==({1:240,2:216} if b=='E' else {1:432,2:552})
    Q=[((),A)];caps=Counter()
    for w,L in Q:
        caps[len(w)]+=1
        for k,e in enumerate(L):
            Q.append((w+(e,),[q for q in L[k+1:] if not balls[e]&balls[q]]))
    assert max(caps)==(2 if b=='E' else 4)
    V={e for e in A if (gram(g)[e[0]]&gram(g)[e[1]]).bit_count()==4}
    if b=='E':colors=[(e,e[::-1]) for e in A if e[0]<e[1]]
    else:
        assert len(V)==8 and all(len(w)<4 or V.intersection(w) for w,l in Q)
        colors=[parse(t)for t in ('01 10 70 60','02 20 72 52','75 25 50 05','16 76 61 06',
                                  '07 17 67 71','31 63 13 43','64 41 34 14','23 53 36',
                                  '24 46 54','42 32 27','45 57 35')]
    assert sorted(e for t in colors for e in t)==sorted(A)
    assert all(not balls[e]&balls[f]for t in colors for e,f in combinations(t,2))
    print(b,'one extra hit, multiplicity histogram',sorted(C.items()),'recoverable menus by size',sorted(caps.items()),'colors',len(colors))

def rows(g):
    D=cuts(g);assert len(D)==len(set(map(gram,D)))
    for v,w in D.items():
        yield (v,w,None)
        M=gram(v);ok=set(permits(M))
        for i,j in OFFERS:
            if M[i]>>j&1 and (i,j)not in ok:
                yield (step(v,i,j),w,(i,j))

def category(Y):
    if None in Y:return 'undetected' if len(Y)>1 else 'clean'
    return 'repair' if len(Y)==1 else 'ambiguous'

def fixed(b,L,key):
    seen=defaultdict(set)
    for v,w,e in L:seen[key(v)].add(e)
    C=Counter(category(seen[key(v)]) for v,w,e in L if e)
    print(b,'ordered' if key!=gram else 'graph',sum(C.values()),'faults',sorted(C.items()),
          'maximum explanations',max(map(len,seen.values())))
    return (C['repair'],C['ambiguous'],C['undetected'])

def anonymous(allrows):
    # Orbit by exact graph isomorphism. Walk signatures only prune candidate representatives.
    classes=defaultdict(list);bucket={}
    for b,L in allrows.items():
        for v,w,e in L:
            M=gram(v)
            ids=classes[shape(M)]
            for N in ids:
                if M==N or next(maps(M,N),None) is not None:break
            else:
                N=M;ids.append(N);bucket[N]=[set(),Counter()]
            pair,count=bucket[N]
            if e is None:pair.add(None)
            else:
                count[b]+=1
                if len(pair-{None})<2:
                    pair.update((u[e[0]],u[e[1]])for u in maps(M,N))
    print('isomorphism classes',len(bucket))
    for b in allrows:
        C=Counter()
        for Y,count in bucket.values():
            if count[b]:C[category(Y)]+=count[b]
        print(b,'anonymous',sum(C.values()),'faults',sorted(C.items()))

if __name__=='__main__':
    allrows={}
    for b,g in BANKS.items():
        opening_bound(b,g)
        L=allrows[b]=list(rows(g))
        assert sum(e is None for _,_,e in L)==(553 if b=='E'else 2793)
        assert fixed(b,L,lambda g:g)==((13608,960,0)if b=='E'else(67912,9872,384))
        assert fixed(b,L,gram)==((11112,3168,288)if b=='E'else(47808,27600,2760))
        p=parse('01');q=parse('02')
        D=cuts(g)
        assert p in D.values()and q in D.values()
        assert apply(g,p+q)==apply(g,q+p) and apply(g,p+q)not in D
        assert q[0]not in permits(gram(apply(g,p)))and p[0]not in permits(gram(apply(g,q)))
        if b=='U':
            h=parse('34 01')
            assert h in D.values()and h[0]not in permits(gram(apply(g,h)))
            assert apply(g,h+h[:1])==apply(g,p)
    anonymous(allrows)
