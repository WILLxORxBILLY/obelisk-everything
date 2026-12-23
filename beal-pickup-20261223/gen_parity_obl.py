"""Write B16-parity.obl: lengths 4 and 3 (no common factor, 12 < 2^4), means as the record."""
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr
R = 8
cases = [l for l in cwr(range(R + 1), 4) if len(set(l)) > 1] + list(cwr(range(R + 1), 3))
def code(vals):
    d = {}; return [d.setdefault(v, len(d)) for v in vals]
M = [[Fr(sum(x**j for x in c), len(c)) for c in cases] for j in range(1, 5)]
reads = {"mean%d" % (j + 1): code(M[j]) for j in range(4)}
is4 = [int(len(c) == 4) for c in cases]
def collide(js):
    seen = {}
    for i, c in enumerate(cases):
        k = tuple(M[j][i] for j in js)
        if k in seen and is4[seen[k]] != is4[i]: return cases[seen[k]], c
        seen.setdefault(k, i)
    return None
out = ["# Parity law: lengths 4 and 3 have no common factor and 4*3 < 2^4, so four power means force the length.",
       "# Cases: every nonconstant list of length 4 and every list of length 3 with entries 0..%d." % R,
       "model Lists { case [%s] }" % ", ".join("L%d_%s" % (len(c), "".join(map(str, c))) for c in cases)]
for nm, tab in list(reads.items()) + [("length_is_four", is4)]:
    out.append("read %s = [%s]" % (nm, ",".join(map(str, tab))))
for J in (1, 2, 3, 4):
    names = "[" + ", ".join("mean%d" % j for j in range(1, J + 1)) + "]"
    w = collide(range(J))
    if w:
        out.append("# with %d mean(s): %s and %s share the record" % (J, w[0], w[1]))
        out.append("refute covers(%s, length_is_four)" % names)
    else:
        out.append("prove covers(%s, length_is_four)" % names)
open("B16-parity.obl", "w").write("\n".join(out) + "\n")
print(len(cases), "cases")
