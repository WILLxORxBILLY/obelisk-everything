# makes G34.obl : awk -f once_obl.awk > G34.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function same(u, v) { n0++; print "read q" n0 " = compare(other(" u ", " v "), all)"; print "prove force(none, 0, q" n0 ", 0)" }
BEGIN {
  print "# G34. A step is one act. A place of two cells: a with b, and c with d."
  print "# 1 to 3: an act of b takes a to a b, which is still other to b. So a second act of b gives back a. Two acts are none."
  print "# 4 to 6: x = a, y = b, z = a b c: each two other. They do not close: x y is not z."
  print "# 7 to 9: but what they are together, c, is silent to all three. 10 to 12: so no step can tell x y from z."
  print "# 13, 14: only d can, which is no step: d is other to z and silent to x y."
  print "# 15 to 17: a fourth, v = a b d, is other to x, y and z. 18: and it tells x y from z: it is silent to x y. So with four, x y is no step, as far as steps can tell."
  print "# 19: a way of the place, d, acts on z and makes it a b c d. 20 to 22: that is other to x, to y and to z, so it is none of the old three. So with two cells an act of the place changes the set. Somebody has picked it."
  print "# 23: it is not so that two acts of b leave a b. 24: it is not so that a step tells x y from z."
  split("a b c d", P, " "); print "model Two {"; print "  port [a, b, c, d]"; print "  compare = [[0,1,0,0], [1,0,0,0], [0,0,0,1], [0,0,1,0]]"; print "}"
  for (i = 1; i <= 4; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, c, d]"; print "read one = [0]"; print "read none = [0, 0, 0, 0]"
  x = "a"; y = "b"; z = "a b c"; xy = "a b"; s = "c"; v = "a b d"; w = "a b c d"
  one(other(x, y)); one(other(sum(xy), y)); same("other(" sum(xy) ", b)", "a")
  one(other(x, z)); one(other(y, z)); n0++; print "read q" n0 " = other(" other("d", "a b c") ", other(" other("d", xy) ", [1]))"; print "prove force(one, 0, q" n0 ", 0)"
  nil(other(x, s)); nil(other(y, s)); nil(other(sum(z), s))
  nil("other(" other(x, xy) ", " other(x, z) ")"); nil("other(" other(y, xy) ", " other(y, z) ")"); nil("other(" other(sum(z), xy) ", " other(sum(z), z) ")")
  one(other("d", z)); nil(other("d", xy))
  one(other(x, v)); one(other(y, v)); one(other(sum(z), v)); nil(other(sum(v), xy))
  one(other("d", z)); one(other(x, w)); one(other(y, w)); one(other(sum(z), w))
  n0++; print "read q" n0 " = compare(other(other(" sum(xy) ", b), " sum(xy) "), all)"; print "refute force(none, 0, q" n0 ", 0)"
  n0++; print "read q" n0 " = other(other(" other(x, xy) ", " other(x, z) "), [1])"; print "refute force(one, 0, q" n0 ", 0)"
}
