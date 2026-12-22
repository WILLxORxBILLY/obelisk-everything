"""Small exact checks. Does not enumerate historical words or all expression trees."""
from itertools import product, combinations
from functools import lru_cache
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "continuation"))
from experiment import A,B,S,T,ZERO,V,combine,silent,chart,charge,returning

def live(x,y):
    return int(not silent(x,y))

def bits(x,probes):
    return tuple(live(x,p) for p in probes)

def xor(u,v):
    return tuple(x^y for x,y in zip(u,v))

def ref(i):
    return (0,i,1,1)

def witness():
    pts=list(product(range(-2,3),repeat=4))
    probes=(A,B,S)
    codes={bits(x,probes) for x in pts}
    goal=xor(bits(S,probes),bits(T,probes))
    assert goal==(0,0,1) and goal not in codes
    assert codes=={(0,0,0),(0,1,1),(1,0,1),(1,1,0),(1,1,1)}
    # Every pair of point probes in this sample can be matched.
    for p,q in combinations(pts,2):
        wanted=xor(bits(S,(p,q)),bits(T,(p,q)))
        assert any(bits(u,(p,q))==wanted for u in (ZERO,p,q,A,S,T))
    def composite(x):
        return live(x,S)^live(x,A), live(x,T)^live(x,B)
    assert xor(composite(S),composite(T))==(1,1)
    assert (1,1) not in {composite(x) for x in pts}
    print('625 points, 195000 pairs of ordinary probes. Two composite probes exclude every sample.')
    print('Three-probe codes', sorted(codes), 'recursive question',goal)

def menu():
    menu=tuple(range(-2,13,2))
    for k in range(-50,51):
        z=combine(k,S,T)
        assert z==ref(k)
        if k%2==0:
            assert charge(z)==charge(ref(0))
        assert all((not live(z,ref(i)))==(i==k) for i in range(-50,51))
        # Read a recursive comparison against one common history. Even size
        # needs no correction. An odd list adds a permanently live probe.
        for mask in range(1<<len(menu)):
            subset=[n for j,n in enumerate(menu) if mask>>j&1]
            if not subset:
                ans=live(z,ZERO)
            else:
                ans=sum(live(z,ref(i)) for i in subset)%2
                if len(subset)%2:
                    ans ^= live(z,S)
            assert ans==(k in subset)
    print('101 joined endpoints, 10201 reference comparisons, 25856 subset answers passed.')
    for i,k in enumerate(menu):
        z=combine(k,S,T)
        answer=''.join(str(sum(live(z,ref(j)) for m,j in enumerate(menu) if m>>b&1)%2)
                       for b in (2,1,0))
        assert int(answer,2)==i
        count=returning(chart(k,A),chart(k,V))
        assert count==1+2*(2+k)**2
        print('k = %2d    code %s    returning profiles %d' % (k,answer,count))

@lru_cache(None)
def best(mask,kind):
    if mask & (mask-1)==0:
        return 0
    sub=(mask-1)&mask
    cost=999
    while sub:
        other=mask^sub
        if kind!='single' or min(bin(sub).count('1'),bin(other).count('1'))==1:
            step=min(bin(sub).count('1'),bin(other).count('1')) if kind=='work' else 1
            cost=min(cost,step+max(best(sub,kind),best(other,kind)))
        sub=(sub-1)&mask
    return cost

def costs():
    for n in range(1,11):
        mask=(1<<n)-1
        got=tuple(best(mask,t) for t in ('single','reply','work'))
        assert got==(n-1,(n-1).bit_length(),n-1)
    print('All binary splits through 10 candidates passed. At 8 candidates,')
    print('ordinary depth, recursive depth, worst-case expanded comparisons =',
          [best(255,t) for t in ('single','reply','work')])

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    witness()
    menu()
    costs()
