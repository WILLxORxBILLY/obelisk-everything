#!/usr/bin/env python3
"""Independent exact Gram identities for the U(4) kernel table in the audit.

Standard library only. Pauli tensor basis P_i / 2, index 0 is I/2.
Matrices are real polynomial kernels in two separate vectors (w,z_1,...,z_15).
A key (a,b) is a pair of sorted monomials, a tuple listing each variable once
per occurrence. Single point polynomials use a single tuple as key.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import reduce
from itertools import product
from operator import xor

def require(condition):
    if not condition:
        raise ArithmeticError("Gram check failed")

def mix(*pairs):
    out = defaultdict(int)
    for c, f in pairs:
        for a, v in f.items():
            out[a] += c * v
    return {a:v for a,v in out.items() if v}

def cat(a,b):
    return tuple(sorted(a+b))

def mul(f,g,join=cat):
    out = defaultdict(int)
    for a,x in f.items():
        for b,y in g.items():
            out[join(a,b)] += x*y
    return dict(out)

def bilateral(a,b):
    return cat(a[0],b[0]),cat(a[1],b[1])

def outer(f,g):
    return {(a,b):x*y for a,x in f.items() for b,y in g.items()}

def inner(u,v):
    return mix(*((1,outer(x,y)) for x,y in zip(u,v,strict=True)))

def times(f,u):
    return [mul(f,g) for g in u]

def vec(*pairs):
    return [mix(*((c,f[i]) for c,f in pairs)) for i in range(15)]

# I, X, Y, Z in cyclic order. Entry is exponent of i in P_a P_b / P_(a xor b).
phase4 = ((0,0,0,0),(0,0,1,3),(0,3,0,1),(0,1,3,0))
phase = [[phase4[a//4][b//4]+phase4[a%4][b%4] for b in range(16)] for a in range(16)]

def accumulate(items, scale):
    real, imag = defaultdict(int), defaultdict(int)
    for key, power in items:
        (real,imag)[power%2][key] += 1 if power%4 < 2 else -1
    require(not any(imag.values()))
    return {a:v*scale for a,v in real.items() if v}

def trace_power(n):
    """tr((xy)^n), retaining all nonzero terms (total xor must vanish)."""
    def terms():
        for prefix in product(range(16),repeat=2*n-1):
            i = p = 0
            for j in prefix:
                p += phase[i][j]
                i ^= j
            key = tuple(sorted(prefix[::2])), tuple(sorted(prefix[1::2]+(i,)))
            yield key,p  # P_i P_i = I
    return accumulate(terms(),Q(4,2**(2*n)))

def traceless_power(n):
    """Coordinates of the traceless part of X^n in P_i/2."""
    def terms():
        for indices in product(range(1,16),repeat=n):
            i = p = 0
            for j in indices:
                p += phase[i][j]
                i ^= j
            if i:
                yield (i,tuple(sorted(indices))),p
    coords = [{} for _ in range(15)]
    for (i,key),c in accumulate(terms(),Q(1,2**(n-1))).items():
        coords[i-1][key] = c
    return coords

def check(name,K,expected):
    """Every nonzero entry checked for symmetry and block membership.
    Exact symmetric elimination with zero-pivot row check."""
    parts = defaultdict(set)
    for (a,b),v in K.items():
        require(v == K.get((b,a)))
        label = reduce(xor,a)
        require(label == reduce(xor,b))
        parts[label].add(a)
    rank = 0
    for part in parts.values():
        keys = sorted(part)
        M = [[Q(K.get((a,b),0)) for b in keys] for a in keys]
        for k,row in enumerate(M):
            require(row[k] >= 0)
            if not row[k]:
                require(not any(row[k:]))
                continue
            rank += 1
            for i in range(k+1,len(M)):
                if M[i][k]:
                    f = M[i][k]/row[k]
                    for j in range(k+1,len(M)):
                        M[i][j] -= f*row[j]
    require(rank == expected)
    print(f"{name}: exact PSD, rank {rank}, {len(K)} nonzero entries")

def substitute(K,forms):
    return mix(*((c,outer(forms[a],forms[b])) for (a,b),c in K.items()))

def main():
    t,q,g = (trace_power(n) for n in (1,2,3))
    t2 = mul(t,t,bilateral)
    t3,tq = mul(t2,t,bilateral), mul(t,q,bilateral)
    h2,e2 = (mix((Q(1,2),t2),(s*Q(1,2),q)) for s in (1,-1))
    h3,e3 = (mix((Q(1,6),t3),(s*Q(1,2),tq),(Q(1,3),g)) for s in (1,-1))
    s21 = mix((Q(1,3),t3),(-Q(1,3),g))

    w,w2,w3 = ({(0,)*i:1} for i in (1,2,3))
    X = [{(i,):1} for i in range(1,16)]
    m = {(i,i):1 for i in range(1,16)}
    E = traceless_power(2)
    E3 = vec((1,traceless_power(3)),(-Q(1,4),times(m,X)))
    tau = mix(*((1,mul(x,e)) for x,e in zip(X,E,strict=True)))
    def scalar(u,v):
        return mix((Q(u,2),m),(Q(v,2),w2))
    def cubic(u,v,r):
        return mix((Q(u,2),mul(m,w)),(Q(v,2),w3),(Q(r,3),tau))
    def adj(a,b,c,d):
        return vec((Q(a,12),times(m,X)),(Q(b,4),times(w2,X)),(Q(c,2),times(w,E)),(d,E3))
    def sq(f):
        return outer(f,f)
    def norm(u):
        return inner(u,u)
    H = mix((1,h2),(-Q(1,10),sq(scalar(1,5))),(-Q(1,6),norm(vec((3,times(w,X)),(1,E)))))
    W = mix((1,e2),(-Q(1,6),sq(scalar(-1,3))),(-Q(1,2),norm(vec((1,times(w,X)),(-1,E)))))
    check("H",H,84)
    check("W",W,20)
    # These two kernels have no w, allowing polarization on traceless matrices.
    require(all(0 not in a+b for K in (H,W) for a,b in K))
    def polarized(u,v):
        forms = {}
        for i in range(1,16):
            for j in range(i,16):
                forms[i,j] = mix((u,{(0,i,j):1}),
                    (Q(v,2),mul(X[i-1],E[j-1])),(Q(v,2),mul(X[j-1],E[i-1])))
        return substitute(H,forms)
    hp = adj(9,21,7,1)
    ep = adj(-3,1,-1,1)
    sg = [adj(6,10,0,0),adj(0,24,4,0),adj(3,11,7,1)]
    G = [[428,-126,8],[-126,147,-84],[8,-84,176]] # denominator 1344
    Y = mix((1,h3),(-Q(1,20),sq(cubic(3,5,1))),(-Q(1,21),norm(hp)),(-Q(1,2),polarized(2,1)))
    Z = mix((1,s21),(-Q(1,20),sq(cubic(-1,5,-1))),(Q(1,21),norm(hp)),(-Q(1,2),polarized(1,-1)),
            (-Q(3,2),mul(sq(w),W,bilateral)),
            *((-Q(G[i][j],1344),inner(sg[i],sg[j])) for i,j in product(range(3),repeat=2)))
    check("e3 residual",mix((1,e3),(-Q(1,4),sq(cubic(-1,1,1))),(-1,norm(ep))),0)
    for name,K,rank in (("Y",Y,300),("Z",Z,265)):
        require(all(0 not in a+b for a,b in K))
        check(name,K,rank)

if __name__ == "__main__":
    main()
