# makes G29.obl : awk -f near_obl.awk > G29.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function rel(a, b) { return "other(" sum(a) ", " sum(b) ")" }
BEGIN {
  print "# G29. Reading cuts. One keeper, three records: three rows of five, a b m c d each, with a number, and j beside the three middles. The ways of cell k: x = a b, y = b c j, z = b d j."
  print "# Before: cells 1 and 2 share all three ways. 1: x1 x2 and y1 y2 are silent to each other, so both are sure."
  print "# Now x2 is read. 2: x2 is silent to x1 x2, so that stays sure, and x1 is sure with it. 3: x2 is other to y1 y2, so that is lost."
  print "# 4 to 7: now y1 agrees with nothing: y1 with y2, with y3, with x3 and with z3 is each time other to x1, which is sure."
  print "# 8, 9: cell 3 is not touched by this. x3 and y3 are silent to x1 and to x2, taken together."
  print "# 10, 11: then cells 2 and 3 meet and share, x2 x3 and y2 y3. 10: these are silent to each other. 11: and they are silent to x1. So cell 1 stands alone, and a new near begins for 2 and 3."
  print "# 12: y1 y2 is other to x2 x3. So what 1 and 2 had can not be there together with it."
  print "# 13: it is not so that y1 y2 is silent to x2. 14: it is not so that y1 y3 is silent to x1."
  n = 0; for (k = 1; k <= 3; k++) { split("a b m c d", Q, " "); for (i = 1; i <= 5; i++) { P[++n] = Q[i] k; if (i > 1) L[(n - 1) " " n] } } P[++n] = "j"; for (k = 1; k <= 3; k++) L[(5 * k - 2) " " n]
  s = P[1]; for (i = 2; i <= n; i++) s = s ", " P[i]; print "model Three {"; print "  port [" s "]"
  s = ""; for (i = 1; i <= n; i++) { r = ""; for (k = 1; k <= n; k++) r = r (k > 1 ? "," : "") (((i " " k) in L || (k " " i) in L) ? 1 : 0); s = s (i > 1 ? ", " : "") "[" r "]" } print "  compare = [" s "]"; print "}"
  for (i = 1; i <= n; i++) print "case c" P[i] " = [" P[i] "]"; print "read one = [0]"
  for (k = 1; k <= 3; k++) { x[k] = "a" k " b" k; y[k] = "b" k " c" k " j"; z[k] = "b" k " d" k " j" }
  nil(other(rel(x[1], x[2]), y[1] " " y[2])); nil(other(rel(x[1], x[2]), x[2])); one(other(rel(y[1], y[2]), x[2]))
  one(other(rel(y[1], y[2]), x[1])); one(other(rel(y[1], y[3]), x[1])); one(other(rel(y[1], x[3]), x[1])); one(other(rel(y[1], z[3]), x[1]))
  nil(other(rel(x[1], x[2]), x[3])); nil(other(rel(x[1], x[2]), y[3]))
  nil(other(rel(x[2], x[3]), y[2] " " y[3])); nil("other(" other(rel(x[2], x[3]), x[1]) ", " other(rel(y[2], y[3]), x[1]) ")"); one(other(rel(y[1], y[2]), x[2] " " x[3]))
  n0++; print "read q" n0 " = " other(rel(y[1], y[2]), x[2]); print "refute force(one, 0, q" n0 ", 0)"; n0++; print "read q" n0 " = " other(rel(y[1], y[3]), x[1]); print "refute force(one, 0, q" n0 ", 0)"
}
