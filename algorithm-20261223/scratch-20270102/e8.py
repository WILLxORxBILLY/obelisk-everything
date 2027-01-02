import json, functools, itertools, numpy as np
d=json.load(open('r19_inputs.json')); L9=d['labels'][8]
circ=json.load(open('circuits.json'))['9']
D=[32,16,8,52,10,9]; F=[1,1,2,4,8,8]
lin=lambda cols,x: functools.reduce(lambda u,v:u^v,[cols[i] for i in range(6) if x>>i&1],0)
tag=lambda x: lin(F,x); Dx=[lin(D,x) for x in range(64)]
fib={}
for x in range(64): fib.setdefault((L9[x],tag(x)),[]).append(x)
pairs=[tuple(v) for v in fib.values() if len(v)==2]
# ---- F2 linear algebra on python ints (bit i = coordinate i) ----
def reduce_basis(vecs):
    basis={}   # pivot bit -> vector
    for v in vecs:
        for p in sorted(basis,reverse=True):
            if v>>p&1: v^=basis[p]
        if v:
            p=v.bit_length()-1
            for q in list(basis):
                if basis[q]>>p&1: basis[q]^=v
            basis[p]=v
    return basis
def in_span(basis,v):
    for p in sorted(basis,reverse=True):
        if v>>p&1: v^=basis[p]
    return v==0
def toggle_space(h, qspace=None):
    """affine space of feasible toggles z (functions on the 32 points (t,h), as a 32-bit int) over valid codes q.
    Unknowns: q (64 bits) [optionally restricted to an affine/linear space given by a basis of q-vectors] and z (32 bits).
    Returns (particular z or None, basis of the z-directions) restricted to attained points."""
    pi=[tag(x)|(h(x)<<4) for x in range(64)]
    # unknown vector layout: q bits 0..63 (or coefficients of qspace generators), z bits at offset
    if qspace is None:
        gens=[1<<x for x in range(64)]; off=64; nq=64
    else:
        gens=qspace; nq=len(gens); off=nq
    # equations as (row over unknowns, rhs)
    rows=[]
    qcol=lambda x: sum(1<<k for k,g in enumerate(gens) if g>>x&1)   # q(x) as a combination of unknowns
    for x in range(64):
        rows.append((qcol(x)^qcol(Dx[x])^(1<<(off+pi[x])),0))
    for a,b in pairs:
        rows.append((qcol(a)^qcol(b),1))
    # gaussian elimination eliminating q unknowns first (higher priority = q columns): put q columns at high bits
    n=off+32
    # remap so q unknowns are the high bits: swap order -> use column order key
    def keyrow(r): # move q bits (0..off-1) above z bits
        zpart=r>>off; qpart=r&((1<<off)-1); return (qpart<<32)|zpart
    R=[(keyrow(r),c) for r,c in rows]
    basis={}
    for v,c in R:
        for p in sorted(basis,reverse=True):
            if v>>p&1: v^=basis[p][0]; c^=basis[p][1]
        if v:
            p=v.bit_length()-1
            for q in list(basis):
                if basis[q][0]>>p&1: basis[q]=(basis[q][0]^v,basis[q][1]^c)
            basis[p]=(v,c)
        elif c: return None   # inconsistent
    # constraints on z alone: rows whose pivot is in the z part (bits < 32)
    zc=[(v,c) for p,(v,c) in basis.items() if p<32]
    return zc, pi
