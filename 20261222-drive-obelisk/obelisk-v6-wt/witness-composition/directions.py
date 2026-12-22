"""Binary comparison tables, with profile expressions encoded as masks of names.

analyze() leaves every choice open. exhibit() uses input order for pivots.
All masks denote formal XORs of rows, modulo identical comparisons.
"""
from dataclasses import dataclass
from typing import Tuple, Optional


def bits(x):
    while x:
        t = x & -x
        yield t.bit_length()-1
        x ^= t


def rank(rows):
    basis = {}
    for w in rows:
        while w:
            p = w.bit_length()-1
            if p not in basis:
                basis[p] = w
                break
            w ^= basis[p]
    return len(basis)


def parity(x):
    return bin(x).count("1") & 1


@dataclass(frozen=True)
class Analysis:
    rank: int
    components: Tuple[int, ...]  # Supports of nontrivial connected components.
    directions: int           # Maximum dual data pairs at any active d.
    with_phase: Optional[int]        # None if a quarter-turn cannot exist.


class Otherness:
    def __init__(self, rows):
        self.rows = tuple(rows)
        self.n = len(self.rows)
        if any(not isinstance(x, int) or not 0 <= x < 1 << self.n for x in self.rows):
            raise ValueError("Expected n binary row masks")
        for i, x in enumerate(self.rows):
            if (x >> i) & 1 or any(((self.rows[j] >> i) & 1) == 0 for j in bits(x)):
                raise ValueError("Expected a symmetric zero-diagonal comparison table")

    def profile(self, x):
        if not isinstance(x, int) or not 0 <= x < 1 << self.n:
            raise ValueError("Expression is outside the table")
        y = 0
        for i in bits(x):
            y ^= self.rows[i]
        return y

    def B(self, x, y):
        if not isinstance(y, int) or not 0 <= y < 1 << self.n:
            raise ValueError("Expression is outside the table")
        return parity(self.profile(x) & y)

    def analyze(self):
        r = rank(self.rows)
        remaining = sum(1 << i for i, row in enumerate(self.rows) if row)
        blocks = []
        while remaining:
            seen = 0
            todo = remaining & -remaining
            while todo:
                t = todo & -todo
                seen |= t
                todo = (todo | self.rows[t.bit_length()-1]) & ~seen
            remaining &= ~seen
            blocks.append(seen)
        return Analysis(r,tuple(blocks),max(r-2, 0),r-3 if r >= 4 else None)

    def exhibit(self, d, p=None):
        """Return one witness p and dual pairs. No invariant choice is asserted."""
        row = self.profile(d)
        if not row:
            raise ValueError("d needs a positive comparison")
        p = row & -row if p is None else p
        if not self.B(d,p):
            raise ValueError("p must witness d")
        def project(a,b,x):
            return x ^ (self.B(x,b)*a) ^ (self.B(x,a)*b)
        names = [project(d,p,1<<i) for i in range(self.n)]
        pairs = []
        while True:
            edge = next(((a,b) for i,a in enumerate(names) for b in names[i+1:]
                         if self.B(a,b)), None)
            if edge is None:
                return p, tuple(pairs)
            a,b = edge
            pairs.extend(((a,b),(b,a)))
            names = [project(a,b,x) for x in names if x != a and x != b]

    def anchored(self, left, right):
        """A two-anchor chart when raw d is the sum of the names.
        Arguments are zero-based indices. No assumption of completeness.
        """
        if not (0 <= left < self.n and 0 <= right < self.n
                and (self.rows[left] >> right) & 1):
            raise ValueError("Need two positively comparing anchors")
        d = (1 << self.n)-1
        if self.profile(d) != d:
            raise ValueError("The sum must see every name")
        slots = {i: ((1<<left) ^ (1<<i), (1<<right) ^ (1<<i))
                 for i in range(self.n) if i not in (left,right)}
        if any(self.B(a,b) != (i==j) for i,(a,_) in slots.items()
               for j,(_,b) in slots.items()):
            raise ValueError("The common anchor construction is not dual on this table")
        return d, slots
