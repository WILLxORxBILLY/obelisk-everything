"""All 2^15 displays, reduced by changes of basis on probes.
Product IDs are dual coordinates. A pairing is evaluated by binary dot product.
"""
from itertools import permutations
from collections import Counter
# The independent checker imports only the combinatorics.

V=frozenset(range(1,16))
def hit(x,y):
    return (x & y).bit_count()%2
P={x:frozenset(y for y in V if hit(x,y)) for x in V}

def span(T):
    U={0}
    for t in T:
        U.update({u^t for u in U})
    return U

def orbit(Y):
    # The elementary additions generate GL over the binary field.
    seen=set([Y])
    todo=[Y]
    while todo:
        T=todo.pop()
        for i,j in permutations([1,2,4,8],2):
            S=frozenset(y^j if y&i else y for y in T)
            if S not in seen:
                seen.add(S)
                todo.append(S)
    return seen

def forced(Y,x):
    U=span(Y-P[x])
    return any(all((y^u) in Y for u in U) for y in Y&P[x])

def cuts(m):
    return {x:sum(m[y] for y in P[x]) for x in V}

def lp(Y,L,omissions):
    import z3
    shared={y:z3.Real('m%d'%y) for y in V-L}
    s=z3.SolverFor('QF_LRA')
    for b in omissions:
        m=shared | {y:z3.Real('t%d_%d'%(b,y)) for y in L}
        C=cuts(m)
        s.add(*[m[y]>=1 if y in Y else m[y]<=0 for y in V])
        s.add(*[v>=0 for v in C.values()])
        s.add(C[b]==0)
    result=s.check()
    assert result!=z3.unknown
    return result==z3.sat

def locked(Y,F):
    return frozenset(y for y in V if all(hit(x,y)==(y in Y) for x in F))

def obstruction(Y,F):
    # Close a chosen set of hidden probes under unanimity of its voters.
    # Intersecting with one more voter condition produces every such alphabet.
    A={V}
    for y in locked(Y,F):
        agree=P[y] if y in Y else V-P[y]
        A.update({T&agree for T in A})
    for T in sorted(A,key=lambda t:(-len(t),sorted(t))):
        L=locked(Y,T)
        if L and lp(Y,L,V-T):
            return T,L
    return None

def analyze():
    seen=set()
    counts=Counter()
    classes=Counter()
    for mask in range(1,1<<15):
        Y=frozenset(y for y in V if mask>>(y-1)&1)
        if Y in seen:
            continue
        O=orbit(Y)
        seen.update(O)
        F=frozenset(x for x in V if forced(Y,x))
        U=frozenset(x for x in V if P[x]&Y)
        assert (F==U)==(len(span(Y))==1+len(Y))
        for x in V:
            assert (x in F) != lp(Y,V,[x])
        stop=obstruction(Y,F)
        affine=any(not any(y^u in Y for y in Y) for u in Y)
        period=any(all(y^u in Y for y in Y) for u in V)
        assert stop or (F and not affine and not period)
        kind=('blocked' if not F else 'ambiguous' if stop else
              'direct' if not locked(Y,F) else 'learn')
        counts[kind]+=len(O)
        classes[kind]+=1
        print('%04x'%mask,len(Y),len(O),len(F),len(locked(Y,F)),kind,
              int(affine),int(period),sorted(stop[1]) if stop else '-',flush=True)
    assert len(seen)==32767
    print('display counts',dict(counts),'orbit counts',dict(classes))

if __name__=='__main__':
    print('Z3',z3.get_version_string())
    analyze()
