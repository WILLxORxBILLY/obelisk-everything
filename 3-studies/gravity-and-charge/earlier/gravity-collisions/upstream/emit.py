"""Emit kinetic coefficients. Deliberately has no spacetime or benchmark imports."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
import json
import backend


def mul(A, B):
    return tuple(tuple(sum(a*b for a,b in zip(row,col)) for col in zip(*B)) for row in A)


def signed(word):
    # Antisymmetric part of the two mark states on an edge. Positive Z port first.
    basis = (True, False)
    M = [[0,0],[0,0]]
    for j,x in enumerate(basis):
        y, mark = backend.act(word,(x,False))
        assert backend.act(word,(x,True)) == (y,not mark)
        M[basis.index(y)][j] = -1 if mark else 1
    return tuple(map(tuple, M))


def linear(A,B,c=1,d=1):
    return tuple(tuple(c*u+d*v for u,v in zip(x,y)) for x,y in zip(A,B))


I = signed((0,0,0))
X = signed((0,1,0))
Z = signed((0,0,1))
assert mul(Z,X)==linear(mul(X,Z),I,-1,0)
N = mul(linear(I,Z,F(1,2),F(1,2)),X)
arms = [linear(I,N,1,t) for t in (1,-1)]
# Hermitian matrices stored as (upper,lower,real off-diagonal,negative imaginary).
initial = ((1,1,0,0),(1,-1,0,0),(0,0,1,0),(0,0,0,1))


def arm(A, h):
    a,b,p,q=h
    At=tuple(zip(*A))
    re=mul(mul(A,((a,p),(p,b))),At)
    im=mul(mul(A,((0,-q),(q,0))),At)
    assert re[0][1]==re[1][0] and im[0][1]==-im[1][0]
    return (re[0][0], re[1][1], re[0][1], im[1][0])


def write(symbol):
    return linear(tuple(arm(arms[0], h) for h in symbol),
                  tuple(arm(arms[1], h) for h in symbol), F(1,2), F(1,2))


@lru_cache(None)
def table(size, relabel=False):
    # The backend validates a full table including the apex. Exclude the apex
    # from the internal address set. A different input indexing must work too.
    keys = list(range(size+1))
    if relabel:
        keys = keys[1::2]+keys[::2]
    labels = [str(i**3+7) if relabel else str(i) for i in keys]
    cells = [[0<i<=j for j in keys] for i in keys]
    result = backend.solve(dict(labels=labels, cells=cells))
    ids = [i for i,x in enumerate(labels) if x!=result['first']]
    return tuple(tuple(result['fields'][i][j] for j in ids) for i in ids)


def classes(grid, mode):
    if mode=='triangle':
        return [tuple(s=='lateral' for row in grid for s in row if s!='interior')]
    if mode=='single':
        return [tuple(i==0 and s=='lateral' for i,row in enumerate(grid) for s in row)]
    return [tuple(s=='lateral' for s in row) for row in grid]


def mix(marked, state, changed):
    # Exact arithmetic mean of the entrywise tick. Equal symbols are batched.
    # The multiplicities are counted from the supplied address data.
    hits = sum(marked)
    total = len(marked)
    return linear(state,changed,F(total-hits,total),F(hits,total))


def run(grid, events, mode='square'):
    blocks = classes(grid, mode)
    states = [initial for _ in blocks]
    for active in events:
        if not active:
            if mode=='erase':
                states = [initial for _ in blocks]
            continue
        # No equality of row counts is assumed. Cache identical inputs only.
        changed = {s:write(s) for s in set(states)}
        states = [mix(blocks[i],s,changed[s]) for i,s in enumerate(states)]
    assert len(set(states))==1
    return states[0]


def record(n,k,mode='square',relabel=False):
    grid=table(n,relabel)
    S = run(grid,[True]*k+[False,False],mode)
    return dict(size=n,events=k,mode=mode,addresses=sum(map(len,grid)),
                symbol=[[str(x) for x in col] for col in S])


def results():
    grid = []
    for b in (1,2,4,8,16):
        for scale,k in product((4,8),(0,b)):
            grid.append(dict(divisions=b, location=scale, layers=[
                record(scale*b+offset,k) for offset in (-1,0,1)]))
    controls=[record(8,4,mode) for mode in ('square','single','triangle','erase')]
    return dict(grid=grid, controls=controls, permuted=record(8,4,relabel=True),
                threshold=[record(8,k) for k in (7,8,9)],
                arms=[[[str(x) for x in arm(A,h)] for h in initial] for A in arms])


if __name__=='__main__':
    print(json.dumps(results(),sort_keys=True,indent=1))

