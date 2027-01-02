# makes G36.obl : awk -f far_obl.awk > G36.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function same(u, v) { n0++; print "read q" n0 " = compare(other(" u ", " v "), all)"; print "prove force(none, 0, q" n0 ", 0)" }
function bit(i, p,   k) { for (k = 1; k < i; k++) p = int(p / 2); return p % 2 }
BEGIN {
  print "# G36. The least world in which facts tell all places apart: a cube. Three cells: a with b, c with d, e with f."
  print "# Seven places as things, seen from the eighth: 1 = a, 2 = b, 3 = a b c, 4 = a b d, 5 = a b c d e, 6 = a b c d f, 7 = a b c d e f."
  print "# Three facts: x = b c f, y = a c e, z = c. 1 to 3: they are silent to each other, so all three can be sure at once."
  print "# 4 to 24: what the facts say of the places 1 to 7. Each place has its own answer, its number in twos. Nothing is said of the eighth."
  print "# 25 to 27: the link of 1 and 3 crosses y and no other. 28 to 30: the link of 5 and 7 crosses y as well, and no other."
  print "# 31: and the two links together are the fact x. So they are one direction at two places, up to what is sure."
  print "# 32 to 34: the link of 1 and 6 crosses all three."
  print "# 35: it is not so that the link of 1 and 3 crosses x. 36: it is not so that x and y are other."
  split("a b c d e f", P, " "); print "model Three {"; print "  port [a, b, c, d, e, f]"; print "  compare = [[0,1,0,0,0,0], [1,0,0,0,0,0], [0,0,0,1,0,0], [0,0,1,0,0,0], [0,0,0,0,0,1], [0,0,0,0,1,0]]"; print "}"
  for (i = 1; i <= 6; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, c, d, e, f]"; print "read one = [0]"; print "read none = [0, 0, 0, 0, 0, 0]"
  split("a|b|a b c|a b d|a b c d e|a b c d f|a b c d e f", Q, "|"); split("b c f|a c e|c", F, "|")
  nil(other(sum(F[1]), F[2])); nil(other(sum(F[1]), F[3])); nil(other(sum(F[2]), F[3]))
  for (p = 1; p <= 7; p++) for (i = 1; i <= 3; i++) if (bit(i, p)) one(other(sum(F[i]), Q[p])); else nil(other(sum(F[i]), Q[p]))
  l13 = "other(" sum(Q[1]) ", " sum(Q[3]) ")"; l57 = "other(" sum(Q[5]) ", " sum(Q[7]) ")"; l16 = "other(" sum(Q[1]) ", " sum(Q[6]) ")"
  nil(other(l13, F[1])); one(other(l13, F[2])); nil(other(l13, F[3])); nil(other(l57, F[1])); one(other(l57, F[2])); nil(other(l57, F[3]))
  same("other(" l13 ", " l57 ")", sum(F[1]))
  for (i = 1; i <= 3; i++) one(other(l16, F[i]))
  n0++; print "read q" n0 " = other(" other(l13, F[1]) ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
  n0++; print "read q" n0 " = other(" other(sum(F[1]), F[2]) ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
}
