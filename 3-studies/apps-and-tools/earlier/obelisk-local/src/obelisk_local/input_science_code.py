"""Pure four_block and four_block_orbits routines from engine/sandwich."""

from itertools import permutations, product

D = 4
N = 2 * D
MASK = (1 << N) - 1
LOWD = (1 << D) - 1


def bq(u):
    """Q(u) = a.b mod 2 for u in F_2^8 (bit j = coordinate j; a = bits 0..3, b = bits 4..7)."""
    return (u & (u >> D) & LOWD).bit_count() % 2


def bb(u, v):
    return ((u & LOWD & (v >> D)).bit_count() + ((u >> D) & v & LOWD).bit_count()) % 2


def span2(gens):
    S = {0}
    for g in gens:
        S |= {s ^ g for s in S}
    return frozenset(S)


def singular_subspaces():
    """All totally singular subspaces of F_2^8, by depth-first extension with deduplication."""
    sing = [u for u in range(1, 1 << N) if bq(u) == 0]
    seen = {frozenset({0})}
    stack = [frozenset({0})]
    while stack:
        S = stack.pop()
        for u in sing:
            if u in S or any(bb(u, s) for s in S):
                continue
            T = span2(list(S) + [u])
            if T not in seen:
                seen.add(T)
                stack.append(T)
    return seen


def rank(S):
    return len(S).bit_length() - 1


def basis(S):
    B, span = [], {0}
    for u in sorted(S):
        if u not in span:
            B.append(u)
            span |= {s ^ u for s in span}
    return B


# ---- words of (Z/4)^8 as digit tuples ----
def q4(w):
    return sum(w[i] * w[D + i] for i in range(D)) % 4


def add4(x, y):
    return tuple((a + b) % 4 for a, b in zip(x, y))


def beta4(x, y):
    return (q4(add4(x, y)) - q4(x) - q4(y)) % 4


def lift(u, v):
    """u + 2v as a word, for binary u, v."""
    return tuple(((u >> j) & 1) + 2 * ((v >> j) & 1) for j in range(N))


def lifts_of(U):
    """Count the self-dual codes with residue U, and the even ones among them."""
    B = basis(U)
    r = len(B)
    Uperp = [w for w in range(1 << N) if all(bb(w, u) == 0 for u in U)]
    # representatives of F_2^8 / U^perp
    reps, covered = [], set()
    for v in range(1 << N):
        if v in covered:
            continue
        reps.append(v)
        covered |= {v ^ w for w in Uperp}
    assert len(reps) == 2**r
    total = even = 0
    for vs in product(reps, repeat=r):
        xs = [lift(u, v) for u, v in zip(B, vs)]
        if any(beta4(xs[i], xs[j]) for i in range(r) for j in range(i, r)):
            continue
        total += 1
        if all(q4(x) == 0 for x in xs):
            even += 1
    return r, total, even


K = [(0, 0), (1, 0), (0, 1), (1, 1)]  # (negate?, swap?)


def kmul(x, y):
    return (x[0] ^ y[0], x[1] ^ y[1])


def act_word(g, w):
    """g = (perm, ks): block i goes to block perm[i], transformed by ks[i]."""
    perm, ks = g
    out = [0] * N
    for i in range(D):
        a, b = w[i], w[D + i]
        neg, sw = ks[i]
        if neg:
            a, b = (-a) % 4, (-b) % 4
        if sw:
            a, b = b, a
        out[perm[i]], out[D + perm[i]] = a, b
    return tuple(out)


def act_bits(g, u):
    """The reduction mod 2: negation is trivial, swap and permutation act on the bits."""
    perm, ks = g
    out = 0
    for i in range(D):
        a, b = (u >> i) & 1, (u >> (D + i)) & 1
        if ks[i][1]:
            a, b = b, a
        out |= (a << perm[i]) | (b << (D + perm[i]))
    return out


def class_key(g):
    """Cycle type of the block permutation, with the K-product along each cycle."""
    perm, ks = g
    seen, key = set(), []
    for i in range(D):
        if i in seen:
            continue
        j, length, prod = i, 0, (0, 0)
        while j not in seen:
            seen.add(j)
            prod = kmul(prod, ks[j])
            j = perm[j]
            length += 1
        key.append((length, prod))
    return tuple(sorted(key))


def group():
    for perm in permutations(range(D)):
        for ks in product(K, repeat=D):
            yield (perm, ks)
