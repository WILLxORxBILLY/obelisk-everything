"""Exact compression of ordered words under a transitive menu of local maps.

A local map is a sequence with image g[i] for each i in range(q). The
compiler enumerates all minimum-size coherent codes, including ties, using
only the local maps. No product state space or permutation group is built.
Use one compiled code for both operands and retain the widths.
"""
from dataclasses import dataclass


def _map(g, q):
    g = tuple(g)
    if len(g) != q or any(type(x) is not int or not 0 <= x < q for x in g):
        raise ValueError("Expected one valid image per local state")
    return g


def mul(f, g):
    return tuple(f[x] for x in g)


def centralizer(gates):
    """Propagate each candidate image of 0 along generator edges."""
    gates = tuple(tuple(g) for g in gates)
    if not gates or not gates[0]:
        raise ValueError("Supply maps on a nonempty alphabet")
    q = len(gates[0])
    gates = tuple(_map(g,q) for g in gates)
    back = [[] for _ in range(q)]
    for g in gates:
        for i, y in enumerate(g):
            back[y].append(i)
    seen, queue = {0}, [0]
    for x in queue:
        for z in back[x]:
            if z not in seen:
                seen.add(z)
                queue.append(z)
    if len(seen) != q:
        raise ValueError("The gates do not act transitively")
    result = []
    for y in range(q):
        f = [-1] * q
        f[0] = y
        queue = [0]
        ok = True
        for i in queue:
            for g in gates:
                j, image = g[i], g[f[i]]
                if f[j] == -1:
                    f[j] = image
                    queue.append(j)
                elif f[j] != image:
                    ok = False
                    break
            if not ok:
                break
        if not ok:
            continue
        if -1 in f:
            raise ValueError("The gates do not act transitively")
        if len(set(f)) != q:
            raise ArithmeticError("A commuting self-map must be invertible")
        result.append(tuple(f))
    return tuple(result)


def _maximal_sets(group):
    """Maximal cliques of commuting elements are already closed subgroups."""
    adj = {x:{y for y in group if y != x and mul(x,y) == mul(y,x)} for x in group}
    def visit(chosen, candidates, seen):
        if not candidates and not seen:
            yield tuple(sorted(chosen))
            return
        pivot = max(candidates | seen, key=lambda x:len(candidates & adj[x]))
        for x in sorted(candidates - adj[pivot]):
            yield from visit(chosen+[x], candidates & adj[x], seen & adj[x])
            candidates.remove(x)
            seen.add(x)
    if all(len(s) == len(group)-1 for s in adj.values()):
        yield tuple(sorted(group))
    else:
        yield from visit([],set(group),set())


@dataclass(frozen=True)
class Word:
    width: int
    value: int


class Code:
    """Address digits in base q/|A| and a single shared group index."""
    def __init__(self, transfers):
        self.A = tuple(sorted(set(tuple(f) for f in transfers)))
        if not self.A or not self.A[0]:
            raise ValueError("Empty transfer group or alphabet")
        self.q = len(self.A[0])
        self.size = len(self.A)
        ident = tuple(range(self.q))
        for f in self.A:
            if sorted(_map(f,self.q)) != list(ident):
                raise ValueError("Transfer is not a permutation")
        idx = {f:i for i,f in enumerate(self.A)}
        if self.A[0] != ident or any(mul(f,g) != mul(g,f) or mul(f,g) not in idx
                                     for f in self.A for g in self.A):
            raise ValueError("Expected an abelian group")
        self.table = tuple(tuple(idx[mul(f,g)] for g in self.A) for f in self.A)
        self.reps, self.split = [], {}
        for t in ident:
            if t not in self.split:
                for k, f in enumerate(self.A):
                    if f[t] in self.split:
                        raise ValueError("Transfer group does not act freely")
                    self.split[f[t]] = (len(self.reps),k)
                self.reps.append(t)
        self.base = len(self.reps)

    def count(self, width):
        if type(width) is not int or width < 1:
            raise ValueError("Expected positive word length")
        return self.size * self.base ** width

    def _read(self, word):
        if type(word.value) is not int or not 0 <= word.value < self.count(word.width):
            raise ValueError("Invalid codeword")
        return divmod(word.value,self.size)

    def encode(self, letters):
        value = phase = width = 0
        for t in letters:
            if type(t) is not int or t not in self.split:
                raise ValueError("Invalid letter")
            digit,k = self.split[t]
            value = value*self.base + digit
            phase = self.table[phase][k]
            width += 1
        if not width:
            raise ValueError("Empty input")
        return Word(width,value*self.size+phase)

    def compose(self, left, right):
        a,i = self._read(left)
        b,j = self._read(right)
        return Word(left.width+right.width,
                    (a*self.base**right.width+b)*self.size+self.table[i][j])

    def representative(self, word):
        """Return one member of the class. The original need not be unique."""
        val,k = self._read(word)
        out = []
        for _ in range(word.width):
            val,i = divmod(val,self.base)
            out.append(self.reps[i])
        out[0] = self.A[k][out[0]]
        return tuple(reversed(out))

    def conflict(self, gate):
        """Return a concrete pair of inputs separated by a proposed update."""
        gate = _map(gate,self.q)
        for f in self.A:
            for x in range(self.q):
                if gate[f[x]] != f[gate[x]]:
                    return (f[x],x), (x,f[x])
        return None

    def update(self, word, position, gate):
        val,k = self._read(word)
        gate = _map(gate,self.q)
        if type(position) is not int or not 0 <= position < word.width:
            raise ValueError("Invalid position")
        bad = self.conflict(gate)
        if bad:
            raise ValueError(f"Updating the second slot separates {bad}")
        place = self.base ** (word.width-1-position)
        old = (val//place) % self.base
        new,h = self.split[gate[self.reps[old]]]
        return Word(word.width,(val+(new-old)*place)*self.size+self.table[k][h])


def compile_codes(gates, required=()):
    """All tied optimum codes. Optional transfers must appear in the group."""
    group = centralizer(gates)
    required = set(tuple(f) for f in required)
    if not required <= set(group):
        raise ValueError("A required transfer does not commute with every gate")
    best, keep = 0, []
    for A in _maximal_sets(group):
        if required <= set(A):
            if len(A) > best:
                best,keep = len(A),[]
            if len(A) == best:
                keep.append(A)
    if not keep:
        raise ValueError("Required transfers are incompatible")
    return [Code(A) for A in sorted(keep)]
