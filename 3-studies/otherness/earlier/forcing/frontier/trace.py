"""Run the four-generator quotient and compile its return count.

Python 3 standard library. Uppercase input letters mean the opposite sign.
The production path uses integer column operations and no response weights.
"""
from argparse import ArgumentParser
from collections import deque
from math import isqrt
from itertools import product

from index_check import H, bag, read


def sub(x, k, y):
    return tuple(a - k*b for a, b in zip(x, y))


def echelon(z, v):
    """Unimodular column reduction of the four histories. None means
    a missing pivot. Every swap, sign reversal and subtraction is invertible.
    """
    cols = [z, H(z), v, H(v)]
    for i in range(4):
        for j in range(i+1, 4):
            while cols[j][i]:
                k = cols[i][i] // cols[j][i]
                cols[i], cols[j] = cols[j], sub(cols[i], k, cols[j])
        if not cols[i][i]:
            return None
        if cols[i][i] < 0:
            cols[i] = tuple(-a for a in cols[i])
    return cols


def reduce_class(x, basis):
    for i, y in enumerate(basis):
        x = sub(x, x[i]//y[i], y)
    return x


def returning(z, v):
    basis = echelon(z, v)
    if basis is None:
        return 0
    size = 1
    for i, y in enumerate(basis):
        size *= y[i]
    return size


def shortest(q):
    """Compressed list of powers, with no expansion of repeated gates."""
    if q == 0:
        return []
    # Smallest k with floor(k^2/4) >= |q|.
    k = isqrt(4*abs(q)-1) + 1
    m, n = k//2, k-k//2
    r = m*n-abs(q)
    assert 0 <= r < m
    ops = [('U', m-r), ('V', 1), ('U', r), ('V', n-1), ('U', -m), ('V', -n)]
    runs = []
    for g, count in ops:
        if count == 0:
            continue
        if q < 0 and g == 'V':
            count = -count
        if runs and runs[-1][0] == g:
            count += runs.pop()[1]
        runs.append((g, count))
    return runs


def compose(x, y):
    a, b, c = x
    d, e, f = y
    return a+d, b+e, c+f+a*e


def form(runs):
    state = (0,0,0)
    for g, n in runs:
        state = compose(state, (n,0,0) if g == 'U' else (0,n,0))
    return state


def cost(runs):
    return sum(abs(n) for g,n in runs)


def compile_pair(p, w):
    if any(c not in 'abstABST' for c in p+w):
        raise ValueError("Use a b s t or A B S T for their opposites.")
    z, v = bag(p), bag(w)
    q = returning(z,v)
    runs = shortest(q)
    assert form(runs) == (0,0,q)
    return q, runs


def verify():
    words = [''.join(word) for n in range(3) for word in product('abstABST',repeat=n)] + ['bbs']
    for p, w in product(words, repeat=2):
        q, runs = compile_pair(p,w)
        alpha, beta = read(p,w)
        assert q == 2*alpha**2 + beta**2
        basis = echelon(bag(p), bag(w))
        if basis:
            for f in (bag(p), H(bag(p)), bag(w), H(bag(w))):
                assert reduce_class(f, basis) == (0,0,0,0)
    for q in range(-10000,10001):
        runs = shortest(q)
        assert form(runs) == (0,0,q)
        k = cost(runs)//2
        assert q == 0 or ((k-1)**2)//4 < abs(q) <= k*k//4
    # Independent breadth first search on group elements through depth 16.
    gens = ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0))
    distances = {(0,0,0): 0}
    queue = deque(distances)
    while queue:
        x = queue.popleft()
        if distances[x] == 16:
            continue
        for g in gens:
            y = compose(x,g)
            if y not in distances:
                distances[y] = distances[x]+1
                queue.append(y)
    for q in range(-16,17):
        assert distances[0,0,q] == cost(shortest(q))
    print(f"All {len(words)**2} input pairs, 20001 shifts and {len(distances)} distinct programs through depth 16 verified.")
    basis = echelon(bag('a'),bag('bbs'))
    residues = [reduce_class((0,n,0,0),basis) for n in range(10)]
    assert len(set(residues[:9])) == 9 and residues[9] == residues[0]
    assert reduce_class(bag('s'),basis) == residues[7]
    assert reduce_class(bag('t'),basis) == residues[2]
    print('The nine classes are 0 through 8 copies of b. The ninth copy returns to zero.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions for verification.')
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('left', nargs='?', default='a')
    parser.add_argument('right', nargs='?', default='bbs')
    parser.add_argument('--verify', action='store_true')
    args = parser.parse_args()
    if args.verify:
        verify()
    q, runs = compile_pair(args.left, args.right)
    print(f'{args.left} / {args.right}: {q} returning classes, {cost(runs)} gates.')
    print(' '.join(f'{name}^{n}' for name,n in runs) or 'identity')
    print('Program normal form',form(runs))
