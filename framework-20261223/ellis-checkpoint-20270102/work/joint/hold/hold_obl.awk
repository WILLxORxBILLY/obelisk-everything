# makes G31.obl : awk -f hold_obl.awk > G31.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function rel(a, b) { return "other(" sum(a) ", " sum(b) ")" }
BEGIN {
  print "# G31. What holds: a fact passed on, and a fact not undone. One keeper, three records: three rows of five, a b m c d each, with a number, and j beside the three middles. The ways of cell k: x = a b, y = b c j, z = b d j."
  print "# A fact about x is passed on from cell 1 to cell 2, and from 2 to 3. The ties are x1 x2 and x2 x3."
  print "# 1: these are silent to each other, so both are sure. 2: with x1 x3 they are nothing together. So 1 and 3 agree, though they never met. 3, 4: and this third tie is silent to the two others."
  print "# 5 to 7: a cell holds one fact. x1, y1 and z1 are each two other."
  print "# 8, 9: a new fact in an old cell undoes the old one. y1 is other to x1, and to the tie x1 x2."
  print "# 10 to 12: a new fact in a new cell undoes nothing. y3 is silent to x1, to x2, and to the tie x1 x2."
  print "# 13: and what is passed on in the same way undoes nothing: x3 is silent to the tie x1 x2."
  print "# 14: it is not so that y1 is silent to the tie x1 x2. 15: it is not so that x1 x2 and x2 x3 are nothing together."
  n = 0; for (k = 1; k <= 3; k++) { split("a b m c d", Q, " "); for (i = 1; i <= 5; i++) { P[++n] = Q[i] k; if (i > 1) L[(n - 1) " " n] } } P[++n] = "j"; for (k = 1; k <= 3; k++) L[(5 * k - 2) " " n]
  s = P[1]; for (i = 2; i <= n; i++) s = s ", " P[i]; print "model Three {"; print "  port [" s "]"
  s = ""; z0 = "0"; for (i = 1; i <= n; i++) { r = ""; if (i > 1) z0 = z0 ", 0"; for (k = 1; k <= n; k++) r = r (k > 1 ? "," : "") (((i " " k) in L || (k " " i) in L) ? 1 : 0); s = s (i > 1 ? ", " : "") "[" r "]" } print "  compare = [" s "]"; print "}"
  s = P[1]; for (i = 2; i <= n; i++) s = s ", " P[i]; for (i = 1; i <= n; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [" s "]"; print "read one = [0]"; print "read none = [" z0 "]"
  for (k = 1; k <= 3; k++) { x[k] = "a" k " b" k; y[k] = "b" k " c" k " j"; z[k] = "b" k " d" k " j" }
  nil(other(rel(x[1], x[2]), x[2] " " x[3])); n0++; print "read q" n0 " = compare(other(" rel(x[1], x[2]) ", other(" rel(x[2], x[3]) ", " rel(x[1], x[3]) ")), all)"; print "prove force(none, 0, q" n0 ", 0)"
  nil(other(rel(x[1], x[3]), x[1] " " x[2])); nil(other(rel(x[1], x[3]), x[2] " " x[3]))
  one(other(sum(x[1]), y[1])); one(other(sum(x[1]), z[1])); one(other(sum(y[1]), z[1])); one(other(sum(y[1]), x[1])); one(other(rel(x[1], x[2]), y[1]))
  nil(other(sum(y[3]), x[1])); nil(other(sum(y[3]), x[2])); nil(other(rel(x[1], x[2]), y[3])); nil(other(rel(x[1], x[2]), x[3]))
  n0++; print "read q" n0 " = " other(rel(x[1], x[2]), y[1]); print "refute force(one, 0, q" n0 ", 0)"; n0++; print "read q" n0 " = compare(other(" rel(x[1], x[2]) ", " rel(x[2], x[3]) "), all)"; print "refute force(none, 0, q" n0 ", 0)"
}
