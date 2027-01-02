"""The elementary cut metric. Standard library, integer grade coordinates.

Coordinates are computed in the E presentation even on the U bank.
No imported geometry, signed word, population or scheduling data.
"""
from functools import lru_cache
from itertools import permutations
from operator import xor
from functools import reduce

ROWS = (22, 41, 73, 134, 97, 146, 148, 104)
BANKS = {'E': tuple(1 << i for i in range(8)), 'U': (14, 13, 11, 7, 16, 32, 64, 128)}

def total(vs):
    return reduce(xor, vs, 0)

def choose(m, vs):
    return total(x for i, x in enumerate(vs) if (m >> i) & 1)

duals = tuple(choose(m, ROWS) for m in range(256))

def B(x, y):
    return (duals[x] & y).bit_count() % 2

@lru_cache(None)
def Q(x):
    return (x.bit_count() + sum(B(1 << i, x & ((1 << i) - 1))
                                 for i in range(8) if (x >> i) & 1)) % 2

CHARGED = tuple(i for i in range(256) if Q(i))

def T(x, y):
    return y ^ x if B(x, y) else y

def gram(g):
    return tuple(sum(B(x, y) << k for k, y in enumerate(g)) for x in g)

def normal(g, i):
    """Coordinate of the polar dual to slot i, on an independent basis."""
    return next(x for x in range(1, 256)
                if sum(B(x, v) << k for k, v in enumerate(g)) == 1 << i)

@lru_cache(None)
def sector(u):
    assert Q(u)
    return tuple(y for y in CHARGED if B(y, u))

def distance(x, y, u):
    """Minimum number of effective contacts across the singleton cut."""
    assert Q(u) and Q(x) and Q(y) and B(u, x) and B(u, y)
    return 0 if x == y else 3 if x ^ y == u else 1 if B(x, y) else 2

def kernel(x, y, u):
    return 3 - 2 * distance(x, y, u)

def step(g, i, j):
    assert i != j and B(g[i], g[j])
    return g[:j] + (g[i] ^ g[j],) + g[j+1:]

def run(g, word):
    for i,j in word:
        g = step(g, i, j)
    return g

def closure(frame):
    """Orbit BFS. Each grade gets a slot seed and generator indices, in time order."""
    out = {v:(j, ()) for j,v in enumerate(frame)}
    stack = list(frame)
    for y in stack:
        i, w = out[y]
        for k, x in enumerate(frame):
            z = T(x, y)
            if z not in out:
                out[z] = i, w + (k,)
                stack.append(z)
    return out

def actors(g, i):
    """For each attainable other-side actor, return its physical slot and preparation."""
    others = [k for k in range(8) if k != i]
    tuples = closure(tuple(g[k] for k in others))
    out = {}
    for actor, (seed, pulse) in tuples.items():
        h = g
        word = []
        for k in reversed(pulse):
            a = others[k]
            for j in others:
                if B(h[a], h[j]):
                    h = step(h, a, j)
                    word.append((a, j))
        assert h[i] == g[i] and h[others[seed]] == actor
        assert run(h, reversed(word)) == g
        out[actor] = others[seed], tuple(word)
    return out

def shortest(x, u, bank):
    """One witness per endpoint, using actual available actors and physical addresses."""
    words = {x:()}
    todo = [x]
    for y in todo:
        for a,(k,local) in bank.items():
            z = T(a, y)
            if z not in words:
                todo.append(z)
                words[z] = words[y] + ((a,k,local),)
    return words

def expand(i, path):
    out = []
    for a,k,prep in path:
        out.extend(prep)
        out.append((k, i))
        out.extend(reversed(prep))
    return tuple(out)

def concise(w):
    return ' '.join(str(i) + str(j) for i,j in w)

def installation(g, i=0):
    """Restore the Gram table while moving the singleton's dual to any charge.

    This compilation is separate from the crossing metric and is charged
    at one turn for each actual write.
    """
    u = normal(g,i)
    paths = {u:()}
    todo=[u]
    for x in todo:
        for k,y in enumerate(g):
            z=T(y,x)
            if z not in paths:
                paths[z]=paths[x]+(k,)
                todo.append(z)
    out={}
    for z,w in paths.items():
        current=g
        calls=[]
        for k in reversed(w):
            for j in range(len(g)):
                if B(current[k], current[j]):
                    current=step(current,k,j)
                    calls.append((k,j))
        assert gram(current)==gram(g)
        assert normal(current,i)==z
        assert run(current,reversed(calls)) == g
        out[z]=current,tuple(calls)
    return out
