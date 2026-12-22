from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter

def fixed_pairs(D,maps):
    candidates = list(combinations_with_replacement(D,2))
    for g in maps:
        candidates = [(u,v) for u,v in candidates if
                      (g[u],g[v]) in ((u,v),(v,u))]
    return set(candidates)

D=range(4)
assert fixed_pairs(D,(g for g in permutations(D) if {g[0],g[1]}=={0,1}))=={(0,1),(2,3)}
print('4 bare names: original and complementary pairs')
for n in (2,4,6):
    N=1<<n
    D=range(1,N)
    mask=(N-1)//3
    def B(x,y):
        return bin(((x>>1 & y) ^ (y>>1 & x)) & mask).count('1')%2
    turns={a:[x^a if B(x,a) else x for x in range(N)] for a in D}
    counts=Counter()
    for x,y in combinations(D,2):
        if not B(x,y):
            continue
        c=x^y
        maps=[turns[c]]+[turns[a] for a in D if not B(a,x) and not B(a,y)]
        assert fixed_pairs(D,maps)=={(x,y),(c,c)}
        assert all(B(c,p)==(B(x,p)^B(y,p)) for p in D)
        counts[c]+=1
    assert set(counts.values())=={N//4} and len(counts)==N-1
    print(n,'bits,',sum(counts.values()),'positive unordered pairs, 2 options each,',N//4,'inputs per shared charge')
