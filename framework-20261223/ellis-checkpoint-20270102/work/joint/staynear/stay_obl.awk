# makes G30.obl : awk -f stay_obl.awk > G30.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function rel(a, b) { return "other(" sum(a) ", " sum(b) ")" }
BEGIN {
  print "# G30. A reading leaves one tie. One keeper, three records: three rows of five, a b m c d each, with a number, and j beside the three middles. The ways of cell k: x = a b, y = b c j, z = b d j."
  print "# Cells 1 and 2 share all three ways: the ties x1 x2, y1 y2 and z1 z2."
  print "# 1, 2: x1 and x2 are silent to the tie x1 x2. So if x is read, in cell 1 or in cell 2, this tie stays. It says: they agree."
  print "# 3 to 6: x1 and x2 are other to y1 y2 and to z1 z2. So these two ties are cut."
  print "# 7, 8: the tie that stays is other to y1, and to y2. So it has a part in both cells, and can act on both."
  print "# 9 to 11: an act that takes both cells alike, with y1 y2, is silent to all three ties. So it parts nothing."
  print "# 12: an act that takes them differently, with y1 alone, is other to the tie x1 x2."
  print "# 13 to 17: no neighbour from nowhere: a1, b1, m1, c1 and d1 are each silent to all five of row 2."
  print "# 18: it is not so that x1 is silent to y1 y2. 19: it is not so that y1 alone is silent to the tie x1 x2."
  n = 0; for (k = 1; k <= 3; k++) { split("a b m c d", Q, " "); for (i = 1; i <= 5; i++) { P[++n] = Q[i] k; if (i > 1) L[(n - 1) " " n] } } P[++n] = "j"; for (k = 1; k <= 3; k++) L[(5 * k - 2) " " n]
  s = P[1]; for (i = 2; i <= n; i++) s = s ", " P[i]; print "model Three {"; print "  port [" s "]"
  s = ""; for (i = 1; i <= n; i++) { r = ""; for (k = 1; k <= n; k++) r = r (k > 1 ? "," : "") (((i " " k) in L || (k " " i) in L) ? 1 : 0); s = s (i > 1 ? ", " : "") "[" r "]" } print "  compare = [" s "]"; print "}"
  for (i = 1; i <= n; i++) print "case c" P[i] " = [" P[i] "]"; print "case row2 = [a2, b2, m2, c2, d2]"; print "read one = [0]"; print "read five = [0, 0, 0, 0, 0]"
  for (k = 1; k <= 3; k++) { x[k] = "a" k " b" k; y[k] = "b" k " c" k " j"; z[k] = "b" k " d" k " j" }
  nil(other(rel(x[1], x[2]), x[1])); nil(other(rel(x[1], x[2]), x[2])); for (k = 1; k <= 2; k++) { one(other(rel(y[1], y[2]), x[k])); one(other(rel(z[1], z[2]), x[k])) }
  one(other(rel(x[1], x[2]), y[1])); one(other(rel(x[1], x[2]), y[2]))
  nil(other(rel(y[1], y[2]), x[1] " " x[2])); nil(other(rel(y[1], y[2]), y[1] " " y[2])); nil(other(rel(y[1], y[2]), z[1] " " z[2])); one(other(sum(y[1]), x[1] " " x[2]))
  for (i = 1; i <= 5; i++) { n0++; print "read q" n0 " = compare(" P[i] ", row2)"; print "prove force(five, 0, q" n0 ", 0)" }
  n0++; print "read q" n0 " = " other(rel(y[1], y[2]), x[1]); print "refute force(one, 0, q" n0 ", 0)"; n0++; print "read q" n0 " = " other(sum(y[1]), x[1] " " x[2]); print "refute force(one, 0, q" n0 ", 0)"
}
