"""Separate checks via star permutations, partitions, Walsh Gram and threshold circuits."""
from itertools import product
import json
import numpy as np

def swap(i,a):
    return a if i==0 else 0 if i==a else i

def restore():
    out = {}
    for n in range(7):
        possible = []
        for w in product(range(1,4),repeat=n):
            v = list(range(4))
            seen = set()
            for op in w:
                v = [swap(x,op) for x in v]
                seen.add(v.index(3))
            if v==list(range(4)) and len(seen|{3})>=3:
                possible.append(w)
        out[n] = len(possible)
    assert next(n for n,c in out.items() if c)==6
    return out

def overlaps():
    # Atoms have sizes 1,2,3. Neither mask addresses an atom exactly.
    masks = [(0,1,2),(1,2,3,4,5)]
    states = list(product(range(4),repeat=6))
    idx = {v:i for i,v in enumerate(states)}
    actions = [[idx[tuple(swap(t,a) if j in m else t for j,t in enumerate(v))]
                for v in states] for a in (1,2,3) for m in masks]
    color = [v.count(3)%2 for v in states]
    history = [len(set(color))]
    while True:
        table = {}
        color = [table.setdefault((c,*(color[e[i]] for e in actions)),len(table))
                 for i,c in enumerate(color)]
        if len(table)==history[-1]:
            break
        history.append(len(table))
    assert history[-1]==128
    return history

def gram():
    H = np.array([[(-1)**((x&y).bit_count()) for y in range(16)] for x in range(16)])
    assert np.array_equal(H@H.T,np.eye(16)*16)
    errors = []
    for b in range(5):
        means = np.zeros_like(H,dtype=float)
        # Unequal bins to check arbitrary label sizes
        for g in [list(range(1<<b,16))+[0]]+[[i] for i in range(1,1<<b)]:
            means[g] = H[g].mean(0)
        err = float(np.mean((H-means)**2))
        assert np.isclose(err,1-2**(b-4))
        errors.append(err)
    # Exhaust every binary encoder on eight rows, accounting for complements.
    for cut in range(1,128):
        v = np.array([(cut>>i)&1 for i in range(8)],bool)
        total = sum(((H[g]-H[g].mean(0))**2).sum() for g in [np.where(v)[0],np.where(~v)[0]])
        assert np.isclose(total/(8*16),.75)
    return errors

def threshold():
    # Odd-size block. Hidden units are [s>=j]. Unchanged outputs use wires.
    def odd(s,n):
        return int(sum((-1)**(j-1)*int(s>=j) for j in range(1,n+1))>=1)
    for p,x,y in product(range(2),repeat=3):
        assert 1-odd(x+y,2)==(x^y^1)
        assert 1-odd(x+y+p,3)==(x^y^p^1)
        for a in (1,2,3):
            step = [(1-odd(x+y,2),y,p),(x,1-odd(x+y,2),p),
                    (1-y,1-x,1-odd(x+y+p,3))][a-1]
            # Enumerate instead of assuming a preparation.
            def summary(w):
                return (sum(i&1 for i in w)%2,sum(i>>1 for i in w)%2,w.count(3)%2)
            witnesses = [w for w in product(range(4),repeat=3) if summary(w)==(x,y,p)]
            assert witnesses and all(summary(tuple(swap(i,a) for i in w))==step for w in witnesses)
    return 24

def field_repair():
    shift = np.roll(np.eye(3),1,axis=0)
    ranks = []
    for maps in ([shift],[shift,shift.T]):
        P = np.diag([1.,0.,0.])
        seq = []
        while True:
            L = np.hstack([(np.eye(3)-P)@M.T@P for M in maps])
            rank = int(np.linalg.matrix_rank(L.T@L))
            seq.append(rank)
            if not rank:
                break
            u = np.linalg.svd(L,full_matrices=False)[0][:,:rank]
            P += u@u.T
        assert np.allclose(P,np.eye(3))
        ranks.append(seq)
    assert ranks==[[1,1,0],[2,0]]
    mixed = np.eye(2)/2
    pure = np.array([[1,1j],[-1j,1]])/2
    phase = np.diag([1.,1j])
    assert np.array_equal(mixed,pure.real) and np.array_equal(pure@pure,pure)
    assert (phase@pure@phase.conj().T)[0,1].real==.5
    return ranks

if __name__=='__main__':
    print(json.dumps(dict(closed=restore(),overlap_depths=overlaps(),sign_MSE=gram(),
                          threshold_rows=threshold(),field_ranks=field_repair()),indent=2))
