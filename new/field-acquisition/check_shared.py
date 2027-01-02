"""Independent truth tables, dependency witnesses and literal actor checks."""
from itertools import product, combinations
from random import Random
import json
from shared import Shared, attack, price, previous, eye, dot, row, rank, col, test
from check_order import verify
from check_reach import random_dir
from reach_game import greedy

def projections():
    count=0
    for u,r,q,t,swap in product(range(2),repeat=5):
        # Coordinates H,d,R. Brute force every quotient input at both cuts.
        x,y=2,4
        edges=[(x,q),(y,t)]
        if swap:edges.reverse()
        edges.append((7,0))
        images=[]
        for v in range(8):
            a=v^((2*u+4*r)*(v&1))
            state=[]
            for d,z in edges:
                a^=(z+2*u+4*r)*dot(d,v)
                state.append(a)
            assert a==v^(q*dot(x,v))^(t*dot(y,v))
            images.append(state)
        ok=all(len(set(s))==8 for s in zip(*images))
        assert ok==((not u or q) and (not r or t))
        count+=1
    return count

def small():
    trials=0
    for m in range(3,7):
        U=list(eye(m+1))[1:]
        X=[1]+U
        for q in range(1,1<<m):
            for j,prior in product(range(m+1),[0,1]):
                s=Shared(1,X,U,2*m+1)
                s.play(q<<(m+1),j,0,1,prior,entrance=True)
                verify(s.finish())
                trials+=1
    return trials

def adversary():
    # Every assignment of initial inverse tests and all w evaluations.
    count=escape=0
    for m in range(2,9):
        for x,w in product(range(1<<(m+1)),range(1<<m)):
            hits=w|((1^(w.bit_count()&1))<<m)
            assert hits and (x^hits)!=(1<<(m+1))-1 or x!=(1<<(m+1))-1
            count+=1
            escape+=(x^hits)==(1<<(m+1))-1
        # Reachable transvection F=I+e2 u1, followed by w killing U.
        # Actual load and commitment on a basis, then evaluate both inverses.
        n=2*m+1
        U=list(eye(m+1))[1:]
        X=[1]+U
        y=1<<(m+1)
        def inv(f):
            f=f^(4 if f&2 else 0)
            return f^((1|y) if dot(1^y,f) else 0)
        for j in range(m+1):
            for prior in (0,1):
                d,f,*_=test(1,U,X,y,j,prior)
                assert dot(d,inv(f))==int(not prior or j<m)
    return dict(assignments=count,escape_without_prior=escape)

def sharing():
    # Exhaustive dynamic program over nonincreasing slot widths.
    from functools import lru_cache
    @lru_cache(None)
    def value(i,s):
        # maximum 4*additional wins minus future sweep dimensions
        return max([0]+[4*l-s+value(i+l,n)
               for l in range(1,(s-i)//2+1) for n in range(i+l,s+1)])
    for k in range(2,81):
        assert value(0,k)<=k
        if k%2==0:assert value(0,k)==k
    return value.cache_info().currsize

def windows():
    # Nonzero labels in dimension three, with a final scheduled read distinct
    # from b. Reverse rank gives pivots. Compare with the full solution set
    # of every homogeneous coordinate system by literal XOR.
    count=0
    for word in product(range(1,8),repeat=4):
        ends=(1,)+word+(1,)
        edges=[a^b for a,b in zip(ends,ends[1:])]
        if not all(edges):continue
        pivots={i for i in range(5) if rank(edges[i:])==rank(edges[i+1:])}
        rel={((c&-c).bit_length()-1) for c in range(1,32) if row(c,edges)==0}
        assert pivots==rel and len(rel)==5-rank(edges)
        count+=1
    return count

def paths():
    from check_reach import rng as random_source
    rand=Random(23192)
    random_source.seed(9914)
    out=[]
    for k in (9,10,13,15,24,32,45):
        B=list(eye(2*k+1))
        for _ in range(10*k):
            i,j=rand.sample(range(len(B)),2)
            B[i]^=B[j]
        state=random_source.getstate()
        policy=random_dir if k%2 else greedy
        a=attack(k,policy)
        random_source.setstate(state)
        z=attack(k,policy,narrow_basis=B)
        assert z['turns']==price(k)['small']
        verify(z)
        out.append([k,a['observations'],a['restore_rank'],z['turns']])
    for k in range(1,1001):
        assert previous(k)['observations']-price(k)['observations']==len(price(k)['blocks'])
    return out

if __name__=='__main__':
    print(json.dumps(dict(cuts=projections(),traces=small(),wide=adversary(),
        states=sharing(),windows=windows(),paths=paths()),indent=2))
