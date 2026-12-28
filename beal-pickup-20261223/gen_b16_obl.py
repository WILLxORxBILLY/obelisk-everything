"""Write B16-decoder.obl: the length query against the moment record, on every list in a box."""
from itertools import combinations_with_replacement as cwr
from b16_decoder import record, decode
p, R = 5, 4
cases = []
for lst in cwr(range(R + 1), p):
    if len(set(lst)) > 1: cases.append(lst)
for m in (2, 3, 4, 6):
    for lst in cwr(range(R + 1), m): cases.append(lst)
def code(vals):
    d = {}; return [d.setdefault(v, len(d)) for v in vals]
recs = [record(c, p) for c in cases]
means3 = code([tuple(r[:3]) for r in recs]); mean4 = code([r[3] for r in recs])
is_p = [int(len(c) == p) for c in cases]
dec = [int(decode(r, p) == 'p') for r in recs]
names = ["L%d_%s" % (len(c), "".join(map(str, c))) for c in cases]
# least collision under three means (F15: the least pair of the difference set)
first = None
for i in range(len(cases)):
    for j in range(i):
        if means3[i] == means3[j] and is_p[i] != is_p[j]: first = (j, i); break
    if first: break
out = []
out.append("# B16 of the Beal record, finished here: the moment record forces the length.")
out.append("# Cases: every nonconstant list of length 5 and every list of length 2, 3, 4, 6 with entries 0..%d." % R)
out.append("# means3 = code of the power means 1..3; mean4 = code of the fourth power mean.")
out.append("# decoder = output of the algorithm that reads the four means only (b16_decoder.py).")
out.append("model Lists { case [%s] }" % ", ".join(names))
for nm, tab in (("means3", means3), ("mean4", mean4), ("length_is_five", is_p), ("decoder", dec)):
    out.append("read %s = [%s]" % (nm, ",".join(map(str, tab))))
out.append("refute covers(means3, length_is_five)")
out.append("prove covers([means3, mean4], length_is_five)")
out.append("prove derive([means3, mean4], length_is_five)")
out.append("prove covers([means3, mean4], decoder)")
out.append("prove covers(decoder, length_is_five)")
out.append("prove force(decoder, 1, length_is_five, 1)")
out.append("prove force(decoder, 0, length_is_five, 0)")
if first:
    r = means3[first[0]]
    out.append("# least colliding pair under three means: %s and %s" % (cases[first[0]], cases[first[1]]))
    out.append('prove force(means3, %d, length_is_five, "free")' % r)
    out.append("refute force(means3, %d, length_is_five)" % r)
open("B16-decoder.obl", "w").write("\n".join(out) + "\n")
print(len(cases), "cases; least pair that three means cannot tell apart:", cases[first[0]] if first else None, cases[first[1]] if first else None)
