# a register circuit builder with verification: every product's operands must lie in the span of the wires so far
import random
class Reg:
    def __init__(self, npts, inputs):
        self.N = npts; self.full = (1 << npts) - 1; self.piv = {}; self.ands = 0
        for f in [self.full] + inputs: self._add(f)
    def _reduce(self, f):
        while f:
            h = f.bit_length() - 1
            if h in self.piv: f ^= self.piv[h]
            else: return f
        return 0
    def _add(self, f):
        r = self._reduce(f)
        if r: self.piv[r.bit_length() - 1] = r
    def inspan(self, f): return self._reduce(f) == 0
    def AND(self, f, g):
        assert self.inspan(f) and self.inspan(g), "operand not available"
        h = f & g; self.ands += 1; self._add(h); return h
def world(m):
    D = 2 * m; N = 1 << D
    def B(u, v): return bin((u & 0x5555555) & ((v >> 1) & 0x5555555)).count("1") + bin(((u >> 1) & 0x5555555) & (v & 0x5555555)).count("1") & 1
    def Bp(u, v): return (bin(u & (((v & 0x5555555) << 1) | ((v >> 1) & 0x5555555))).count("1")) & 1
    def turn(s, t): return t ^ s if Bp(s, t) else t
    def tt(fn): return sum(1 << x for x in range(N) if fn(x))
    inputs = [tt(lambda x, i=i: x >> i & 1) for i in range(D)]
    return D, N, Bp, turn, tt, inputs
