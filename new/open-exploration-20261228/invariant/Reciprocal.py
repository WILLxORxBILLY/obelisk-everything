"""Reciprocal.md, from path multiplication and dual-number matrix products."""
from itertools import product

def rank(rows):
    piv = {}
    for v in rows:
        while v:
            i = v.bit_length()
            if i not in piv:
                piv[i] = v
                break
            v ^= piv[i]
    return len(piv)

def reach(x, generators, mul):
    found = {x}
    work = [x]
    while work:
        t = work.pop()
        for g in generators:
            u = mul(t, g)
            if u not in found:
                found.add(u)
                work.append(u)
    return found

def path_test():
    # Encode paths as their successive vertices.
    names = ['e', 'f', 'ef', 'fe', 'efe', 'fef']
    e, f, u, v, p, q = [1 << i for i in range(6)]
    def mul(x, y):
        z = 0
        for i, a in enumerate(names):
            for j, b in enumerate(names):
                if x>>i & y>>j & 1 and a[-1]==b[0] and len(a)+len(b)<=4:
                    z ^= 1 << names.index(a+b[1:])
        return z
    def view(x):
        return (x&(p|q)).bit_count()%2
    X, F, V = letters = (u^p, f, v)
    words = sorted(reach(e^f, letters, mul))
    assert len(words)==8
    rows={x:sum(view(mul(x,t))<<i for i,t in enumerate(words)) for x in words}
    assert rank(rows.values())==6 and len(set(rows.values()))==8
    for x,y in product(words,repeat=2):
        assert view(mul(x,y))==view(mul(y,x))
        assert not view(mul(x,x))
    assert mul(X,F)==u
    assert reach(X,letters,mul)=={X,u,p,0} and reach(u,letters,mul)=={u,p,0}
    assert rows[X]==rows[u]^rows[p]
    assert all(mul(X,t)==mul(u,t) for t in set(words)-{e^f})
    assert all((view(x) and view(mul(x,V)))==(x==X) for x in [0,X,u,p])
    L=e^f^V
    enlarged=reach(e^f,letters+(L,),mul)
    assert mul(L,L)==e^f and mul(X,L)==u and mul(u,L)==X
    assert X in reach(u,letters+(L,),mul) and L not in words
    assert rank(enlarged)==rank(words)==6
    for t in enlarged:
        assert rank([*rows.values(),sum(view(mul(t,w))<<i for i,w in enumerate(words))])==6
    print('one new involution restores X, enlarged rank',rank(enlarged))
    print('path algebra, words',len(words),'Hankel rank',rank(rows.values()),
          'reachable 4 -> 3, rank 2 -> 2, affine cost 2')

def operations(n):
    # A matrix is a pair of tuples of binary rows, constant and d parts.
    zero = (0,)*n
    def outer(a,z):
        return tuple(z if a>>i&1 else 0 for i in range(n))
    def prod(A,B):
        def row(x):
            r=0
            while x:
                bit=x & -x
                r ^= B[bit.bit_length()-1]
                x ^= bit
            return r
        return tuple(map(row,A))
    def mul(s,t):
        a,b=s
        c,d=t
        return prod(a,c),tuple(x^y for x,y in zip(prod(a,d),prod(b,c)))
    def view(s):
        return sum((x>>i)&1 for i,x in enumerate(s[1]))%2
    return zero,outer,mul,view

def families(n):
    zero,outer,mul,view=operations(n)
    rows=range(1,1<<n)
    tests=0
    for mask in range(1,1<<len(rows)):
        delta={i for i in rows if (mask>>(i-1))&1}
        if rank(delta)!=n: continue  # Coordinates are taken in span(delta).
        for w in delta:
            T={w^v for v in delta}
            z=min(T-{0}, default=0)
            c=(z&-z) if z else 1
            def R(v):
                return zero,outer(c,v)
            X=R(w)
            Y=outer(w&-w,z),zero
            letters={X,Y} | {(outer(a,b),zero) for a in rows for b in T if b}
            assert reach(X,letters,mul)=={R(v) for v in T|{w}}
            assert reach(mul(X,Y),letters,mul)=={R(v) for v in T}
            if z:
                for a in rows:
                    probe=outer(a,z),zero
                    for v in rows:
                        assert view(mul(R(v),probe))==(a&v).bit_count()%2
            else:
                assert view(X)==1
            tests+=1
    print('difference families in dimension',n,'with marked w',tests)

def bounded(n):
    zero,outer,mul,view=operations(n)
    I=tuple(1<<i for i in range(n))
    def shear(i,j):
        return tuple(v^((1<<j) if k==i else 0) for k,v in enumerate(I)),zero
    R=lambda v:(zero,outer(1,v))
    X,Y=R(1),(outer(1,2),zero)
    P=[shear(1,0)]
    if n>=3:
        P.extend([(I[:1]+I[2:]+I[1:2],zero),shear(1,2)])
    letters=[X,Y]+P
    allrows={R(v) for v in range(1<<n)}
    assert reach(X,letters,mul)==allrows
    assert reach(mul(X,Y),letters,mul)==allrows-{X}
    # Backward precomposition on suffixes finds actual witnesses in P Y P.
    rights=reach(Y,P,mul)
    assert len(rights)==(1<<n)-2
    B=outer(1,3),zero
    assert B in rights
    probes=reach(B,P,lambda x,y:mul(y,x))
    columns={1}|{1^(1<<i) for i in range(1,n)}
    assert rank(columns)==n
    selected={(outer(a,3),zero) for a in columns}
    assert selected<=probes
    assert {t for t in allrows if all(view(mul(t,s)) for s in selected)}=={X}
    print('letters',len(letters),'rows',len(allrows),'surviving',len(allrows)-1,'tests',n)

if __name__=='__main__':
    path_test()
    for n in range(1,4): families(n)
    for n in range(2,9): bounded(n)
