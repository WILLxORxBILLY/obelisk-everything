# makes G28.obl : awk -f rest_obl.awk > G28.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function rel(a, b) { return "other(" sum(a) ", " sum(b) ")" }
BEGIN {
  print "# G28. One keeper, three records. j is kept. Three rows of five, a b m c d each, with a number, and j beside the three middles."
  print "# Each record k has its time, \"they agree\": a b c d j. And three ways of space, still open: x = a b, y = b c j, z = b d j."
  print "# 1 to 3: the three times are silent to each other. So each can be a copy of each: time can be copied."
  print "# 4 to 6: cells 1 and 2. The relations x1 x2, y1 y2 and z1 z2 are silent to each other. So two can share all three ways."
  print "# 7, 8: cell 3 then gets nothing. x2 x3 is other to y1 y2, and y2 y3 is other to x1 x2. 9: z1 z3 is other to x1 x2. So space can not be copied."
  print "# 10 to 12: but one way can be shared by all: x1 x2, x2 x3 and x1 x3 are silent to each other. 13: and then y1 is open, other to x1 x2."
  print "# 14, 15: it is not so that x2 x3 is silent to y1 y2, nor that y2 y3 is silent to x1 x2."
  n = 0; for (k = 1; k <= 3; k++) { split("a b m c d", Q, " "); for (i = 1; i <= 5; i++) { P[++n] = Q[i] k; if (i > 1) L[(n - 1) " " n] } } P[++n] = "j"; for (k = 1; k <= 3; k++) L[(5 * k - 2) " " n]
  s = P[1]; for (i = 2; i <= n; i++) s = s ", " P[i]; print "model Three {"; print "  port [" s "]"
  s = ""; for (i = 1; i <= n; i++) { r = ""; for (k = 1; k <= n; k++) r = r (k > 1 ? "," : "") (((i " " k) in L || (k " " i) in L) ? 1 : 0); s = s (i > 1 ? ", " : "") "[" r "]" } print "  compare = [" s "]"; print "}"
  for (i = 1; i <= n; i++) print "case c" P[i] " = [" P[i] "]"; print "read one = [0]"
  for (k = 1; k <= 3; k++) { W[k] = "a" k " b" k " c" k " d" k " j"; x[k] = "a" k " b" k; y[k] = "b" k " c" k " j"; z[k] = "b" k " d" k " j" }
  nil(other(sum(W[1]), W[2])); nil(other(sum(W[2]), W[3])); nil(other(sum(W[1]), W[3]))
  nil(other(rel(x[1], x[2]), y[1] " " y[2])); nil(other(rel(x[1], x[2]), z[1] " " z[2])); nil(other(rel(y[1], y[2]), z[1] " " z[2]))
  one(other(rel(x[2], x[3]), y[1] " " y[2])); one(other(rel(y[2], y[3]), x[1] " " x[2])); one(other(rel(z[1], z[3]), x[1] " " x[2]))
  nil(other(rel(x[1], x[2]), x[2] " " x[3])); nil(other(rel(x[2], x[3]), x[1] " " x[3])); nil(other(rel(x[1], x[2]), x[1] " " x[3])); one(other(rel(x[1], x[2]), y[1]))
  n0++; print "read q" n0 " = " other(rel(x[2], x[3]), y[1] " " y[2]); print "refute force(one, 0, q" n0 ", 0)"; n0++; print "read q" n0 " = " other(rel(y[2], y[3]), x[1] " " x[2]); print "refute force(one, 0, q" n0 ", 0)"
}
