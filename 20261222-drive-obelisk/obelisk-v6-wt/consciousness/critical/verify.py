"""Exact integer checks. Uses Python 3.9+ and no third-party packages."""
from itertools import combinations, product
from collections import Counter
from math import comb
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from search import dot

def wt(x):
    return bin(x).count("1")

def B(x,y):
    # The four-name pairing extended to even n.
    return ((wt(x)&1)*(wt(y)&1)) ^ dot(x,y)

def turn(x,q):
    return x^q if B(q,x) else x

def closure(start,axes):
    reach=set(start)
    todo=list(start)
    while todo:
        x=todo.pop()
        for q in axes:
            y=turn(x,q)
            if y not in reach:
                reach.add(y)
                todo.append(y)
    return reach

def span(rows):
    s={0}
    for q in rows:
        if q not in s:s |= {x^q for x in s}
    return s

def partition(size,axes,answer):
    # Direct refinement using one record per input. No rank computation.
    cls=[answer(x) for x in range(size)]
    while True:
        yield cls
        ids={}
        cls=[ids.setdefault((cls[x],*(cls[turn(x,q)] for q in axes)),len(ids))
             for x in range(size)]

def ranks(j,axes):
    r={j}
    while True:
        yield len(span(r))
        r|={q for q in axes if any(B(u,q) for u in r)}

def balls():
    # All subsets of size at most four of the 15 active labels, for every read axis.
    trials=0
    for k in range(5):
        for axes in combinations(range(1,16),k):
            for j in range(1,16):
                parts=partition(16,axes,lambda x:B(j,x))
                predicted=ranks(j,axes)
                prev=0
                for _ in range(k+2):
                    classes=Counter(next(parts))
                    assert len(classes)==next(predicted)
                    assert len(set(classes.values()))==1
                    trials+=1
                    if len(classes)==prev: break
                    prev=len(classes)
    print('Arbitrary named menus of size 0 to 4 in dimension 4, all 15 nonzero read axes.')
    print('Direct partitions match rank and equal multiplicities in',trials,'horizon checks.')

def examples():
    cases=Counter()
    for extra in range(16):
        axes=tuple(sorted({1,2,4,extra}-{0}))
        p=partition(16,axes,lambda x:B(7,x))
        sizes=tuple(len(set(next(p))) for _ in range(4))
        cases[sizes]+=1
        if extra==8:
            assert sizes==(2,4,16,16)
    assert cases=={(2,2,2,2):8,(2,4,8,16):6,(2,4,16,16):2}
    print('A,B,C plus a fourth permitted axis (0 means no addition):',sorted(cases.items()))
    for q in (0,7):
        axes=(1,2,4,8)+( (q,) if q else () )
        s=closure([0,1,2,4,8],axes)
        deltas={x^y for x,y in combinations(s,2)}
        assert deltas==set(range(1,16))
        it=partition(16,axes,lambda x:B(7,x))
        counts=tuple(len({part[x] for x in s}) for part in (next(it) for _ in range(3)))
        assert counts==(2,4,len(s))
        print('Four-name support',sorted(s),'records',counts,'required nonzero differences',len(deltas))
    # Exact linear critical width for the actual difference sets.
    subspaces={frozenset([0])}
    for _ in range(4):
        subspaces|={frozenset(span(list(U)+[x])) for U in subspaces for x in range(16)}
    assert len(subspaces)==67
    for axes,expect in [((1,2,4),(1,1,1)),((1,2,4,8),(1,2,4))]:
        it=partition(16,axes,lambda x:B(7,x))
        for d in expect:
            v=next(it)
            W={x^y for x,y in combinations(range(16),2) if v[x]!=v[y]}
            best=max(len(K) for K in subspaces if not (W & K))
            assert 16//best==2**d and len(W)==16-best
    print('All 67 candidate kernels and the complete difference sets agree.')

def weights(n,w):
    # On n+1 parity positions. All named turns generate permutations.
    # A w-set has odd overlap r with a k-set iff the move toggles it.
    reached={0,2}
    todo=[2]
    while todo:
        k=todo.pop()
        for r in range(max(0,w+k-n-1),min(w,k)+1):
            if not r%2:continue
            new=k+w-2*r
            if new not in reached:
                reached.add(new)
                todo.append(new)
    return reached

def scales():
    print('n | named charges with silence | plus ABC | future records at depths 0,1,2 on full space')
    for n in range(4,13,2):
        A=[1<<i for i in range(n)]
        V=range(1<<n)
        j=7
        D=1<<(n-1)
        mask=D-1
        base=closure([0]+A,A)
        assert base=={x for x in V if wt(x)<=2}
        enlarged=closure([0]+A,A+[j])
        assert len(enlarged)==1<<n
        for x in V:
            assert B(mask,x)==int(bool(D&x))
            for axis in A:
                # Basis swap identity in the parity embedding.
                y=turn(x,axis)
                assert (y^x) in (0,axis)
                assert bool(y&axis)==bool(wt(x)%2)
                assert bool(wt(y)%2)==bool(x&axis)
                assert B(mask,turn(y,D))==int(bool(axis&x))
        # The single predicate from the original three-probe perspective.
        parts=partition(len(V),A,lambda x:B(j,x))
        counts=[len(set(next(parts))) for _ in range(3)]
        assert counts==[2,2**(n-2),2**n]
        print(n,len(base),len(enlarged),counts)
        for k in range(1,n+1):
            s=closure([0]+A,A+[(1<<k)-1])
            w=k+k%2
            reachable_weights=weights(n,w)
            assert len(s)==sum(comb(n+1,r) for r in reachable_weights)
            assert {wt(x)+wt(x)%2 for x in s}==reachable_weights
            if n<=8:
                actual={x^y for x,y in combinations(s,2)}
                assert (len(actual)==2**n-1)==(n==4 or 4<=w<n or w==n and n in (6,8))
                # Calculated from actual data, not an assumption of all words.
                if k==3:
                    for label in range(1<<n):
                        expected=[B(7,label)]
                        for a in A:expected.append(B(7,turn(label,a)))
                        assert expected[1:4]==[expected[0]]*3
            assert (len(s)==2**n)==(w%4==0 and (w<n or n==4))
    for n in (4,6,8):
        A=[1<<i for i in range(n)]
        for q in range(1,1<<n):
            s=closure([0]+A,A+[q])
            w=wt(q)+wt(q)%2
            assert len(s)==sum(comb(n+1,r) for r in weights(n,w))
    print('All 333 nonzero additional axes tested in dimensions 4, 6, 8.')
    total=0
    for n in range(4,101,2):
        for w in range(2,n+1,2):
            reached=weights(n,w)
            if w==2:
                assert reached=={0,2}
            elif w==n:
                assert reached=={0,2,n}
            elif w%4==2:
                assert reached=={0,*range(2,n+1,4)}
            full=(len(reached)==n//2+1)
            assert full==(w%4==0 and (w<n or n==4))
            total+=1
    print('Single additional axis criterion holds for',total,'even (dimension,weight) choices through dimension 100.')

def outside():
    # Build the standard alternating plane sum. Enumerate quotient classes
    # directly, then compare with the affine formula for one-step collisions.
    for n in range(2,9,2):
        V=range(1<<n)
        low=sum(1<<i for i in range(0,n,2))
        def pair(x,y):return dot(((x&low)<<1)|((x>>1)&low),y)
        for t in range(1,n//2+1):
            J=span([1<<(2*i) for i in range(t)])
            def flag(x):return bool(x & sum(2<<(2*i) for i in range(t)))
            axes=[q for q in V if flag(q)]
            cls=[int(flag(x)) for x in V]
            sizes=[len(set(cls))]
            for step in (1,2):
                groups={}
                cls=[groups.setdefault((cls[x],*(cls[x^q] if pair(x,q) else cls[x] for q in axes)),len(groups)) for x in V]
                sizes.append(len(groups))
                if step==1:
                    for x in V:
                        actual={x^y for y in V if cls[x]==cls[y]}
                        want={j for j in J if not pair(j,x)} if flag(x) else {0}
                        assert actual==want
            assert sizes==[2,2**(n-t)+(2**t-1)*2**(n-2*t+1),2**n]
            print('All outsider axes. n=%d t=%d'% (n,t),sizes)

def ports():
    # Eight-port representation: even subsets identified with their complements.
    def canon(x):return min(x,x^255)
    V={canon(x) for x in range(256) if wt(x)%2==0}
    E={canon((1<<i)^(1<<j)) for i,j in combinations(range(8),2)}
    assert len(V)==64 and len(E)==28
    roots=Counter()
    for j in V-{0}:
        active={q for q in E if dot(j,q)}
        assert span(active)==V
        profiles={tuple(dot(j,x^q if dot(q,x) else x) for q in E) for x in V}
        assert len(profiles)==64
        roots[len(active)]+=1
    assert roots=={12:28,16:35}
    print('Eight ports, 28 elementary choices. All 63 nonzero root questions distinguish 64 inputs after one unspecified turn.',dict(roots))

def budgets():
    # Each round permits unlimited singleton turns, then optionally one ABC.
    # Compare the actual closure layer by layer, not just the final orbit.
    print("n | occupied labels by ABC budget | first n bits | first full support")
    for n in range(4,17,2):
        Q=[1<<i for i in range(n)]
        X=closure([0]+Q,Q)
        sizes=[]
        for b in range(n//2):
            k=2*b+2
            assert X=={x for x in range(1<<n) if wt(x)<=k}
            sizes.append(len(X))
            if n<=10:
                W={u^v for u,v in combinations(X,2)}
                assert W=={v for v in range(1,1<<n) if wt(v)<=2*k}
                # Enumerate all histories of length at most two, without any
                # more ABC turns. A single outside question must suffice.
                parts=partition(1<<n,Q,lambda x:B(7,x))
                p=next(parts);p=next(parts);p=next(parts)
                assert len({p[x] for x in X})==len(X)
            if b<n//2-1:
                X=closure(X|{turn(x,7) for x in X},Q)
        first=next(i for i,m in enumerate(sizes) if m>2**(n-1))
        assert first==(n+3)//4-1 and sizes[-1]==1<<n and sizes[-2]<(1<<n)
        print(n,sizes,first,len(sizes)-1)
    trials=0
    for n in range(4,1001,2):
        # Count even subsets of n+1 positions, independently count
        # ordinary words of length n through the same even weight.
        s=1
        c=1
        even=1
        for k in range(1,n+1):
            prev=c
            c=c*(n-k+1)//k
            s+=c
            if k%2==0:
                even+=c+prev
                assert even==s
                assert (s>2**(n-1))==(2*k>=n)
                assert (s==2**n)==(k==n)
                trials+=1
    print('Exact integer threshold checks through 1,000 names:',trials)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    examples()
    budgets()
    scales()
    outside()
    ports()
    balls()
