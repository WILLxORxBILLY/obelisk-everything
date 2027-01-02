"""Bounded replay on integer ports at infinity. Only Python's standard library.

Products are written in algebra order, with the rightmost step run first.
A test of an affine map on the origin and two basis points determines its
entire action. The lists of programs and labels tested here are finite.
"""
from collections import Counter
from itertools import combinations, product


def words(alphabet, max_length):
    for n in range(max_length + 1):
        for symbols in product(alphabet, repeat=n):
            yield "".join(symbols)


def reflect(p, x):
    """The exchange with anchors infinity (None) and p."""
    return None if x is None else 2*p - x


def single(word, x):
    # F fixes 0, G fixes 1. Each is its own inverse.
    for symbol in reversed(word):
        x = reflect({"F": 0, "G": 1}[symbol], x)
    return x


def reply(a, b):
    """Read the commutator's translation in powers of T = GF."""
    loop = a + b + a[::-1] + b[::-1]
    shift = single(loop, 0)
    assert shift % 4 == 0
    assert single(loop, None) is None
    assert all(single(loop, x) == x + shift for x in (-3, 1, 5))
    return shift // 2


def check_single():
    programs = tuple(words("FG", 4))
    for a, b in product(programs, repeat=2):
        m = reply(a, b)
        witness = ("GF" if m >= 0 else "FG") * (abs(m) // 2)
        assert reply(witness, "F") == m
        # A translation commuting with both programs has to be trivial.
        assert (all(single(w, 2*m) == single(w, 0) + 2*m for w in (a, b))) == (m == 0)
    replies = [(reply(x, "F"), reply("G", "F"), reply(x + "G", "F"))
               for x in ("G", "GF")]
    assert replies == [(2, 2, 0), (2, 2, 4)]
    print(f"One register: {len(programs)**2} pairs. (first, second, total) in T powers: {replies}")


def run(word, point):
    """Two literal exchanges per gate, on ports rather than indices."""
    x, y = point
    for g in reversed(word):
        if g == "V":
            x = reflect(1, reflect(0, x))
        elif g == "W":
            y = reflect(1, reflect(0, y))
        elif g == "U":
            y = reflect(x, reflect(0, y))
        elif g == "D":
            x = reflect(y, reflect(0, x))
        elif g == "v":
            x = reflect(0, reflect(1, x))
        elif g == "w":
            y = reflect(0, reflect(1, y))
        elif g == "u":
            y = reflect(0, reflect(x, y))
        elif g == "d":
            x = reflect(0, reflect(y, x))
        else:
            raise ValueError(g)
    return x, y


def inverse(w):
    return w[::-1].swapcase()


def loop(a, b):
    return a + b + inverse(a) + inverse(b)


def power(g, n):
    return (g if n >= 0 else inverse(g)) * abs(n)


def signature(w):
    return tuple(run(w, p) for p in ((0, 0), (2, 0), (0, 2)))


def check_gates():
    # Both coordinates here are T indices. The second index need not be even.
    for x, y in product(range(-3, 4), repeat=2):
        start = (2*x, 2*y)
        for g, (a, b) in zip("VWUD", ((x+1, y), (x, y+1), (x, y+2*x), (x+2*y, y))):
            assert run(g, start) == (2*a, 2*b)
            assert run(inverse(g) + g, start) == run(g + inverse(g), start) == start
    classes = {}
    for a, b in combinations("VWUD", 2):
        k = loop(a, b)
        if signature(k) == signature(""):
            kind = "trivial"
        elif all(signature(k + g) == signature(g + k) for g in (a, b)):
            kind = "central"
        else:
            kind = "noncentral"
        classes[a+b] = kind
    assert classes == {"VW": "trivial", "VU": "central", "VD": "trivial",
                       "WU": "trivial", "WD": "central", "UD": "noncentral"}
    print("Six unordered gate pairs (centrality relative to the pair):", dict(Counter(classes.values())))


def encode(n, t):
    return 2*n, 4*t


def observe(w):
    """Recover (a,b,c) from the action on two encoded points."""
    x, y = run(w, encode(0, 0))
    r, s = run(w, encode(1, 0))
    assert x % 2 == y % 4 == s % 4 == 0 and r == x + 2
    return (s - y) // 4, x // 2, y // 4


def check_loops():
    for n, t in product(range(-4, 5), repeat=2):
        for g, expected in zip("UuVv", ((n, t+n), (n, t-n), (n+1, t), (n-1, t))):
            assert run(g, encode(n, t)) == encode(*expected)
    programs = tuple(words("UuVv", 3))
    for w in programs:
        a, b, c = observe(w)
        assert observe(inverse(w)) == (-a, -b, a*b - c)
        for n, t in ((-2, 1), (0, -3), (3, 2)):
            assert run(w, encode(n, t)) == encode(n+b, t+a*n+c)
    for w, z in product(programs, repeat=2):
        a, b, c = observe(w)
        d, e, f = observe(z)
        assert observe(w+z) == (a+d, b+e, c+f+a*e)
        k = loop(w, z)
        for n, t in ((-2, 1), (0, -3), (3, 2)):
            assert run(k, encode(n, t)) == encode(n, t+a*e-d*b)
    print(f"Encoded U,V and inverses: {len(programs)**2} ordered loop pairs, three starts each.")
    for a, b, expected in (
        ("UUU", "VV", [(3, 0, 0), (3, 2, 6), (0, 2, 6), (0, 0, 6)]),
        ("VV", "UUU", [(0, 2, 0), (3, 2, 0), (3, 0, -6), (0, 0, -6)]),
    ):
        # Algebraic prefixes, each applied afresh to the same input.
        path = [observe(p) for p in (a, a+b, a+b+inverse(a), loop(a, b))]
        assert path == expected
        print(f"{a}, {b} prefix forms:", path)


LETTERS = {"a": ("V", ""), "b": ("", "V"), "s": ("U", "U"), "t": ("U", "u")}
BAGS = tuple(product((-1, 0, 1), repeat=4))


def compile_word(word):
    left = right = ""
    for letter in word:
        p, q = LETTERS[letter.lower()]
        if letter.isupper():
            p, q = inverse(p), inverse(q)
        left += p
        right += q
    return left, right


def bag(word):
    return tuple(word.count(g) - word.count(g.upper()) for g in LETTERS)


def H(x):
    a, b, s, t = x
    return -s-t, t-s, a+b, a-b


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def check_words():
    canonical = ["".join(power(g, n) for g, n in zip(LETTERS, x)) for x in BAGS]
    assert tuple(map(bag, canonical)) == BAGS
    samples = dict.fromkeys((*words("abstABST", 2), *canonical))
    programs = {}
    profiles = {}
    for w in samples:
        a, b, s, t = x = bag(w)
        p, q = compile_word(w)
        assert observe(p)[:2] == (s+t, a) and observe(q)[:2] == (s-t, b)
        assert compile_word(inverse(w)) == (inverse(p), inverse(q))
        programs[w] = x, p, q
    assert observe(programs["sa"][1]) != observe(programs["as"][1])
    for x, p, q in programs.values():
        profile = []
        for w, (y, r, s) in programs.items():
            comparison = loop(p, r) + loop(q, s)
            n, t = -2, 3
            out = run(comparison, encode(n, t))
            assert out == encode(n, t + dot(x, H(y)))
            if w in LETTERS:
                profile.append(out)
        assert profiles.setdefault(tuple(profile), x) == x
    assert len(profiles) == len(set(map(bag, samples)))
    print(f"Record programs: {len(samples)**2} ordered pairs. Four probes separate {len(profiles)} bags.")


def flip(x):
    a, b, s, t = x
    return -b, a, -t, s


def response_program(z, x):
    return power("U", dot(z, x)) + power("V", dot(H(z), x))


def quadratic(z, x):
    p = flip(z)
    k = loop(response_program(p, x), response_program(p, H(x)))
    n, t = 2, -3
    out = run(k, encode(n, t))
    count = 2*dot(p, x)**2 + dot(H(p), x)**2
    assert out == encode(n, t+count)
    return (out[1] - 4*t) // 4


def check_quadratic():
    for z, x in product(BAGS, repeat=2):
        assert H(H(x)) == tuple(-2*i for i in x)
        c = quadratic(z, x)
        assert c >= 0 and c + quadratic(flip(z), x) == 2*dot(z, z)*dot(x, x)
    assert quadratic((1, 0, 0, 0), (0, 0, 1, 0)) == 1
    print(f"Quadratic commutator and complement: {len(BAGS)**2} label and input pairs.")


def compile_columns(p, w):
    # The finite five-output table, evaluated without taking dot products.
    # Rows and columns in a, b, s, t order. Reversal transposes the lookup.
    table = ("0ACd", "a0dd", "dC0A", "CCa0")
    commands = {"0": ("", ""), "A": ("U", "VV"), "a": ("u", "vv"),
                "C": ("V", "u"), "d": ("v", "U")}
    left, right = [], []
    for i, j in product(p, w):
        m, n = "abst".index(i.lower()), "abst".index(j.lower())
        if i.isupper() != j.isupper():
            m, n = n, m
        x, y = commands[table[m][n]]
        left.append(x)
        right.append(y)
    return "".join(left), "".join(right)


def check_compiler():
    tests = tuple(words("abstABST", 2))
    for p, w in product(tests, repeat=2):
        x, y = compile_columns(p, w)
        z, v = flip(bag(p)), bag(w)
        a, b = dot(z, v), dot(H(z), v)
        assert observe(x)[:2] == (a, b)
        assert observe(y)[:2] == (-b, 2*a)
        assert observe(loop(x, y)) == (0, 0, 2*a*a+b*b)
    for n in range(1, 5):
        x, y = compile_columns("a"*n, "s"*n)
        assert observe(loop(x, y)) == (0, 0, n**4)
    for p, w, expected in (("a", "bbs", 9), ("a", "bs", 3), ("a", "bst", 2),
                            ("a", "st", 0), ("a", "sT", 4)):
        x, y = compile_columns(p, w)
        assert observe(loop(x, y)) == (0, 0, expected)
    print(f"Direct command table: {len(tests)**2} input pairs. Joint copies give 1, 16, 81, 256.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    check_single()
    check_gates()
    check_loops()
    check_words()
    check_quadratic()
    check_compiler()
