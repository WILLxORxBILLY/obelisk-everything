"""Independent finite binary checks. No imports from Obelisk or proof tools."""
from itertools import combinations
import json
if not __debug__:
    raise RuntimeError("Checks require non-optimized Python")

def check(n):
    V=range(2**n)
    live=range(1,len(V))
    B=[[sum(((i>>k)&1)*((j>>(k^1))&1) for k in range(n))%2 for j in V] for i in V]
    T=[[w^(B[x][w]*x) for w in V] for x in V]
    P=[[B[x][w]*(w^x) for w in V] for x in V]
    def gate(a,w):
        return P[a][P[a][w]]
    count=dict(rank=n,ordered_pairs=0,inputs=0,witnesses=0,positive=0,silent=0,
               triplets_with_four_distinct_states=0)
    fibres={z:set() for z in live}
    for x in live:
        for q in live:
            if x==q:
                continue
            count['ordered_pairs']+=1
            z=x^q
            e=B[x][q]
            count['positive' if e else 'silent']+=1
            fibres[z].add(e)
            U=[]
            M=[]
            for w in V:
                s=gate(w,x)^gate(w,q)
                h=s^gate(P[x][q],w)
                f=B[z][w]
                assert not B[h][z] and B[h][w]==f
                a=T[h][w]
                b=T[z][a]
                c=T[h][b]
                assert B[w][a]==B[a][b]==B[b][c]==f
                assert c==T[z][w]
                if f:
                    assert s==(x if B[x][w] else q)
                    count['witnesses']+=1
                    count['triplets_with_four_distinct_states']+=len({w,a,b,c})==4
                else:
                    assert w==a==b==c
                U.append(c)
                mixed=T[P[q][P[x][q]]][T[q][T[x][w]]]
                assert B[w][mixed]==f
                M.append(mixed)
                count['inputs']+=1
            assert U==T[z]
            for L in [U,M]:
                assert B[x][L[x]]==B[q][L[q]]==e
                assert B[L[x]][L[q]]==e
                assert all((B[w][L[w]]==e)==(not B[z][w^x]) for w in V)
                assert all(L[L[w]]==w for w in V)
            assert not any(U[w]!=w and not B[w][U[w]] for w in V)
            assert any(M[w]!=w and not B[w][M[w]] for w in V)==(not e)
            assert len({w^M[w] for w in V})==(2 if e else 4)
    assert all(bits==({1} if n==2 else {0,1}) for bits in fibres.values())
    count['ambiguous_sums']=sum(len(v)>1 for v in fibres.values())
    sizes=[sum(z not in (x,y) and B[x^y][z] for z in live) for x,y in combinations(live,2)]
    assert min(sizes)==(2**(n-1)-2)
    count['minimum_legal_sums_separating_two_parents']=min(sizes)
    return count

print(json.dumps([check(n) for n in [2,4,6]],indent=2))
