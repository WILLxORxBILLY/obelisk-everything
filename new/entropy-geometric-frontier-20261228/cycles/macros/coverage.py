"""Complete contact inventories, Euler circuits and exact rational accuracy."""
from collections import Counter
from fractions import Fraction as Q
from math import comb
from functools import reduce
from operator import xor

def directed(G,misses,signed=False):
    sources = range(len(G[0])) if signed else range(0,len(G[0]),2)
    return [(x if signed else x//2,j) for x in sources for j,h in enumerate(G) if h[x]!=x or misses]

def negative(G,x,word):
    edges=[]
    z=x
    for j in word:
        h=G[j]
        assert z!=h[z]
        edges.append((z//2,j))
        z=h[z]
    assert z==x^1
    assert len(set(a for a,b in edges))==6
    return edges

def reverse(G,arc):
    x,j=arc
    return G[j][2*x]//2,j

def euler(G,counts,signed):
    adj={}
    for (x,j),n in counts.items():
        z=G[j][x] if signed else G[j][2*x]//2
        adj.setdefault(x,[]).extend([(z,j)]*n)
    todo=[(0,None)]
    circuit=[]
    while todo:
        x=todo[-1][0]
        if adj[x]:
            todo.append(adj[x].pop())
        else:
            circuit.append(todo.pop()[1])
    assert circuit.pop() is None
    w=circuit[::-1]
    assert len(w)==sum(counts.values())
    return w

def word_record(G,counts,signed):
    w=euler(G,counts,signed)
    hist=Counter()
    x=0
    states=[]
    for j in (w if signed else w+w):
        hist[x,j]+=1
        states.append(x)
        x=G[j][x]
    assert x==0 and (signed or states[len(w)]==1)
    assert all(hist[x,j]==hist[x^1,j] for x,j in hist)
    assert hist==counts if signed else hist==Counter({(2*x+b,j):n for (x,j),n in counts.items()for b in (0,1)})
    return dict(word=''.join(chr(j+65) for j in w),states=states,blind=not signed)

def gap(E,L):
    k=(L+(E-1)//2)//E
    r=abs(L-k*E)
    f=max(r,6+r%2)
    A=(r+f)//2
    assert r*2<=E and (r+f)%2==0
    return k,r,A,Q(A*(E-r),L*E)

def deviation(G,edges,L,ring):
    E=len(edges)
    k,r,A,tv=gap(E,L)
    assert k>=1
    di=1 if L>=k*E else -1
    excess=ring[:]
    reserved=set(ring+[reverse(G,e) for e in ring])
    pairs=[e for e in edges if e not in reserved and e<reverse(G,e)]
    silent=[e for e in edges if e==reverse(G,e)]
    more=max(r-6,r%2)
    n=min(len(pairs),more//2)
    for e in pairs[:n]:
        excess.extend([e,reverse(G,e)])
    assert more-2*n<=len(silent)
    excess.extend(silent[:more-2*n])
    assert len(excess)==2*A-r
    counts={e:k for e in edges}
    for e in excess[:A]:
        counts[e]+=di
    for e in excess[A:]:
        counts[reverse(G,e)]-=di
    assert min(counts.values())>0 and sum(counts.values())==L
    assert Counter(counts.values())==Counter({k+di:A,k-di:A-r,k:E-2*A+r})
    assert sum(abs(Q(n,L)-Q(1,E)) for n in counts.values())/2==tv
    assert tv>=Q(3,L)
    assert reduce(xor,[G[j][2*x]&1 for (x,j),n in counts.items() if n%2])==1
    return counts,r,tv

def coverage(G):
    # Start with occupied ordinary pair AB and remove A, add C, remove B, add A, remove C, add B.
    ring=negative(G,0,[0,2,1]*2)
    results=[]
    prices=[]
    for misses in (False,True):
        edges=directed(G,misses)
        E=len(edges)
        assert E==(40 if misses else 24)
        signed={e:1 for e in directed(G,misses,True)}
        sensitive=word_record(G,signed,True)
        results.append(dict(E=E,misses=misses,**sensitive))
        for L in range(E+6,3*E+1,1 if misses else 2):
            counts,r,tv=deviation(G,edges,L,ring)
            rec=word_record(G,counts,False)
            if L==E+6:
                results.append(dict(E=E,misses=misses,**rec))
            prices.append(dict(E=E,L=L,r=r,tv=str(tv),**rec))
        print('Euler duty',E,'base edges',2*E,'signed states',2*(E+6),'deck-equivariant states')
    print('Exact finite precision witnesses',len(prices),'using projected half-length through 3E')
    return results,prices

def test_sizes():
    # Independent checks across all interior slices at N up to 11.
    checked=0
    for N in range(4,12):
        for p in range(2,N-1):
            masks=[i for i in range(1<<N)if i.bit_count()==p]
            start=(1<<p)-1
            pos={x:i for i,x in enumerate(masks)}
            assert masks[0]==start
            star=1<<(N-1)
            G=[]
            for j in range(N-1):
                row=[]
                for v in masks:
                    hit=bool(v&star)!=bool(v&(1<<j))
                    u=v^(star|(1<<j)) if hit else v
                    b=(((v^start)&(star-1))>>(j+1)).bit_count()%2 if hit else 0
                    row.extend([2*pos[u]+b,2*pos[u]+1-b])
                G.append(row)
            ring=negative(G,0,[0,p,1]*2)
            for misses in (False,True):
                edges=directed(G,misses)
                E=len(edges)
                assert E==(2*p*comb(N-1,p) if not misses else (N-1)*comb(N,p))
                lens={E+6,2*E,E+E//2,2*E+2,2*E-2,3*E-E//2}
                if misses:
                    lens.update([2*E-1,2*E+1])
                for L in sorted(lens):
                    if L<E+6 or (not misses and L%2):
                        continue
                    counts,r,tv=deviation(G,edges,L,ring)
                    word_record(G,counts,False)
                    checked+=1
    print('Cross-size Euler certificates N=4..11',checked)
