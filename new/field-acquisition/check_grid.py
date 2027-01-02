"""Cross-check synthesis, scalar projections, quotient paths and literal actors."""
import json
from random import Random
from itertools import product
from collections import Counter
from grid import *
from grid_game import attack,greedy
from check_order import verify
from minimum import search,first,solve_menu
from hidden import price
rng=Random(26831)

def base():
    short=0
    for m in range(1,5):
        for cal in product(*(range(i+1) for i in range(m))):
            for h in [1,2]:
                assert not search(1,cal,h)
                short+=1
    result=first(1,3,5)
    assert result['m']==5
    result['calendars_times_budgets']=short
    w=result['words']
    cal=result['calendar']
    result['separate_solver']=[price(n,w,cal)['turns'] for n in (3,5)]
    assert result['separate_solver']==[12,14]
    return result

def bit(x,y):return bin(x&y).count('1')%2

def scalar():
    m=10
    X=list(eye(m+1))
    y=2<<m
    F=Grid(1,X[1:],X[1:],y,X)
    tests=[(i,h,*F.pair(i,h)) for i,h in F.indices()]
    assert len(set(tuple(F.edges(i,h)) for i,h in F.indices()))==len(tests)
    def valid(w,v,q,D,C):
        def apply(t):
            if bit(q<<1,t):t^=y
            if bit(1^y,t):t^=w
            if bit(2,t):t^=v
            return bit(D[0],t)+2*bit(D[1],t)
        return len({0,*map(apply,C)})==3
    paths=Counter()
    for q in range(1,1<<m):
        w,v,t,hit,s=F.select(plus(eye(m+2),outer(y,q<<1,m+2)))
        assert t==q and bit(w,y) and bit(v,y) and w&1 and not v&2
        assert all(valid(w,v,q,d,c) for i,h,d,c in tests)
        paths[str(hit)]+=1
    # All effective w,v projections, including the star. Anchors never enter.
    all_pairs=escape=0
    for a,b in product(range(256),repeat=2):
        w,v=1^(2*a)^y,(b&1)^((b>>1)<<2)^y
        if all(valid(w,v,0,d,c) for i,h,d,c in tests[1:]):
            escape+=1
            assert not valid(w,v,0,*tests[0][2:])
        all_pairs+=1
    assert escape>0
    return dict(tests=len(tests),small_checks=len(tests)*1023,selected=paths,
                wide_cases=all_pairs,escape_without_anchor=escape)

def quotient():
    # Directly add row multiples. No reliance on the interpolation routine.
    def reach(edges):
        S={(1,2)}
        for d in edges:
            S={(x,y) for a,b in S for x in (a,a^d) for y in (b,b^d) if x and y and x!=y}
        return len(S)
    assert all(reach(x)==6 for x in ((1,2,1),(2,1,2),(1,3,1),(1,2,3)))
    assert max(reach(x) for x in product(range(1,4),repeat=2))==4
    return [4,6]

def universal3():
    # Exact reachable quotient sets for every ordered list through four edges.
    # Quotient matrices are row triples. Require linear independence directly.
    def step(states,d):
        out=set()
        for a,b,c in states:
            for x,y,z in product((a,a^d),(b,b^d),(c,c^d)):
                if x and y and z and len({x,y,z})==3 and x^y^z:out.add((x,y,z))
        return out
    I={(1,2,4)}
    layer=[I]
    best=[]
    for i in range(4):
        layer=[step(x,d) for x in layer for d in range(1,8)]
        best.append(max(map(len,layer)))
    assert best[-1]<168
    for e in [0,4]:
        seq=[1,2,4,2,1] if e else [1,2,4,6,1]
        Y=I
        for d in seq:Y=step(Y,d)
        assert len(Y)==168
    return best+[168]

def dp():
    # Charge at least 3m per block plus 14 per retained error.
    costs={9:bill(9)['observations']}
    for m in range(10,1001):
        costs[m]=3*m+min(14*i+costs[m-i] for i in range(1,batch(m)+1))
        assert costs[m]==bill(m)['observations']
    return costs[1000]

def decode():
    m=10
    V=list(eye(12)[1:])
    # Minimum dimension for a delayed hyperplane at m=10. Use all unit tests
    # with a common pivot to ensure the candidate sets really overlap.
    tests=[2]+[2^(4<<i) for i in range(m-1)]
    tags=codes(V,tests)
    assert len(set(sum((list(t) for t in tags),[])))==3*m
    seen=set()
    for x in range(1,1<<(len(V)-1)):
        normal=x<<2
        for i,f in enumerate(tests):
            z=next(t for t in tags[i] if not bit(t,normal))
            K=kill(V,f)
            e=row(signal(len(K),col(K,normal)),K)
            assert not (bit(e,f) or bit(z,f) or bit(e,normal))
            seen.add((z,e))
    assert len(seen)==m*1023
    return len(seen)

def random_dir(F,I,a,b,H):
    d=row(a^row(b,F),I)
    v=rng.getrandbits(len(F))
    return v^solve([b,d],[1^dot(b,v),dot(d,v)])

def paths():
    out=[]
    for k in (1,9,10,13,15,21,32):
        B=list(eye(2*k+1))
        for _ in range(6*k):
            i,j=rng.sample(range(len(B)),2)
            B[i]^=B[j]
        policy=greedy if k%2 else random_dir
        state=rng.getstate()
        record=attack(k,policy)
        rng.setstate(state)
        path=attack(k,policy,narrow_basis=B)
        verify(path)
        assert path['turns']==record['small']
        out.append(dict(policy=policy.__name__,**record))
    return out

def mixed():
    counts=Counter()
    for m in (10,13,16,21,30,37):
        n=2*m+1
        for choice in (0,1):
            s=Compact(1,list(eye(m+1)),list(eye(m+1)[1:]),n)
            l,j=shape(m)
            for i in range(batch(m)):
                a,p,old=[(0,j+1,False),(-1,0,False),(2,m-1,True),(0,1,False),
                         (l,1,False),(0,0,False)][i%6]
                y=(2<<(m+i))^rng.getrandbits(m+i+1)
                s.play(y,a,p,choice,rng.randrange(1,1<<(len(s.W)-1)),old)
                counts['old' if old else 'column'+str(choice)]+=1
            verify(s.finish())
    return counts

if __name__=='__main__':
    for m in range(10,201):
        l,j=shape(m)
        assert (l+j-1)**2<4*(m-1)<=(l+j)**2
        table(m)
    print(json.dumps(dict(base=base(),quotient=quotient(),rank3_support=universal3(),dp1000=dp(),grid=scalar(),
              codes=decode(),mixed=mixed(),paths=paths()),indent=2))
