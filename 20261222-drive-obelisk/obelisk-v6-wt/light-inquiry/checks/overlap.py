"""Finite numerical and exact checks for the pinching argument. Python 3 and NumPy.
No external data, random seed or parameter search. Logs in this script are base 2.
"""
import numpy as np
from fractions import Fraction as F
from math import comb, log2
from itertools import product, combinations
import json

def ent(v):
    return -sum(float(x)*log2(float(x)) for x in v if x>1e-13)

def parity(x,edges,n):
    p=[0]*n
    for t,(i,j) in zip(x,edges):
        p[i]^=t
        p[j]^=t
    return tuple(p)
def graph_checks():
    # All 2x3 simple bipartite graphs, including isolated vertices and no edges.
    universe=list(product(range(2),range(2,5)))
    counts={}
    for e in range(7):
        for edges in combinations(universe,e):
            colors=list(range(5))
            for i,j in edges:
                a,b=colors[i],colors[j]
                colors=[a if x==b else x for x in colors]
            beta=e-5+len(set(colors))
            fibers={}
            for x in product([0,1], repeat=e):
                q=parity(x,edges,5)
                fibers[q]=fibers.get(q,0)+1
            assert set(fibers.values())=={2**beta}
            assert len(fibers)==2**(e-beta)
            counts[beta]=counts.get(beta,0)+1
    return counts

def check_example():
    # Two support labels in a single parity class, on spaces of dimensions 1 and 2.
    # Energies are fixed but nonconstant and visible. Compare completions of one view.
    diag=np.array([.5,.25,.25])
    L=np.array([[np.sqrt(.5),0],[.5,0],[0,.5]])
    rho=L@L.T
    D=np.diag(diag)
    mask=np.array([[1,0,0],[0,1,1],[0,1,1]])
    H=np.array([[4.,0,0],[0,1,.5],[0,.5,2]])
    assert np.allclose(rho*mask,D)
    assert np.allclose(np.linalg.eigvalsh(rho),[0,.25,.75])
    assert abs(np.trace(H@(rho-D)))<1e-14
    gap=ent(diag)-ent([.75,.25])
    # Independent 2-copy construction within the same observed product distribution.
    A=[np.array([.5]),np.array([.25,.25])]
    blocks=[np.kron(x,y) for x,y in product(A,A)]
    W=np.vstack([np.pad(np.diag(np.sqrt(x)),((0,0),(0,4-len(x)))) for x in blocks])
    both=W@W.T
    keep=np.repeat(np.arange(4),[len(x) for x in blocks])
    pinched=both*(keep[:,None]==keep[None,:])
    assert np.allclose(pinched,np.diag(np.hstack(blocks)))
    assert np.allclose(np.linalg.eigvalsh(both)[-4:],[1/16,1/16,5/16,9/16])
    gap2=ent(np.diag(pinched))-ent(np.linalg.eigvalsh(both))
    assert gap2>2*gap
    return dict(one=gap,two=gap2,extra=gap2-2*gap,common_energy=float(np.trace(H@rho)))
def many(n):
    # For k occurrences of label 1, the sorted conditional spectrum is
    # uniform on ranks 1,...,2^k. Each word has probability 2^-n.
    # Collect equal ranked probabilities in shells to avoid exponential memory.
    shells=[]
    for j in range(n+1):
        per_rank=sum(F(comb(n,k),2**(n+k)) for k in range(j,n+1))
        shells.append((1 if j==0 else 2**(j-1),per_rank))
    assert sum(m*x for m,x in shells)==1
    min_entropy=-sum(m*float(x)*log2(x) for m,x in shells)
    width=1.5*n-min_entropy
    assert n-log2(n+1)-1e-10<=width<=n+1e-10
    return width/n
g=graph_checks()
ex=check_example()
rates={n:many(n) for n in (1,2,4,8,16,32,64,128)}
assert abs(rates[1]-ex['one'])<1e-12 and abs(rates[2]*2-ex['two'])<1e-12
print(json.dumps(dict(graphs_by_cycle_rank=g,bits=ex,optimal_bits_per_copy=rates),indent=2))
