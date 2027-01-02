exec(open('fusion3_part.py').read().split("share = ")[0])
share = sum(1 for f in range(256) for g in range(256) if ess(f) & ess(g))
print("share", share)
# variants of "productive"
def productive_info(f, g, n=3):
    # decoder must be nonconstant on the attained pairs and independent of the shared coordinates
    S = ess(f, n) & ess(g, n)
    for k in range(16):
        val = lambda x: (k >> ((f >> x & 1) * 2 + (g >> x & 1))) & 1
        vals = {val(x) for x in range(1 << n)}
        if len(vals) < 2: continue
        if all(val(x) == val(x ^ y) for x in range(1 << n) for y in range(1 << n) if all(not (y >> i & 1) or i in S for i in range(n))):
            return True
    return False
p1 = sum(1 for f in range(256) for g in range(256) if ess(f) & ess(g) and productive_info(f, g))
# variant: f and g on disjoint private coordinates plus shared ones: model f(a,h), g(b,h) with independent variation
print("productive (informative on attained values):", p1)
