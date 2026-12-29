"""Every pair of distinct nonzero, mutually silent actors in dimensions 4 and 6."""
from collections import Counter
from itertools import combinations, product
import json
assert __debug__
def run(n):
    V=range(2**n)
    B=[[sum(((i>>u)&1)*((j>>(u^1))&1) for u in range(n))%2 for j in V] for i in V]
    def turn(x,w):return w^x if B[x][w] else w
    def make(x,w):return w^x if B[x][w] else 0
    t=Counter()
    for z in V[1:]:
        domain=[w for w in V if B[z][w]]
        assert [i for i in V if all(B[i][w] for w in domain)]==[z]
        assert {turn(z,w) for w in domain}==set(domain)
        if n==4:
            for k in (1,2,3):
                uniform=[]
                for acts in product(V,repeat=k):
                    for w in domain:
                        for a in acts:
                            if not B[a][w]:break
                            w ^= a
                        else:continue
                        break
                    else:uniform.append(acts)
                    t['word_domains']+=1
                assert uniform==[(z,)*k]
    for x,y in combinations(V[1:],2):
        if B[x][y]:continue
        z=x^y
        t['unordered_pairs']+=1
        domain=[w for w in V if B[z][w]]
        assert {B[x][w] for w in domain}=={0,1}
        for w in V:
            result=turn(y,turn(x,w))
            assert result==turn(x,turn(y,w))
            assert B[w][result]==B[z][w]
            t['pair_input_cases']+=1
            if B[z][w]:
                hit=[a for a in (x,y) if B[a][w]]
                assert len(hit)==1 and result==make(hit[0],w)
                assert make(y,make(x,w))==0==make(x,make(y,w))
                t['unique_hits']+=1
            else:
                assert result==(w^z if B[x][w] else w)
        assert not any(all(turn(a,w)==turn(y,turn(x,w)) for w in domain) for a in V)
    return dict(n=n,**t)
print(json.dumps(dict(status="PASS",runs=[run(4),run(6)]),indent=2))
