"""Independent existential-context audit. Bits 0,1 and 2,3 are symplectic pairs.
Actor letters in a word are applied left to right. Index zero is the failure sink,
excluded from the initial set. The empty word is included in the monoid.
"""


def audit(r):
    size = 1 << r
    states = range(1, size)
    identity = tuple(range(size))

    def hit(x, a):
        dual = ((a & 0x55) << 1) | ((a & 0xaa) >> 1)
        return (x & dual).bit_count() % 2

    actions = [tuple((x ^ a) if hit(x, a) else 0 for x in identity)
               for a in states]

    def then(f, g):
        return tuple(g[y] for y in f)

    # Enumerate the full transformation monoid. Keep shortest witnesses.
    words = [()]
    maps = [identity]
    index = {identity: 0}
    for i, f in enumerate(maps):
        for a, g in zip(states, actions):
            h = then(f, g)
            if h not in index:
                index[h] = len(maps)
                maps.append(h)
                words.append(words[i] + (a,))
    assert all(f[0] == 0 for f in maps)

    # Ranges of left contexts and domains of right contexts, by length.
    layers = [[identity], actions, [then(f, g) for f in actions for g in actions]]
    left = [{sum(1 << x for x in set(f) if x) for f in layer} for layer in layers]
    right = [{sum(1 << x for x in states if f[x]) for f in layer} for layer in layers]

    def colors(prefix, suffix):
        # Each row records whether some surviving initial point, after the
        # prefix and unknown word, is still in the suffix's domain.
        outgoing = [sum(1 << j for j, mask in enumerate(sorted(suffix))
                        if mask >> y & 1) for y in identity]
        result = []
        for f in maps:
            signature = []
            for mask in sorted(prefix):
                row = 0
                while mask:
                    point = mask & -mask
                    row |= outgoing[f[point.bit_length() - 1]]
                    mask ^= point
                signature.append(row)
            result.append(tuple(signature))
        return result

    obs = colors(left[0], right[0])
    assert [bool(c[0]) for c in obs] == [any(f[1:]) for f in maps]
    L1 = colors(left[1], right[0])
    R1 = colors(left[0], right[1])
    LL = colors(left[2], right[0])
    RR = colors(left[0], right[2])
    LR = colors(left[1], right[1])

    def count(*parts):
        return len(set(zip(*parts)))

    print('r', r, 'maps', len(maps), 'length 0', count(obs))
    print('length <=1 left, right, either', count(obs, L1),
          count(obs, R1), count(obs, L1, R1))
    print('length <=2 left only, right only, either unmixed, one each, LL or LR, unrestricted',
          count(obs, L1, LL), count(obs, R1, RR), count(obs, L1, R1, LL, RR),
          count(obs, L1, R1, LR), count(obs, L1, R1, LL, LR),
          count(obs, L1, R1, LL, LR, RR))
    print('exactly LR alone', count(LR), 'exactly LL or LR', count(LL, LR))
    print('unbounded left, right', len({tuple(bool(y) for y in f) for f in maps}),
          len({frozenset(f) for f in maps}))
    assert count(obs, L1, R1, LL, LR) == len(maps)

    # A decoder using exactly one letter on each side. The row and
    # column names are the halfspaces read by those letters.
    rows = sorted(left[1])
    cols = sorted(right[1])
    assert rows == cols and len(cols) == len(actions)
    full = (1 << len(cols)) - 1

    def decode(matrix):
        if not any(matrix):
            return (0,) * size
        if all(row == full for row in matrix):
            return identity
        domain = [row != 0 for row in matrix]
        ones = [b for j, b in enumerate(cols)
                if all(bool(row >> j & 1) == active for row, active in zip(matrix, domain))]
        assert ones
        recovered = [0] * size
        for y in states:
            if not all(b >> y & 1 for b in ones):
                continue
            # y belongs to the output flat. A row contains its preimage
            # exactly if y lies in the span determined by that row.
            reads = [all((row >> j & 1) or not (b >> y & 1)
                         for j,b in enumerate(cols)) for row in matrix]
            x, = [x for x in states if all(bool(a >> x & 1) == val
                                          for a, val in zip(rows, reads))]
            assert recovered[x] == 0
            recovered[x] = y
        return tuple(recovered)

    for matrix, f in zip(LR, maps):
        assert decode(matrix) == f
    print('recovered from exactly LR', len(maps), 'maps')
    seen = {}
    for j, signature in enumerate(zip(obs, L1, R1)):
        if signature in seen:
            i = seen[signature]
            print('same through one letter', words[i], words[j])
            for a, f in enumerate(actions, 1):
                for b, g in enumerate(actions, 1):
                    answers = [any(then(then(f, m), g)[1:]) for m in (maps[i], maps[j])]
                    if answers[0] != answers[1]:
                        print('distinguishing left, right letters', a, b, answers)
                        return
            raise AssertionError('no LR context')
        seen[signature] = j
    raise AssertionError('no single-letter collision')


if __name__ == '__main__':
    for r in (2, 4):
        audit(r)
