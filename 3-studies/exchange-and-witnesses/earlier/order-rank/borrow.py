"""Run python3 -B borrow.py. Standard library only, Python 3.9+.

A word is a list of elementary gates in time order. No macros, masks,
products of input bits or branching survive compilation. Coordinates
0,1 are paired, then 2,3 and so on. z is the penultimate basis vector.
"""
from functools import lru_cache


def pair(a, b):
    return sum((a >> j & 1) * (b >> (j ^ 1) & 1)
               for j in range(a.bit_length())) % 2


def flip(a, b):
    return b ^ (a if pair(a, b) else 0)


def unit(j):
    return 1 << j


def inverse(word):
    return word[::-1]


def conjugate(g, h):
    # Return the map g h g^{-1}.
    return inverse(g) + h + g


def commutator(g, h):
    return inverse(h) + conjugate(g, h)


def fixed(a):
    return [('fy', a)]


def tx(a):
    return [('tx', a)]


def ty(a):
    return [('ty', a)]


live = [('Xy', 0)]   # y <- tau_x y
add_x = [('xy', 0)]  # y <- y + x
add_y = [('yx', 0)]  # x <- x + y


def turns(a, b):
    return fixed(b) + fixed(a)


class Compiler:
    def __init__(self, d):
        self.d = d
        self.s = d//2 - 1
        self.z = unit(d-2)
        self.axes = [unit(i) for i in range(d-2)] + [1 ^ self.z]
        # The final shear adds B(y,2) z to x. Each of its gates is affine.
        fx = [('fx', 2)]
        transfer = add_y + fx + add_y + fx
        shift = [('fx', 1), ('fx', 1 ^ self.z)]
        self.shear = transfer + conjugate(shift, transfer)

    @lru_cache(None)
    def carry(self, a, b, c, e):
        """Fixed flips carrying the ordered pair (a,b) to (c,e) in L."""
        assert 0 < max(a,b,c,e) < self.z and pair(a,b) == pair(c,e)
        assert a and b and a != b and c and e and c != e
        def route(x, y, mark):
            if x == y:
                return []
            if pair(x, y):
                return fixed(x ^ y)
            mid = next(t for t in range(1, self.z)
                       if pair(t, x) and pair(t, y) and pair(t ^ x, mark) == 0)
            return fixed(x ^ mid) + fixed(mid ^ y)
        g = route(a, c, 0)
        for _, v in g:
            b = flip(v, b)
        return g + route(b, e, c)

    def orthogonal(self, lit, a, b):
        """Literal-controlled tau_a tau_b for an independent orthogonal pair."""
        u, expected = lit
        p = u & (self.z - 1)
        v, t = (4, 8) if p < 4 else (1, 2)
        assert pair(u, v) == pair(u, t) == 0 and pair(v, t) == 1
        g = (fixed(u) + live)*2
        # tau_{Gv} tau_{G^-1 v} tau_{Gv} tau_v, shortened using G^3=1
        j = (fixed(v) + inverse(g))*2 + (fixed(v) + g)*2
        gate = j + conjugate(tx(t), j)
        if u & self.z:
            gate = conjugate(fixed(2) + fixed(2 ^ self.z), gate)
        gate = conjugate(self.carry(p, v, a, b), gate)
        return gate if expected else inverse(gate) + turns(a, b)

    def literal(self, lit):
        # Standard paired product R = tau_1 tau_2.
        return self.orthogonal(lit, 4, 2) + self.orthogonal(lit, 1, 4)

    def cnot(self, lit, i, j):
        p, q = unit(2*i), unit(2*j+1)
        r = next(unit(2*k) for k in range(self.s) if k not in (i, j))
        return (self.orthogonal(lit, r, r ^ p) +
                self.orthogonal(lit, r ^ q, r ^ p ^ q))

    def block(self, literals):
        k = len(literals)
        if k == 1:
            return self.literal(literals[0])
        assert 2 <= k <= self.s-1
        chain = []
        for j in range(1, k-1):
            chain += self.cnot(literals[j], j, j+1)
        first = self.cnot(literals[0], 0, 1)
        last = self.cnot(literals[-1], k-1, k)
        update = commutator(last, conjugate(chain, first))
        # The active update sends q_0 to q_0 + q_k.
        q0, qk, pk = 2, unit(2*k+1), unit(2*k)
        s = commutator(update, fixed(q0))
        # Compose S with the inverse of its conjugate, in functional order.
        paired = conjugate(fixed(pk ^ qk), inverse(s)) + s
        return conjugate(self.carry(q0 ^ qk, q0 ^ pk, 1, 2), paired)

    def combine(self, words):
        if len(words) == 1:
            return words[0]
        i = len(words)//2
        left, right = self.combine(words[:i]), self.combine(words[i:])
        # Path of four comparison vectors, adjacent pairings only.
        a, b, c, e = 1, 2, 1 ^ 4, 8
        right = conjugate(self.carry(a, b, c, e), right)
        both = commutator(left, right)
        return conjugate(self.carry(a ^ b ^ c, c, 1, 2), both)

    def small_translation(self, a):
        # Specialize the elementary P_f induction to d=4.
        def select(word, transform):
            return word + conjugate(transform, word)
        offset = 2 if not pair(a, 1) else 0
        word = add_x
        for u in self.axes:
            multiplied = select(select(word, fixed(u)), live)
            word = multiplied if pair(a ^ offset, u) else word + multiplied
        word = select(word, fixed(1))
        return conjugate(tx(offset), word) if offset else word

    def translation(self, a):
        if self.d == 4:
            tr = self.small_translation(a)
        else:
            literals = [(u, pair(u, a)) for u in self.axes]
            width = self.s - 1
            pieces = [self.block(literals[i:i+width])
                      for i in range(0, len(literals), width)]
            r = self.combine(pieces)
            # R(2)=3, hence R(2)+2=1.
            tr = commutator(r, ty(2))
        return tr

    def compile(self, a):
        tr = self.translation(a)
        assert all(op in ('tx','ty','fy','xy','Xy') for op, _ in tr)
        word = commutator(self.shear, tr)
        assert all(0 <= m < 2*self.z for _, m in word)
        count = word.count(live[0])
        assert (self.d-2)//2 <= count <= 8192*(self.d-1)
        return word, tr


def relabel(word, labels):
    table = str.maketrans('xywXYW', labels + labels.upper())
    return [(op.translate(table), mask) for op, mask in word]


class Private(Compiler):
    def shift(self, lit):
        """Add the literal on x times q=2 to w, using only affine gates."""
        u, expected = lit
        word = add_x + fixed(u) + add_x + fixed(u)
        g = []
        if u & self.z:
            g = fixed(2) + fixed(2 ^ self.z)
            u ^= self.z
        if u != 2:
            if pair(u, 2):
                g += fixed(u ^ 2)
            else:
                mid = next(t for t in range(1, self.z) if pair(t,u) and pair(t,2))
                g += fixed(u ^ mid) + fixed(mid ^ 2)
        shifted = conjugate(g, word) + ([] if expected else ty(2))
        return relabel(shifted, 'xwy')

    def orthogonal(self, lit, a, b):
        independent = relabel(super().orthogonal((1,1), a, b), 'wyx')
        return independent + conjugate(self.shift(lit), independent)

    def small_translation(self, a):
        def select(word, transform):
            return word + conjugate(transform, word)
        f = select(select(select(add_x, fixed(1)), live), fixed(2))
        f = relabel(conjugate(fixed(3), f), 'wyx')
        word = ty(1)
        for u in self.axes:
            shift = self.shift((u, pair(u, a)))
            word = commutator(relabel(word, 'xwy'), commutator(shift, f))
        return word

    def private_word(self, a):
        word = commutator(self.shear, self.translation(a))
        assert all(0 <= m < 2*self.z for _, m in word)
        assert all(op in ('Wy','Yw') for op, m in word if op[0].isupper())
        return word


def pack(width, d, f):
    return [sum(1 << k for k in range(width) if (f(k) >> i) & 1)
            for i in range(d)]


def execute(word, x_in, y_in, ones, w_in=None, transcript=False):
    """Packed parallel execution over all rows. No logical macro gates."""
    regs = {'x':x_in.copy(), 'y':y_in.copy()}
    if w_in is not None:
        regs['w'] = w_in.copy()
    if transcript:
        half = ones.bit_length()//2
        low = unit(half) - 1
    d = len(x_in)
    for op, mask in word:
        dst = regs[op[1]]
        kind = op[0]
        if kind in 'ft':
            bit = ones
            if kind == 'f':
                bit = 0
                for i in range(d):
                    if mask >> i & 1:
                        bit ^= dst[i ^ 1]
            for i in range(d):
                if mask >> i & 1:
                    dst[i] ^= bit
        else:
            src = regs[kind.lower()]
            assert dst is not src
            if kind.isupper():
                bit = 0
                for i in range(d):
                    bit ^= dst[i] & src[i ^ 1]
                for i in range(d):
                    dst[i] ^= bit & src[i]
            else:
                for i in range(d):
                    dst[i] ^= src[i]
        if transcript and (kind == 'f' or kind.isupper()):
            assert bit & low == bit >> half
    return tuple(regs.values())


def check(d):
    engine = Compiler(d)
    n, z = 1 << d, engine.z
    # For d=10 the translation segment fixes x and is affine in y.
    # The shear is affine on the full space. Values on y=0 and a basis
    # for every x certify the two segment identities on ALL borrowers.
    full = d <= 8
    borrowers = list(range(n)) if full else [0] + [unit(j) for j in range(d)]
    width = n * len(borrowers)
    ones = (1 << width) - 1
    x = pack(width, d, lambda k: k % n)
    y = pack(width, d, lambda k: borrowers[k//n])
    xx = x.copy()
    xx[-2] ^= y[0]
    assert execute(engine.shear, x, y, ones) == (xx, y)
    cases = list(range(z)) if d == 4 else [0, z-1]
    cases += [a ^ (2*z) for a in cases]
    print(f'd={d}  rows per test={width}  masks={len(cases)}  '
          + ('full words' if full else 'affine segments'))
    for a in cases:
        word, tr = engine.compile(a)
        match = sum((unit(a) | unit(a ^ z)) << (j*n) for j in range(len(borrowers)))
        yy = y.copy()
        yy[0] ^= match
        assert execute(tr, x, y, ones) == (x, yy)
        if full:
            swapped = x.copy()
            swapped[-2] ^= match
            assert execute(word, x, y, ones) == (swapped, y)
        print(f'  a={a:4}  b={a^z:4}  live={word.count(live[0]):5}  gates={len(word):6}')
    # Before the first cross flip, expose both endpoint runs for all borrowers.
    word, _ = engine.compile(cases[-1])
    pre = word[:word.index(live[0])]
    y_all = pack(n, d, lambda k: k)
    columns = []
    for endpoint in (cases[-1], cases[-1] ^ z):
        inp = pack(n, d, lambda k: endpoint)
        u, v = execute(pre, inp, y_all, unit(n)-1)
        read = 0
        for i in range(d):
            read ^= u[i] & v[i ^ 1]
        columns.append(read)
    assert columns[0] ^ columns[1] == y_all[-1]
    print(f'  first cross flip distinguishes exactly {n//2}/{n} borrowers outside U')


def private_check(d):
    """Full d=4. In larger d run each x with a deterministic borrower sample.
    For the compared endpoints, verify EVERY executed comparison on equal
    borrower choices, across a separate batch of initial borrowers.
    """
    eng = Private(d)
    n, z = 1 << d, eng.z
    a = (n-1) ^ z
    word = eng.private_word(a)
    samples = [(r,s) for r in range(n) for s in range(n)] if d == 4 else [
        (0,0), (2,1), (7,n-1), (n-1,0), (0,n-1), (n-1,n-1)]
    width = n*len(samples)
    x = pack(width, d, lambda k:k % n)
    y = pack(width, d, lambda k:samples[k//n][0])
    w = pack(width, d, lambda k:samples[k//n][1])
    want = x.copy()
    want[-2] ^= sum((unit(a)|unit(a ^ z)) << (j*n) for j in range(len(samples)))
    assert execute(word,x,y,unit(width)-1,w) == (want,y,w)
    total = n*n if d <= 6 else n
    x = pack(2*total, d, lambda k:a if k < total else a ^ z)
    y = pack(2*total, d, lambda k:k % n)
    w = pack(2*total, d, lambda k:(k % total)//n if d <= 6 else (37*k + 11) % n)
    want = x.copy()
    want[-2] ^= unit(2*total)-1
    assert execute(word,x,y,unit(2*total)-1,w,True) == (want,y,w)
    tests = sum(op[0] == 'f' or op[0].isupper() for op, _ in word)
    print(f'd={d} a={a} b={a^z} full-word rows={width}, matched borrower '
          f'pairs={total}/{n*n}, equal tests per pair={tests}')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without optimization flags.')
    for dimension in (4, 6, 8, 10):
        check(dimension)
    print('Private words on three registers. Every encountered test is compared.')
    for dimension in (4,6,8,10):
        private_check(dimension)
    print('All primitive gate checks passed.')
