"""Decode using only chosen existence bits. The search uses finite linear algebra."""
def span(values):
    result = {0}
    for v in values:
        if v not in result:
            result |= {x ^ v for x in result}
    return result

def recover(r, read):
    points = range(1,1 << r)
    basis = [1 << j for j in range(r)]
    # Test names are dual vectors under the dot product, not actor names.
    def bit(a,x):
        return (a & x).bit_count() & 1
    def perp(A):
        return {0} | {x for x in points if not any(bit(a,x) for a in A)}
    def column(b):
        return perp([a for a in points if not read(a,b)])
    D = [a for a in points if read(a,a)]
    if not D:
        return (0,) * (1 << r)
    # D = forms killing the displacement except those also killing the domain.
    (s,) = perp(D) - {0} or {0}
    b = D[0]
    W = column(b)
    U = W
    label = b
    # Inspect a basis of the annihilator of W, with a basis of suffix probes.
    panel = []
    for a in sorted(perp(W)):
        if a in span(panel):
            continue
        panel.append(a)
        c = next((c for c in basis if read(a,c)), None)
        if c is not None:
            U = span(W | column(c))
            label = b ^ a
            break
    else:
        # The first column spanned U, so b was constant one or the map is identity.
        if len(U) == 1 << r and not s:
            a = next(a for a in points if a != b)
            if read(a,a ^ b):
                return tuple(range(1 << r))
    return tuple(x ^ s if x in U and bit(label,x) else 0 for x in range(1 << r))

def check(r):
    states = range(1 << r)
    def act(a,x):
        q = ((a & 0x55) << 1) | ((a & 0xaa) >> 1)
        return a ^ x if (x & q).bit_count() % 2 else 0
    words = [tuple(states)]
    seen = set(words)
    for f in words:
        for a in states[1:]:
            g = tuple(act(a,x) for x in f)
            if g not in seen:
                seen.add(g)
                words.append(g)
    sizes = []
    for f in words:
        replies = {}
        def read(a,b):
            if (a,b) not in replies:
                replies[a,b] = any((a & x).bit_count() % 2 and
                                    (b & f[x]).bit_count() % 2 for x in states)
            return replies[a,b]
        assert recover(r,read) == f
        sizes.append(len(replies))
    assert max(sizes) <= 3 * (2 ** r - 1) + r*r + 1
    print('Adaptive reconstruction',r,'maps',len(words),'queries min/max',min(sizes),max(sizes))

if __name__ == '__main__':
    check(2)
    check(4)
