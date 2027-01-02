"""Literal actor checks and independent subset enumeration of the cut certificate."""
import json,itertools,random
from collections import Counter
from check_order import verify
import temporal as T

def span(rows):
    S={0}
    for x in rows:S|={v^x for v in S}
    return S

def act(A,x):
    return sum((bin(a&x).count('1')%2)<<i for i,a in enumerate(A))

def mat(rows,k):
    return tuple(sum(((v>>i)&1)<<j for j,v in enumerate(rows)) for i in range(k))

def defect(A,R,cut):
    # Solve for the projected piece v with Rv zero on erased edges,
    # and Rv=RAv elsewhere. No inverse or rank routine is used here.
    return sum(act(R,x)==((act(R,act(A,x))>>cut)<<cut) for x in range(1<<len(A)))

def independent_traps():
    # All 4x4 operators satisfying the one-pair lemma, for a fixed nonzero sum.
    count=0
    dist=Counter()
    for A in itertools.product(range(16),repeat=4):
        if len(span(A))<4 or len(span([v^(1<<i) for i,v in enumerate(A)]))<8:continue
        R,c,_=T.trap(A,1,1)
        assert len(span(R))==16 and act(mat(R,4),15)==1
        f=defect(A,R,c)
        assert f>=2
        count+=1
        dist[f]+=1
    return count,dict(sorted(dist.items()))

def controls():
    # A single pass trying to swap two U columns makes a duplicate column.
    I=(1,2,4)
    G=(1,4,2)
    assert len(span([1,4,4]))==len(span([1,2,2]))==4
    path=T.interpolate(I,G,1,[2,4])
    assert all(len(span(M))==8 for M in path)
    # The same valid prefix has both a singular and a safe continuation.
    A=(2,4,0,0)
    R,c,_=T.trap(A,1,1)
    safe=next(list(B) for B in itertools.permutations(range(1,16),4)
              if len(span(B))==16 and act(mat(B,4),15)==1 and
              all(defect(A,B,j)==1 for j in range(5)))
    return dict(swap=path,A=A,z=1,trap=R,cut=c,kernel_size=defect(A,R,c),safe=safe)

rng=random.Random(314159)
def basis(n):
    B=list(T.eye(n))
    for _ in range(n*5):
        i,j=rng.sample(range(n),2)
        B[i]^=B[j]
    rng.shuffle(B)
    return B

def all_five():
    # With the first block fixed, exhaust all complementary ordered Y
    # bases, independent q and z in their span, and both return orders.
    count=0
    for Y in itertools.product(range(8,32),repeat=2):
        if len(span([1,2,4]+list(Y)))!=32:continue
        for q,z in itertools.permutations(Y+(Y[0]^Y[1],),2):
            for R in ([q,z^q],[z^q,q]):
                verify(T.compile_path(1,[2,4],list(Y),[q],z,R))
                count+=1
    assert count==4608
    return count

def narrow():
    count=0
    for t in range(1,7):
        for _ in range(5):
            k=2*t+1
            n=2*k+1
            b,*axes=basis(n)
            U,Y=axes[:k],axes[k:]
            R=list(T.mul(basis(k),Y))
            z=T.total(R)
            Q=T.add_independent([z],T.mul(basis(k),Y),t)
            p=T.compile_path(b,U,Y,Q,z,R)
            verify(p)
            assert p['turns']==2*(15*t+14)
            # Check the advertised slot labels, independently of the compiler.
            a=b
            seen=[]
            for edges in [U,Y]:
                for d in edges:
                    a^=d
                    seen.append(a)
                a=b
                seen.append(a)
            a=b^z
            seen+=Q+[a]
            for d in [b]+U+U[::-1]+[b]:seen.extend([a^d,a])
            for d in R:
                a^=d
                seen.append(a)
            assert seen==p['masks'][1:]
            count+=1
    return count

def arbitrary(history,F):
    b=1
    a=history[-1][0]
    n=len(F)
    if rng.randrange(4)==0:
        return tuple([a]+T.add_independent([a],basis(n),n-1))
    d=a^F[0]
    u=T.row(d,T.inverse(F))
    v=rng.randrange(1<<n)
    v^=T.solve([b,u],[1^T.dot(v,b),T.dot(v,u)])
    return T.plus(F,T.outer(v,d,n))

def audit():
    hist=Counter()
    rows=[]
    for t in range(2,9):
        for method in [T.greedy]+[arbitrary]*3:
            r=T.challenge(t,method)
            hist['outside' if r['cut'] is None else 'cut']+=1
            hist['large' if r['initial']>t else 'small']+=1
            if r['cut'] and t<=6:
                assert defect(r['table'],r['return_basis'],r['cut'])==1<<r['nullity']
                hist['enumerated']+=1
            if method==T.greedy:rows.append(r)
    return dict(counts=dict(hist),greedy=rows)

print(json.dumps(dict(controls=controls(),five=all_five(),narrow=narrow(),wide=audit(),operators=independent_traps()),indent=2))
