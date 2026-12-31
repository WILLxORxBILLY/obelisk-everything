"""Declared sum of actual simultaneous F18 differences. Exhaust all pinned trials."""
from core import *
from itertools import combinations_with_replacement
from pathlib import Path
assert __debug__
def lap(F,x):return sum2(v for v in F if polar(A,x,v))
def app(M,x):return sum2(M[i] for i in ones(x))
def time(R,j,t):
    x=app(R,j)
    for _ in range(t):
        x=app(R,x);yield x&31
def certificate(R):
    col=[v&31 for v in R[5:]]
    return tuple([volume(col,x)==1 for x in (2,3,5,9,24)]+[volume(col,x)%2 for x in (3,24)])
def matrix(c,h):
    return rows([(i,i+1) for i in range(4)]+[(j,i+5) for i,x in enumerate(c) for j in ones(x)]
                +[[(5,6),(5,7),(6,7)][i] for i in ones(h)])
def canonical():
    cases=[]
    for c in combinations_with_replacement(range(32),3):
        for k in range(8):
            R=matrix(c,k)
            if list(time(R,1,2))==[1,2] and list(time(R,8,2))==[8,20]:
                cases.append((c,k,rank(R),sum(charge(R))))
    assert len(cases)==8 and [s for s in cases if s[-1]==120]==[((10,17,21),1,8,120)]
    print('Two launches, two ticks before charge',cases)
def control():
    E=axes(8);U=(14,13,11,7,16,32,64,128)
    for F in (cubeF,twin,U):
        assert rank(F)==8 and close(A,F)==S
    assert len(graph(U))==20 and all(lap(U,v)==lap(E,v) for v in range(256))
    print('Same global dynamics, 12 and 20 edges, four common sites. All 256 inputs.')
    # Single-step equality of the rank-two unbound experiment vs the frame-bound law.
    G=table([2,1])
    f=lambda L,x:sum2(u for u in L if polar(G,x,u))
    assert [f([1,2],x) for x in range(4)]==[0,2,1,3]
    assert [f([3,2],x) for x in range(4)]==[0,1,3,2]
    print('Rank two F and G diverge on a at the first tick of the frame-bound rule.')
    return U
def run():
    U=control();canonical()
    R=gram(A,cubeF)
    frames=census()
    assert R==rows(edges(C))
    X={m:rows(edges(m)) for m in frames}
    assert all(gram(A,l[0])==X[m] for m,l in frames.items())
    assert [m for m,r in X.items() if certificate(r)==certificate(R)]==[C]
    # First and second exterior pairs together with the five-pin data.
    sets=defaultdict(set)
    for r in X.values():
        c=tuple(x&31 for x in r[5:])
        h=sum(((r[i]>>j)&1)<<k for k,(i,j) in enumerate([(5,6),(5,7),(6,7)]))
        sets[c].add(h)
        assert rank(r)==8
        # For every first-hit pivot, retaining the other two bits suffices.
    for c,H in sets.items():
        t=[(u&21).bit_count()%2 for u in c]
        assert any(t)
        for k,z in enumerate(t):
            if z:assert len({h&~(1<<(2-k)) for h in H})==len(H)
    assert sets[6,10,16]=={0,2,5,7}
    print('Five E with two parity bits yield only the cube. Two extra pairs sufficient on every aligned column triple.')
    # Responses at t=0 are the common path Gram. t>=1 records powers G^(t+1).
    V={m:v[:5] for m,v in X.items()}
    T={m:[] for m in X}
    eq={j:set(X) for j in J}
    stats=[]; pan={}; obs=[];scalar=[]
    for t in range(1,17):
        K=defaultdict(list)
        for m,r in X.items():
            v=V[m]=tuple(app(r,x) for x in V[m])
            T[m].extend(x&31 for x in v)
            K[tuple(T[m])].append(m)
        for j in J:
            eq[j]={u for u in eq[j] if (app(V[u],j)^app(V[C],j))&31==0}
        best=[(i,j) for i,j in combinations(J,2) if len(eq[i]&eq[j])==1]
        stats.append([t,len(K),max(map(len,K.values())),min(map(len,eq.values())),len(best),len(eq[1]&eq[8])])
        if t<=3:
            pan[t]=[best[0] if best else None,[j for j in J if 25568481 in eq[j]]]
            obs.append([[len(eq[j]),[app(V[m],j)&31 for m in (C,25568481)]] for j in J])
        if t==1:
            triples=[q for q in combinations(J,3) if len(set.intersection(*(eq[j] for j in q)))==1]
            assert (1,2,4) in triples and len(triples)==1792
        if t==2:
            assert (1,8) in best
            # Count minimum scalar captures for this specific pair of impulses.
            def sig(r):
                return sum(x<<(5*k) for k,x in enumerate([*time(r,1,2),*time(r,8,2)]))
            gaps={sig(r)^sig(R) for m,r in X.items() if m!=C}
            masks=sorted(gaps,key=int.bit_count)
            essential=[]
            for v in masks:
                if not any(v&a==a for a in essential):essential.append(v)
            price,n,e=solve(essential)
            assert all(s&e for s in gaps)
            scalar=[price,n,list(ones(e))]
            print('1/8 two-tick fixed subset capture minimum, panels, positions',scalar)
    print('Ticks, classes, largest fibre, min single-pulse rivals including target, successful pairs, survivors on 1/8',stats[:4])
    assert [r[1] for r in stats[:3]]==[3322,6977,7252] and all(r[1:]==stats[2][1:] for r in stats[3:])
    assert stats[-1][3]==32 and stats[1][4]==90
    # Joint observations. A comparison chooses a pair of persistent channels.
    by_e=defaultdict(list);by_c=defaultdict(list);by_order=defaultdict(set)
    for k,L in K.items():
        for m in L:
            r=X[m]; by_e[k,certificate(r)].append(m)
            by_c[k,tuple(v&31 for v in r[5:])].append(m)
            for i,j,w in permutations(range(5,8)):
                c=tuple(r[z]&31 for z in (i,j,w))
                by_order[k,c].add((m,(r[i]>>j)&1,(r[i]>>w)&1,(r[j]>>w)&1))
    def groupings(groups):return sorted(Counter(map(len,groups.values())).items())
    assert groupings(K)==[(1,7236),(21,6),(27,10)]
    assert max(map(len,by_e.values()))==16
    assert groupings(by_c)==[(1,7512),(2,60)]
    assert groupings(by_order)==[(1,42030),(2,1278),(3,6)]
    # In every two-class fibre at least one actual pair separates despite any
    # possible alignment of equal columns.
    for choices in by_order.values():
        assert any(all(x[0]==y[0] or x[i]!=y[i] for x,y in combinations(choices,2)) for i in (1,2,3))
    print('All histories',groupings(K),'plus five E and parity',groupings(by_e))
    print('Histories with columns, pinned classes',groupings(by_c),'labelled completions',groupings(by_order))
    dump('data/joint.json',dict(moments=groupings(K),anon=groupings(by_e),stable=groupings(by_c),
         labelled=groupings(by_order),unresolved=sorted(sorted(v) for v in by_c.values() if len(v)>1)))
    # Output concrete alternative for each input and a largest behaviour fibre.
    large=max(K.values(),key=len)
    rivals=[[j,len(eq[j]),min(eq[j]-{C}),frames[min(eq[j]-{C})][0]] for j in J]
    assert len(large)==27
    example=[[m,frames[m][0],len(edges(m))] for m in sorted(large)]
    print('Largest equal-history class, edge totals',sorted({v[-1] for v in example}))
    for m,f,n in example:
        assert close(A,f)==S and rank(f)==8 and T[m]==T[large[0]]
    # Independent ambient test, literal equal masks, same physical GPIO and fixed probes.
    def pulses(F):
        out=[]
        for j in J:
            x=D[j];traces=[]
            for k in range(5):
                sensors=column[x]&31
                coords=list(table(F)).index(x)
                assert sensors==sum(polar(A,p,table(F)[coords])<<k for k,p in enumerate(P))
                traces.append([x,sensors,coords])
                x=lap(F,x)
            out.append(traces)
        return dict(f=F,edges=graph(F),paths=out)
    dump('data/graph.json',dict(stats=stats,counts=obs,panels=pan,scalar=scalar,rivals=rivals,
           large=example,worlds=[pulses(f) for f in [cubeF,twin,tuple(axes(8)),U]],
           residual=[[v,list(time(rows(edges(v)),1,3)),list(time(rows(edges(v)),8,3))]
                      for v in (18132097,85240961,185904257,253013121)]))
if __name__=='__main__':run()
