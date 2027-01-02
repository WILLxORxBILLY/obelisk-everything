"""Independent finite checks of the replay invariants. Run with Python 3.9+."""
from collections import Counter, defaultdict
from itertools import product

Q = range(3)
V = range(8)
ONES = 7
NAMES = 'XZY'


def bit(x, i):
    return (x >> i) & 1


def quotient(x):
    """A bit vector modulo simultaneous complementation, anchored at X."""
    return x ^ (bit(x, 0) * ONES)


def encode(x):
    return ''.join(str(bit(x, i)) for i in Q)


def matrix(E):
    return '/'.join(map(encode, E))


def reachable(start, successors):
    queue = [start]
    seen = {start}
    for s in queue:
        for t in successors[s]:
            if t not in seen:
                queue.append(t)
                seen.add(t)
    return seen


def minimize(successors, output):
    """Partition refinement. One state readout, then any common word, then read again."""
    classes = dict.fromkeys(successors, 0)
    while True:
        ids = {}
        finer = {}
        for s, children in successors.items():
            key = output[s], tuple(classes[t] for t in children)
            finer[s] = ids.setdefault(key, len(ids))
        if classes == finer:
            return classes
        classes = finer


def check_pairs(labels, trans):
    pairs = list(product(labels, repeat=2))
    step = {(u, v): tuple(zip(trans[u], trans[v])) for u, v in pairs}
    # Compare true simultaneous reachability against the proposed pair classes.
    for u, v in pairs:
        assert reachable((u, v), step) == {(x, y) for x, y in pairs if x ^ y == u ^ v}


def test_matrix(E, totals):
    columns = tuple(sum(bit(E[j], i) << j for j in Q) for i in Q)
    K = tuple(x ^ y for x, y in zip(E, columns))
    span = {0}
    for col in columns:
        span |= {x ^ col for x in span}
    visible = set(map(quotient, span))
    skew = set(map(quotient, K))
    raw_prediction = len(span) if len(skew) == 1 else 2 * len(skew) * len(visible)
    totals['spectrum'][len(visible), raw_prediction] += 1
    if E in [(0, 0, 0), (2, 0, 0), (2, 4, 1), (6, 5, 3), (2, 4, 0)]:
        print(f'{matrix(E)}   {len(visible):2d} change classes   {raw_prediction:2d} minimum raw states')

    # A state records the binary potential b and all raw answers a.
    # Only the raw answer table and successive states enter the two minimizations.
    states = list(product(V, repeat=2))
    trans = {(b, a): tuple((b ^ columns[i], b ^ E[i] ^ (ONES * bit(a ^ b, i)))
                           for i in Q) for b, a in states}
    answers = {s: s[1] for s in states}
    changes = {}
    for s in states:
        bits = []
        for i, j in product(Q, repeat=2):
            u = trans[s][i]
            v = trans[u][j]
            a, b, c = bit(answers[s], i), bit(answers[u], j), bit(answers[v], i)
            assert a ^ c == bit(E[i], j)
            assert b ^ c == bit(s[0], i) ^ bit(s[0], j)
            bits.append(a ^ b)
        changes[s] = tuple(bits)

    raw = minimize(trans, answers)
    change = minimize(trans, changes)
    assert len(set(raw.values())) == len(set((a, quotient(b)) for b, a in states))
    assert len(set(change.values())) == len(set(map(quotient, V)))
    behavior = {}
    for s in states:
        x = quotient(s[0])
        assert behavior.setdefault(x, change[s]) == change[s]
        for i in Q:
            assert quotient(trans[s][i][0]) == x ^ quotient(columns[i])
    assert len(set(behavior.values())) == len(behavior)
    # Directly compute all orbits, including common words of arbitrary length.
    for b in V:
        if quotient(b) != b:
            continue
        labels = {b ^ x for x in visible}
        action = {x: tuple(quotient(trans[x, 0][i][0]) for i in Q) for x in labels}
        check_pairs(labels, action)
        counts = {}
        for a in V:
            start = (b, a)
            reach = reachable(start, trans)
            assert {change[t] for t in reach} == {behavior[x] for x in labels}
            counts[a] = len({raw[t] for t in reach})
        # Enumerating all initial answer rows suffices. On a nonempty word,
        # the first answer and the change record uniquely fix the raw transcript.
        assert min(counts.values()) == raw_prediction == counts[b ^ K[0]]
        totals['starts'][len(visible), min(counts.values())] += 1
        totals['ambiguous'][changes[b, 0]] += 1
        families = totals['records']
        for word in families:
            s, previous, record = (b, 0), None, []
            for q in word:
                i = NAMES.index(q)
                current = bit(answers[s], i)
                if previous is not None:
                    record.append(previous ^ current)
                previous = current
                s = trans[s][i]
            families[word].add(tuple(record))


def check_signatures():
    totals = {'spectrum': Counter(), 'starts': Counter(), 'ambiguous': Counter(),
              'records': {name: set() for name in ['XZXZYZYXY', 'XZYZYXYXZ']}}
    for E in product(*(tuple(row for row in V if not bit(row, i)) for i in Q)):
        test_matrix(E, totals)
    assert sum(totals['spectrum'].values()) == 64
    assert sum(totals['starts'].values()) == 256
    assert len(totals['ambiguous']) == 64 and set(totals['ambiguous'].values()) == {4}
    print('All 64 ordered outer tables, 256 signatures, 2048 normalized starts.')
    print('Change classes, minimum raw states, outer table count, signature count')
    for key in sorted(totals['spectrum']):
        print(*key, totals['spectrum'][key], totals['starts'][key])
    print('All first-change tables are fourfold ambiguous across signatures.')
    records = {w: len(obs) for w, obs in totals['records'].items()}
    print('Distinct records from raw simulations:', records)
    assert records == {'XZXZYZYXY': 256, 'XZYZYXYXZ': 128}


def square_word(n):
    """Grow a single calibration word by inserting one new name at each stage."""
    w = [0]
    for z in range(1, n):
        v = w[-1]
        w += [z, v, z]
        others = [i for i in reversed(range(z)) if i != v]
        for k in range(0, len(others), 3):
            block = others[k:k + 3]
            a = block[0]
            w += [a, z]
            if len(block) >= 2:
                w += [block[1]]
            if len(block) == 3:
                w += [block[2], a, z]
            elif len(block) == 2:
                w += [a]
    return w


def rank(n, w):
    """Symbolic binary coefficients indexed by off-diagonal E and n-1 initial bits.
    Propagate the potential. Derive each change from the next question pair.
    """
    # Initial labels occupy positions 0..n-2. Off-diagonal E entries
    # occupy n-1..n^2-2. No symmetry of the ordered outer table is assumed.
    b = [0] + [1 << (j - 1) for j in range(1, n)]
    E = [[0 if i == j else 1 << ((1 + i) * (n - 1) + j - (j > i))
          for j in range(n)] for i in range(n)]
    pivots = {}
    for i, j in zip(w, w[1:]):
        x = E[i][j] ^ b[i] ^ b[j]
        while x:
            pivot = x.bit_length()
            if pivot not in pivots:
                pivots[pivot] = x
                break
            x ^= pivots[pivot]
        b = [label ^ row[i] for label, row in zip(b, E)]
    return len(pivots)


def check_schedule():
    hist = Counter(rank(3, w) for w in product(Q, repeat=9))
    assert hist[8] == 60
    print('All 19683 labeled words of length nine, rank counts:', dict(sorted(hist.items())))
    assert ''.join(NAMES[i] for i in square_word(3)) == 'XZXZYZYXY'
    for n in range(1, 51):
        w = square_word(n)
        assert len(w) == n * n and rank(n, w) == len(w) - 1
    print('Square calibration reached rank n^2 - 1 with n^2 questions for n = 1 through 50.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    check_signatures()
    check_schedule()
