"""Binary Gram circuit compiler and exact finite replay. Python 3.9+, standard library.

Vectors are binary integers. Positions (0,1), (2,3), ... are symplectic pairs.
The first input columns are fixed reference basis vectors. All other columns
are free input slots. A coefficient mask selects columns to XOR. Gram keys
list the entries (i,j) with i<j in lexicographic order.

    gate = compile_map(2, {(1,): (2, 1)}, 2)
    assert gate.run((1, 2)) == (2, 1)     # swap on a positive pair
    assert gate.run((1, 1)) == (0, 0)     # omitted keys output zero
    test = compile_reading(2, {(1,)})
    assert B(*test.run((1, 2))) == 1

Each circuit instruction (v,s) means join s with its flip in direction v.
The two masks v and s use only input and preceding gate wires. No generated
instruction queries a Gram key or uses external Boolean control.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import factorial


@lru_cache(None)
def B(x, y):
    result = 0
    while x and y:
        result ^= ((x >> 1) & y ^ (y >> 1) & x) & 1
        x >>= 2
        y >>= 2
    return result


def join(cols, mask):
    value = 0
    while mask:
        bit = mask & -mask
        value ^= cols[bit.bit_length() - 1]
        mask ^= bit
    return value


def gram(cols):
    return tuple(B(x, y) for x, y in combinations(cols, 2))


class Circuit:
    def __init__(self, n):
        self.n = n
        self.gates = []
        self.cache = {}
        self.outputs = ()

    def project(self, v, s):
        if not v or not s or v == s:
            return 0
        if (v, s) not in self.cache:
            self.cache[v, s] = 1 << (self.n + len(self.gates))
            self.gates.append((v, s))
        return self.cache[v, s]

    def select(self, x, a, y):
        if not y:
            return 0
        u = self.project(x, a)
        v = self.project(a ^ y, u)
        return self.project(y ^ v, u) ^ v

    def run(self, cols):
        if len(cols) != self.n:
            raise ValueError("wrong input arity")
        wires = list(cols)
        for v_mask, s_mask in self.gates:
            v, s = join(wires, v_mask), join(wires, s_mask)
            flip = s ^ (B(s, v) * v)
            wires.append(s ^ flip)
        return tuple(join(wires, mask) for mask in self.outputs)


def compile_map(n, table, outputs=1):
    """Compile {gram_key: tuple_of_output_masks}, extending by zero."""
    circuit = Circuit(n)
    pairs = list(combinations(range(n), 2))
    out = [0] * outputs
    for key, coefficients in sorted(table.items()):
        if len(key) != len(pairs) or any(b not in (0, 1) for b in key):
            raise ValueError("invalid Gram key")
        if len(coefficients) != outputs or any(c < 0 or c >= 1 << n for c in coefficients):
            raise ValueError("invalid coefficient list")
        for k, value in enumerate(coefficients):
            for bit, (i, j) in zip(key, pairs):
                selected = circuit.select(1 << i, 1 << j, value)
                value = selected if bit else selected ^ value
            out[k] ^= value
    circuit.outputs = tuple(out)
    return circuit


def compile_reading(n, positive):
    """Compare the two output wires to detect membership in positive."""
    pairs = list(combinations(range(n), 2))
    table = {}
    for key in positive:
        if len(key) != len(pairs) or 1 not in key:
            raise ValueError("a positive Gram key must contain a 1")
        i, j = pairs[key.index(1)]
        table[key] = (1 << i, 1 << j)
    return compile_map(n, table, 2)


def check_selector():
    # Enumerate every two-gate circuit on the symplectic plane, keeping
    # duplicate joins. Truth tables are tuples of vectors, one per input.
    triples = list(product(range(4), repeat=3))
    target = tuple(B(x, a) * y for x, a, y in triples)

    def xor(p, q):
        return tuple(x ^ y for x, y in zip(p, q))

    def project(p, q):
        return tuple(B(x, y) * x for x, y in zip(p, q))

    linear = [tuple(join(cols, mask) for cols in triples) for mask in range(8)]
    attempts = 0
    for e, f in product(linear, repeat=2):
        u = project(e, f)
        before = linear + [xor(w, u) for w in linear]
        # Either the final join omits the second gate or includes it.
        assert target not in before
        for c, h in product(before, repeat=2):
            assert xor(target, project(c, h)) not in before
            attempts += 1
    selector = Circuit(3)
    selector.outputs = (selector.select(1, 2, 4),)
    assert len(selector.gates) == 3
    for x, a, y in product(range(16), repeat=3):
        assert selector.run((x, a, y)) == (B(x, a) * y,)
    print("selector  d=2  triples=64  two_gate_choices=%d  matches=0" % attempts)
    print("selector  d=4  triples=4096  gates=%s  output=%d" %
          (selector.gates, selector.outputs[0]))


@lru_cache(None)
def subspaces(n):
    seen = {frozenset([0])}
    for v in range(1, 1 << n):
        seen.update(K | frozenset(v ^ u for u in K) for K in tuple(seen) if v not in K)
    return seen


def dim(space):
    return len(space).bit_length() - 1


def radical(n, key):
    rows = [0] * n
    for bit, (i, j) in zip(key, combinations(range(n), 2)):
        rows[i] |= bit << j
        rows[j] |= bit << i
    return frozenset(v for v in range(1 << n) if join(rows, v) == 0)


def kernel(cols):
    return frozenset(v for v in range(1 << len(cols)) if join(cols, v) == 0)


def check_case(d, refs, m):
    r, n = len(refs), len(refs) + m
    assert kernel(refs) == {0}
    U = frozenset(range(1 << r))
    fibers = defaultdict(list)
    for inputs in product(range(1 << d), repeat=m):
        cols = refs + inputs
        fibers[gram(cols)].append(cols)

    # Generate all alternating forms with the given reference block.
    pairs = list(combinations(range(n), 2))
    variable = sum(j >= r for i, j in pairs)
    forms, exponent, kernels = 0, 0, 0
    for tail in product(range(2), repeat=variable):
        it = iter(tail)
        key = tuple(B(refs[i], refs[j]) if j < r else next(it) for i, j in pairs)
        R = radical(n, key)
        g, t = n - dim(R), dim(R & U)
        assert (key in fibers) == (g + 2*t <= d)
        if key not in fibers:
            continue
        forms += 1
        actual = {kernel(cols) for cols in fibers[key]}
        predicted = {K for K in subspaces(n)
                     if K <= R and K & U == {0} and g + 2*(dim(R) - dim(K)) <= d}
        assert actual == predicted
        kernels += len(actual)
        common = frozenset.intersection(*actual)
        assert common == (R if g == d else {0})
        exponent += n - dim(common)
    assert forms == len(fibers)

    # A deterministic multi-output function and a scalar predicate on forms.
    table = {G: ((i*7 + 1) % (1 << n), (i*3 + 2) % (1 << n))
             for i, G in enumerate(sorted(fibers))}
    positive = {G for G in fibers if sum(G) % 2}
    circuit = compile_map(n, table, 2)
    reader = compile_reading(n, positive)
    for G, examples in fibers.items():
        for cols in examples:
            assert circuit.run(cols) == tuple(join(cols, c) for c in table[G])
            assert B(*reader.run(cols)) == int(G in positive)
    print("d=%d  refs=%-9s m=%d  tuples=%4d  forms=%2d/%2d  (G,K)=%2d  "
          "vector_functions=2^%d  compiled_gates=%d+%d" %
          (d, str(refs), m, 1 << (d*m), forms, 1 << variable, kernels,
           exponent, len(circuit.gates), len(reader.gates)))


def check_composition():
    # On two plane inputs without references there are two Gram fibers.
    # Each coefficient matrix has two columns, each encoded by two bits.
    pairs = list(product(range(4), repeat=2))
    def apply(A, X):
        return tuple(join(X, c) for c in A)
    tables = {}
    for A in product(pairs, repeat=2):
        program = compile_map(2, {(0,): A[0], (1,): A[1]}, 2)
        actual = {X: program.run(X) for X in pairs}
        assert all(actual[X] == apply(A[B(*X)], X) for X in pairs)
        tables[A] = actual
    assert len({tuple(f.values()) for f in tables.values()}) == 256
    count = 0
    for A, f in tables.items():
        H = tuple(G * B(*A[G]) for G in (0, 1))
        predicted = len(set(H)) == 2 and all(B(*M) == 1 for M in A)
        assert predicted == (len(set(f.values())) == len(pairs))
        count += int(predicted)
        for C, h in tables.items():
            product_table = tuple(apply(C[H[G]], A[G]) for G in (0, 1))
            assert all(tables[product_table][X] == h[f[X]] for X in pairs)
    assert count == 36
    print("composition  d=2  m=2  refs=()  maps=256  ordered_pairs=65536  permutations=36")


def check_lifts():
    # One fixed vector and two free plane inputs. Compare actual fiber
    # bijections with invertible representatives, including collapsed lifts.
    fibers = defaultdict(list)
    for X in product(range(4), repeat=2):
        cols = (1,) + X
        fibers[gram(cols)].append(cols)
    partition = defaultdict(list)
    for G in fibers:
        R = radical(3, G)
        partition[(dim(R), R & {0, 1})].append(G)
    total = 1
    for group in partition.values():
        total *= factorial(len(group))
        for G in group:
            bijections, lifted = defaultdict(set), defaultdict(set)
            for a, b in product(range(8), repeat=2):
                A = (1, a, b)
                results = tuple(tuple(join(cols, c) for c in A) for cols in fibers[G])
                H = gram(results[0])
                assert {gram(Y) for Y in results} == {H}
                if len(set(results)) == len(results) == len(fibers[H]):
                    bijections[H].add(results)
                if kernel(A) == {0}:
                    lifted[H].add(results)
            assert set(lifted) == set(group)
            assert all(bijections[H] == lifted[H] for H in group)
            assert {len(actions) for actions in lifted.values()} == {len(lifted[G])}
            total *= len(lifted[G])
    assert total == 1105920
    print("lifts  d=2  m=2  refs=(1,)  Gram_orbit_sizes=%s  permutations=%d" %
          (sorted(map(len, partition.values())), total))


def check_samples():
    # Sharp cases occur on the zero Gram with d=2 and m=2. Test every
    # assignment on the binary plane line and every coefficient choice.
    for refs, sharp in [((1,), 4), ((), 3)]:
        samples = [refs + X for X in product(range(2), repeat=2)]
        fits = {tuple(join(X, c) for X in samples) for c in range(1 << len(samples[0]))}
        target = tuple(X[-1] * X[-2] for X in samples)
        def passes(values, size):
            return all(any(all(f[i] == values[i] for i in subset) for f in fits)
                       for subset in combinations(range(4), size))
        assert passes(target, sharp-1) and not passes(target, sharp)
        counts = [sum(passes(values, k) for values in product(range(2), repeat=4))
                  for k in range(1, 5)]
        assert counts == ([16, 16, 16, 8] if refs else [8, 8, 4, 4])
        print("samples  d=2  m=2  refs=%-4s  assignments_passing_sizes_1_to_4=%s  sharp=%d" %
              (str(refs), counts, sharp))


def basis(space):
    span, vectors = {0}, []
    for x in sorted(space):
        if x not in span:
            vectors.append(x)
            span |= {x ^ s for s in span}
    return tuple(vectors)


def check_swaps(d, m):
    """Independent enumeration by the supports of every possible displacement.

    A transposition adds the same vector difference to two specified tuples
    and vanishes elsewhere. On every Gram fiber one output displacement is a
    coefficient mask. Enumerate all such masks and keep the one- and two-point
    supports, including possible swaps across distinct fibers.
    """
    points = list(product(range(1 << d), repeat=m))
    moving, fixed = 0, 0
    for U in subspaces(d):
        refs = basis(U)
        fibers, keys = defaultdict(list), {}
        for X in points:
            keys[X] = gram(refs + X)
            fibers[keys[X]].append(X)
        singles, doubles = defaultdict(set), defaultdict(set)
        for fiber in fibers.values():
            for c in range(1, 1 << (m + len(refs))):
                support = []
                for X in fiber:
                    value = join(refs + X, c)
                    if value:
                        support.append((X, value))
                        if len(support) > 2:
                            break
                if len(support) == 1:
                    X, delta = support[0]
                    singles[X].add(delta)
                if len(support) == 2:
                    (X, dx), (Y, dy) = support
                    if dx == dy:
                        doubles[X, Y].add(dx)

        if len(refs) == d:
            # Singleton fibers with arbitrary displacements realize every pair.
            assert len(fibers) == len(points)
            assert all(len(singles[X]) == (1 << d) - 1 for X in points)
            continue
        actual = {(X, Y) for (X, Y), values in doubles.items()
                  if all((x ^ y) in values or x == y for x, y in zip(X, Y))}
        for X, values in list(singles.items()):
            for delta in product(values | {0}, repeat=m):
                Y = tuple(x ^ z for x, z in zip(X, delta))
                if X < Y and keys[X] != keys[Y] and set(delta) <= singles.get(Y, set()) | {0}:
                    actual.add((X, Y))

        predicted = set()
        if len(refs) == d - 1:
            z, = [v for v in range(1, 1 << d) if all(not B(v, u) for u in refs)]
            for X in points:
                alpha = tuple(B(x, z) for x in X)
                choices = [alpha] if any(alpha) else (product(range(2), repeat=m) if m <= 2 else [])
                for delta in choices:
                    Y = tuple(x ^ (bit*z) for x, bit in zip(X, delta))
                    if X < Y:
                        predicted.add((X, Y))
                        moving += int(any(alpha))
                        fixed += int(not any(alpha))
        assert actual == predicted, (d, m, refs, len(actual), len(predicted))
    print("tuple_swaps  d=%d  m=%d  stocks=%d  proper_stock_pairs_moving=%d  "
          "proper_stock_pairs_fixed=%d" % (d, m, len(subspaces(d)), moving, fixed))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    check_selector()
    for case in [(2, (), 3), (2, (1,), 2), (2, (1, 2), 2), (4, (), 3),
                 (4, (1, 2), 2), (4, (1, 4), 2), (4, (1, 2, 4), 2)]:
        check_case(*case)
    check_composition()
    check_lifts()
    check_samples()
    for dim_W in (2, 4):
        for arity in (1, 2, 3):
            check_swaps(dim_W, arity)
    print("PASS")
