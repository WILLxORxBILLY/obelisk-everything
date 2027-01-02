# Fork midnight report, binary fusion (09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, lines 245 to 360)
def ess(f, n=3): return {i for i in range(n) if any((f >> x & 1) != (f >> (x ^ (1 << i)) & 1) for x in range(1 << n))}
def productive(f, g, n=3):
    S = ess(f, n) & ess(g, n)
    for k in range(1, 15):                      # the 14 nonconstant decoders of two bits
        val = lambda x: (k >> ((f >> x & 1) * 2 + (g >> x & 1))) & 1
        if all(val(x) == val(x ^ y) for x in range(1 << n) for y in range(1 << n) if all(not (y >> i & 1) or i in S for i in range(n))):
            return True
    return False
share = sum(1 for f in range(256) for g in range(256) if ess(f) & ess(g))
prod = sum(1 for f in range(256) for g in range(256) if ess(f) & ess(g) and productive(f, g))
report("Fork midnight G01183: of 65,536 ordered pairs of 3-input Boolean functions, 64,372 share an essential coordinate and 312 = 3(64) + 3(5)(8) fuse productively (a nonconstant decoder unchanged when the shared coordinates vary; my reading), and 65,536 x 256 = 16,777,216 pair-and-target tests",
       share == 64372 and prod == 312 == 3 * 64 + 3 * 5 * 8 and 65536 * 256 == 16777216)
# the nonlinear example: f = 1 + a + bc, g = bc + d share (b, c); with OR in g only constant decoders survive
def survivors(fx, gx):
    out = []
    for k in range(16):
        ok = all(((k >> (fx(a, b, c) * 2 + gx(b, c, d))) & 1) == ((k >> (fx(a, b2, c2) * 2 + gx(b2, c2, d))) & 1)
                 for a in (0, 1) for d in (0, 1) for b in (0, 1) for c in (0, 1) for b2 in (0, 1) for c2 in (0, 1))
        if ok: out.append(k)
    return out
fA = lambda a, b, c: 1 ^ a ^ (b & c)
gAND = lambda b, c, d: (b & c) ^ d
gOR = lambda b, c, d: (b | c) ^ d
s1 = survivors(fA, gAND); s2 = survivors(fA, gOR)
xor_k = sum(((x >> 1) ^ (x & 1)) << x for x in range(4)); xnor_k = 15 ^ xor_k
report("Fork midnight G01183: for f = 1 + a + bc and g = bc + d exactly XOR and XNOR survive besides constants (the exterior a + d), and with g = (b or c) + d only the constant decoders survive",
       sorted(s1) == sorted([0, 15, xor_k, xnor_k]) and sorted(s2) == [0, 15])
