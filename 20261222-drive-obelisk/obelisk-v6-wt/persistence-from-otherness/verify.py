#!/usr/bin/env python3
"""Independent finite checks. Run python3 -B verify.py with ordinary assertions.
A machine is a table (state, question) -> (answer before update, next state).
Only adjacent answer changes are observed. No Lean or external libraries needed.
"""
from collections import Counter
from itertools import combinations, permutations, product

if not __debug__:
    raise SystemExit("Run without -O so the checks are active.")

ROOT = -1
BITS = (0, 1)
LOOP = (0, 1, 2, 0)


def run(machine, state, word):
    answers = []
    for i in word:
        a, state = machine[state, i]
        answers.append(a)
    return tuple(x ^ y for x, y in zip(answers, answers[1:])), state


def closure(seed, advance):
    seen = set(seed)
    todo = list(seen)
    while todo:
        for item in advance(todo.pop()):
            if item not in seen:
                seen.add(item)
                todo.append(item)
    return seen


def analysis(machine, questions, states):
    """All lengths, via finite reachability and a fixed point on state pairs."""
    reach = {s: closure([s], lambda p: (machine[p, i][1] for i in questions))
             for s in states}
    pairs = list(product(states, repeat=2))
    children = {(p, r): {(machine[p, i][1], machine[r, i][1]) for i in questions}
                for p, r in pairs}
    # Every disagreement has a first differing adjacent change after a prefix.
    tests = {p: tuple(run(machine, p, w)[0] for w in product(questions, repeat=2))
             for p in states}
    distinguish = {(p, r) for p, r in pairs if tests[p] != tests[r]}
    while True:
        extra = {pair for pair in pairs if children[pair] & distinguish} - distinguish
        if not extra:
            break
        distinguish.update(extra)
    return reach, children, distinguish


def native(flip=0):
    # Three nonzero two-bit strings, plus the empty preparation.
    return {(p, i): (flip ^ int(p != ROOT and p != i), ((p+1) ^ (i+1)) - 1)
            for p in range(ROOT, 3) for i in range(3)}


def unrestricted(n):
    """No permutation symmetry or prior choice of the initial answer bits."""
    Q, states = range(n), range(ROOT, n)
    triples = list(permutations(Q, 3))
    cells = list(product(Q, repeat=2))
    survivors = []
    for b in product(BITS, repeat=n):
        # ii -> 0 and the first change of ijki -> 1 force these answer rows.
        A = {ROOT: b, **{i: tuple(b[i] ^ (i != j) for j in Q) for i in Q}}
        assert len({A[i] for i in Q}) == n
        # If i returned immediately to ROOT, ijki and jki would end at
        # the same read of i. They demand b[i] and b[j], respectively.
        for i, j, k in triples:
            assert A[i] != b or b[i] != b[j]
        # The third read in ijki is b[i]. If its state is ROOT, the
        # next state is k, so we can also check the fourth read now.
        domains = [[p for p in states if i == j or all(
                    A[p][k] == b[i] and (p != ROOT or A[k][i] == b[i])
                    for k in Q if k != i and k != j)] for i, j in cells]
        for targets in product(*domains):
            M = {(ROOT, i): (b[i], i) for i in Q}
            M.update({(i, j): (A[i][j], p) for (i, j), p in zip(cells, targets)})
            if all(run(M, ROOT, (i, j, k, i))[0] == (1, 1, 0) for i, j, k in triples):
                assert all(run(M, ROOT, (i, i))[0] == (0,) for i in Q)
                survivors.append(M)
    assert len(survivors) == (2 if n == 3 else 0)
    if n == 3:
        assert all(native(flip) in survivors for flip in BITS)
    print(f"  n={n}, {len(triples)} ordered loops, {2**n} root rows,"
          f" {len(survivors)} surviving labeled machines")


def normalized(n):
    """Enumerate choices on three orbits, checking every renaming."""
    Q = range(n)
    states = range(ROOT, n)
    for neutral, cross, enter, stay, which in product(
            BITS, BITS, BITS, BITS, range(4 if n == 3 else 3)):
        M = {}
        for p, i in product(states, Q):
            if p == ROOT:
                M[p, i] = (neutral, i if enter else ROOT)
            elif p == i:
                M[p, i] = (0, i if stay else ROOT)
            else:
                # The stabilizer of (p,i) can fix a third name only for n=3.
                M[p, i] = (cross, (ROOT, p, i, 3-p-i)[which])
        for perm in permutations(Q):
            f = dict(enumerate(perm))
            f[ROOT] = ROOT
            assert all(M[f[p], f[i]] == (a, f[t]) for (p, i), (a, t) in M.items())
        yield M


def symmetric(n):
    Q = range(n)
    machines = list(normalized(n))
    assert len({tuple(M.values()) for M in machines}) == (64 if n == 3 else 48)
    records = [run(M, ROOT, LOOP)[0] for M in machines]
    counts = [sum(r[:k] == (1, 1, 0)[:k] for r in records) for k in range(4)]
    assert counts == ([64, 16, 6, 1] if n == 3 else [48, 12, 4, 0])
    print(f"  n={n}, survivors for empty / 1 / 11 / 110 = {counts}")
    if n == 3:
        target = native()
        assert machines[records.index((1, 1, 0))] == target
        lossy = []
        for M in machines:
            reach, children, different = analysis(M, Q, range(ROOT, n))
            lossy.append(any(pair in different and not children[pair] <= different
                             for pair in product(reach[ROOT], repeat=2)))
        joint = set(range(len(machines)))
        for length in range(4):
            sizes, rivals = Counter(), Counter()
            for word in product(Q, repeat=length):
                wanted = run(target, ROOT, word)[0]
                hits = {j for j, M in enumerate(machines) if run(M, ROOT, word)[0] == wanted}
                sizes[len(hits)] += 1
                rivals[sum(lossy[j] for j in hits)] += 1
                assert any(lossy[j] for j in hits)
                joint &= hits
            print(f"    length {length}, matches -> words {dict(sizes)},"
                  f" merging matches -> words {dict(rivals)}, cumulative joint survivors {len(joint)}")
        assert len(joint) == 1


def countdown(n, budget):
    """A fully repeatable hidden counter. Compare every prefix up to exhaustion."""
    Q = range(n)
    mask = (1 << n) - 1
    states = list(product(range(mask + 1), range(budget + 1)))
    M = {}
    for (v, t), i in product(states, Q):
        bit = 1 << i
        w = v ^ (mask ^ bit) if t else v & bit
        M[(v, t), i] = (int(bool(v & bit)), (w, max(0, t-1)))
    start = (0, budget)
    assert all(run(M, p, (i, i))[0] == (0,) for p, i in product(states, Q))
    for i, j in permutations(Q, 2):
        reset = (i,) * (budget + 1) + (j,)
        assert all(run(M, p, reset)[1] == (0, 0) for p in states)
    if budget >= 3:
        assert all(run(M, start, (i, j, k, i))[0] == (1, 1, 0)
                   for i, j, k in permutations(Q, 3))
    if n == 3:
        target = native()
        for length in range(budget + 2):
            assert all(run(M, start, w)[0] == run(target, ROOT, w)[0]
                       for w in product(Q, repeat=length))
    print(f"  n={n}, budget {budget}, {len(states)} raw states,"
          f" common reset verified at length {budget+2}")


def matching(n):
    """Pair consecutive names. Every perfect matching is a relabeling."""
    Q = range(n)
    M = {(p, i): (1, p) if i == (p ^ 1) else (0, i) for p, i in product(Q, repeat=2)}
    reach, _, different = analysis(M, Q, Q)
    assert len(different) == n * (n-1)
    for p in Q:
        assert len(reach[p]) == n
        assert len({M[s, p][1] for s in Q}) == 2
        for i in Q:
            assert run(M, p, (i, i))[0] == (0,)
    for p, r in product(Q, repeat=2):
        assert sum(M[p, i] == M[r, i] == (0, i) for i in Q) == n - len({p, r})
    resets = [(i, j) for i, j in product(Q, repeat=2)
              if all(run(M, p, (i, j))[1] == j for p in Q)]
    assert len(resets) == n * (n-2)
    print(f"  n={n}, {len(different)//2} distinguishable pairs,"
          f" {n-2} silent erasers per distinct pair, {len(resets)} two-letter resets")


def endpoint_tables(n):
    Q = range(n)
    pairs = list(product(Q, repeat=2))
    edges = list(combinations(Q, 2))
    counts = Counter()
    for bits in product(BITS, repeat=len(edges)):
        D = {(i, i): 0 for i in Q}
        for (i, j), b in zip(edges, bits):
            D[i, j] = D[j, i] = b
        forks = [(p, q, r) for p, q, r in product(Q, repeat=3)
                 if (D[p, q], D[q, r], D[p, r]) == (0, 0, 1)]
        counts['tables'] += 1
        counts['closed'] += not forks
        all_no_loss = all_hold = True
        for rule in product(BITS, repeat=2):
            M = {(p, i): (d, i if rule[d] else p) for (p, i), d in D.items()}
            counts['rules'] += 1
            assert all(run(M, p, (q, p))[1] == p for p, q in pairs)
            reach, children, different = analysis(M, Q, Q)
            # Test common-word merging for each pair reachable from a common root.
            accessible = set().union(*(set(product(R, repeat=2)) for R in reach.values()))
            assert all(any(x == y for x, y in closure([pair], children.get))
                       for pair in accessible)
            if any(run(M, p, (q, q))[0] != (0,) for p, q in pairs):
                continue
            counts['repeatable'] += 1
            # One-step preservation at all eligible pairs is equivalent to
            # arbitrary-word preservation by iteration.
            no_loss = all(children[pair] <= different for pair in accessible & different)
            holds = all(D[x, y] for pair in pairs if D[pair] for x, y in children[pair])
            all_no_loss &= no_loss
            all_hold &= holds
            counts['loss'] += not no_loss
            if rule == (1, 0):
                for p, q, r in forks:
                    assert M[q, p][1] == p and M[q, r][1] == r
                    assert run(M, p, (p, q))[0] == (0,) and run(M, r, (p, q))[0] == (1,)
                    assert M[p, q] == M[r, q] == (0, q)
        assert all_no_loss == all_hold == (not forks)
    print(f"  n={n}, {counts['tables']} tables, {counts['closed']} closed,"
          f" {counts['rules']} rules tested, {counts['repeatable']} repeatable,"
          f" {counts['loss']} repeatable with loss")


if __name__ == "__main__":
    print("Minimal machines, without renaming symmetry")
    for size in (3, 4):
        unrestricted(size)
    print("Normalized symmetric machines, one active state per name and a root")
    for size in (3, 4):
        symmetric(size)
    print("Hidden countdown, every native trial through budget + 1 at n=3,"
          " all ordered loops for budgets at least 3")
    for size, budget in [(3, 0), (3, 3), (3, 6), (4, 3)]:
        countdown(size, budget)
    print("Silent erasure on perfect matchings")
    for size in (4, 6, 8, 10):
        matching(size)
    print("Missing triangle, every symmetric zero-diagonal table and four endpoint rules")
    for size in range(1, 5):
        endpoint_tables(size)
    print("All finite checks passed.")
