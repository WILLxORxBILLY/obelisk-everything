"""Exact finite checks for the two readout policies and partial transcripts.

Python 3.9+, standard library. Run python3 -B check.py.
The optional --write flag creates example.json once, without overwriting it.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
import json
from math import comb
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable Python assertions")


def words(k):
    return ["".join(t) for t in product("01", repeat=k)]


def complement(t):
    return t.translate(str.maketrans("01", "10"))


def state(s, t):
    # Real amplitudes with omitted normalization by the Euclidean norm.
    return {"0" + t: 1, "1" + complement(t): (-1) ** s}


def inner(a, b):
    return sum(v * b.get(w, 0) for w, v in a.items())


def kraus(vector, outcome, policy):
    """Apply U P_outcome, where U is identity or a cyclic permutation."""
    return {(w[1:] + w[0] if policy == "rotate" else w): v
            for w, v in vector.items() if w[0] == outcome}


def paths(start, policy, length):
    # Keep every nonzero branch, using the exact Born probabilities at each node.
    rows = [("", start, Fraction(1), None)]
    for _ in range(length):
        children = []
        for prefix, vec, mass, first in rows:
            for a in "01":
                out = kraus(vec, a, policy)
                if out:
                    p = Fraction(inner(out, out), inner(vec, vec))
                    children.append((prefix + a, out, mass * p, first or out))
        rows = children
        assert sum(row[2] for row in rows) == 1
    return rows


def check_states(k):
    alphabet = {(s, t): state(s, t) for s in range(2) for t in words(k)}
    d = 1 << (k + 1)
    assert len(alphabet) == d
    for x, vec in alphabet.items():
        assert all(inner(vec, u) == 2 * int(x == y) for y, u in alphabet.items())
    length = 2 * (k + 1)
    records = {}
    for policy in ("repeat", "rotate"):
        # K_a maps precisely the basis columns in sector a to mutually
        # orthogonal unit columns, so its effect is exactly P_a.
        for a in "01":
            images = set()
            for z in words(k + 1):
                out = kraus({z: 1}, a, policy)
                assert inner(out, out) == int(z[0] == a)
                if out:
                    images.update(out)
            assert len(images) == d // 2
        rows = {x: paths(v, policy, length) for x, v in alphabet.items()}
        records[policy] = rows
        for (s, t), pair in rows.items():
            assert len(pair) == 2
            for j in range(length):
                assert sum(p for y, _, p, _ in pair if y[j] == "0") == Fraction(1, 2)
            for y, _, p, first in pair:
                assert p == Fraction(1, 2) and len(first) == 1
                branch = y[0] + (t if y[0] == "0" else complement(t))
                expected = y[0] * length if policy == "repeat" else branch * 2
                assert y == expected
        for m in range(1, length + 1):
            # Lower count from every concrete transcript's support. Upper count
            # from one label assignment common to both random branches.
            by_report = defaultdict(set)
            decoder = {}
            labels = set()
            for (s, t), pair in rows.items():
                label = str(s) + (t if policy == "repeat" else t[m - 1:])
                labels.add(label)
                for y, _, _, _ in pair:
                    short = y[:m]
                    by_report[short].add((s, t))
                    key = (short, label)
                    assert decoder.setdefault(key, (s, t)) == (s, t)
            bits = k + 1 if policy == "repeat" else max(1, k + 2 - m)
            assert {len(cell) for cell in by_report.values()} == {len(labels)} == {1 << bits}
    return records


def bell_table(records):
    result = {"dimension": 4, "amplitude_divisor": "sqrt(2)", "branch_probability": "1/2",
              "repeat_bits": 2, "rotate_bits": 1, "preparations": []}
    for s, t in records["repeat"]:
        vec = state(s, t)
        entry = {"s": s, "t": t, "basis": list(vec), "coefficients": list(vec.values())}
        for policy, rows in records.items():
            entry[policy] = []
            for y, _, _, first in rows[s, t]:
                (basis, amplitude), = first.items()
                entry[policy].append({"reports": y[:2], "state_after_first": basis, "phase": amplitude})
        result["preparations"].append(entry)
    return result


def check_repeatable_control():
    """Compare two P-repeatable instruments before reading qubit two."""
    for rotate in (False, True):
        # The two columns of the unnormalized Hadamard have squared norm two.
        matrix = ((1, 1), (1, -1)) if rotate else ((1, 0), (0, 1))
        scale = 2 if rotate else 1
        for i, j in product(range(2), repeat=2):
            assert sum(row[i] * row[j] for row in matrix) == scale * int(i == j)
        support = defaultdict(set)
        for s, t in product(range(2), words(1)):
            vec = state(s, t)
            probs = {}
            for a in "01":
                out = {a + str(i): sum(row[j] * vec.get(a + str(j), 0) for j in range(2))
                       for i, row in enumerate(matrix)}
                assert inner(out, out) == scale
                assert kraus(out, a, "repeat") == out
                for y in "01":
                    mass = sum(b * b for w, b in out.items() if w[1] == y)
                    p = Fraction(mass, scale * inner(vec, vec))
                    assert p == (Fraction(1, 4) if rotate else Fraction(int(a) ^ int(y) == int(t), 2))
                    probs[a, y] = p
                    if p:
                        support[a, y].add((s, t))
            for j in (0, 1):
                assert sum(p for q, p in probs.items() if q[j] == "0") == Fraction(1, 2)
        assert set(map(len, support.values())) == {4 if rotate else 2}


def shared_label(s, t):
    return str(s) + (t[1:] if t[0] == "0" else complement(t[1:]))


def subset_test(k, r, records):
    menus = list(combinations(range(1, k + 1), r))
    groups = set()
    tight = k > 3 * (r - 1)
    alphabet = words(k)
    if not tight:
        # Span of two words whose columns cycle through 01, 10, 11.
        a = "".join("011"[i % 3] for i in range(k))
        b = "".join("101"[i % 3] for i in range(k))
        span = (0, int(a, 2), int(b, 2), int(a, 2) ^ int(b, 2))
        assert len(set(span)) == 4
    labels = {}
    for s, t in records:
        if tight:
            label = shared_label(s, t)
        else:
            label = (s, min(int(t, 2) ^ z for z in span))
        labels[s, t] = label
        groups.add(label)
    assert len(groups) == 1 << (k if tight else k - 1)
    for menu in menus:
        fixed = {}
        known = {}
        support = Counter()
        for (s, t), rows in records.items():
            individual = str(s) + "".join(c for i, c in enumerate(t, 1) if i not in menu)
            for y, _, _, _ in rows:
                seen = y[0] + "".join(y[j] for j in menu)
                support[seen] += 1
                for bank, tag in ((fixed, labels[s, t]), (known, individual)):
                    assert bank.setdefault((tag, seen), (s, t)) == (s, t)
        assert len(support) == 1 << (r + 1)
        assert set(support.values()) == {1 << (k + 1 - r)}

    # Direct zero-error compatibility from the retained transcripts. XOR
    # translation preserves equality of bits, so any candidate group can be
    # translated to contain 0. A repeated t always causes a collision.
    allowed = {int(t, 2) for t in alphabet if all(any(t[j - 1] == "1" for j in S) for S in menus)}
    assert allowed == {x for x in range(1 << k) if bin(x).count("1") > k - r}
    has_triple = any(a ^ b in allowed for a, b in combinations(allowed, 2))
    assert has_triple == (not tight)
    if k == 3 * (r - 1):
        # An exhaustive search for five mutually compatible words, up to translation.
        assert not any(all(a ^ b in allowed for a, b in combinations(four, 2))
                       for four in combinations(allowed, 4))
    if (k, r) == (4, 2):
        return {"k": k, "r": r, "menus": menus, "individual_bits": 3, "shared_bits": 4,
                "preparations": [{"s": s, "t": t, "label": labels[s, t],
                                  "reports": [y[:k + 1] for y, _, _, _ in rows]}
                                 for (s, t), rows in records.items()]}


def run():
    data = {}
    count = 0
    check_repeatable_control()
    for k in range(1, 9):
        policies = check_states(k)
        if k == 1:
            data["bell"] = bell_table(policies)
        for r in range(1, k + 1):
            sample = subset_test(k, r, policies["rotate"])
            if sample:
                data["hidden"] = sample
            count += comb(k, r)
    print("Exact integer amplitudes and rational Born weights. No random sampling.")
    print("k=1..8, dimensions 4..512. Orthogonal basis, sharp effects and both branch laws passed.")
    print("All prefixes through 2(k+1) reports: marginals, transcript supports and decoder labels passed.")
    print("Bell basis, two reports: repeat 2 bits, cyclic shift 1 bit.")
    print("Two P-repeatable first instruments, then qubit two: plain 1 bit, Hadamard 2 bits.")
    print("All", count, "nonempty retained subsets checked for the separate and shared encoders.")
    print("All 36 (k,r) cases passed the compatibility test for existence of a triple.")
    print("Boundary cases (3,2), (6,3): four per group attained and no five compatible words.")
    print("k=4, r=2: 32 preparations, six possible subsets, 3 separate bits and 4 shared bits.")
    print("General instrument optimality and unbounded families use the written proofs.")
    return data


if __name__ == "__main__":
    result = json.dumps(run(), indent=2) + "\n"
    target = Path(__file__).with_name("example.json")
    if sys.argv[1:] == ["--write"]:
        with target.open("x") as handle:
            handle.write(result)
    elif sys.argv[1:]:
        raise SystemExit("Expected no arguments or --write")
    assert target.read_text() == result
    print("example.json reproduced exactly.")
