# makes G33.obl : awk -f three_obl.awk > G33.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
BEGIN {
  print "# G33. Just three. The least world with records: a row a, b, m, c, d, and j beside the middle. j is kept. The five beside j are a, b, u = a b c j, v = a b d j, and w = a b c d j, which is sure (run 98)."
  print "# The three ways of the open cell: x = a b, y = b c j, z = b d j."
  print "# 1 to 3: each two of them are other. So they can be steps in different directions."
  print "# 4: x, y, z, w and j together are nothing. So a step along y turns x into x y, and beside w and j that is z: a step again. The three close, up to what is kept."
  print "# 5 to 7: a fourth has no place. a is other to x and to y, and to z too. But then it is other to w, which is kept."
  print "# 8 to 12: what leaves w and j alone is other to none of the three or to two: b with a (that is x) is silent to w; m is other to x and y, and silent to z."
  print "# 13 to 18: four of the five, a, b, u, v, are each two other. 19: but a turned by b is a b, and that is silent to u. So it is no step beside them. Four do not stay the same after a step."
  print "# 20: it is not so that m is other to z. 21: it is not so that a b is other to u."
  split("a b m c d j", P, " "); print "model Six {"; print "  port [a, b, m, c, d, j]"; print "  compare = [[0,1,0,0,0,0], [1,0,1,0,0,0], [0,1,0,1,0,1], [0,0,1,0,1,0], [0,0,0,1,0,0], [0,0,1,0,0,0]]"; print "}"
  for (i = 1; i <= 6; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, m, c, d, j]"; print "read one = [0]"; print "read none = [0, 0, 0, 0, 0, 0]"
  x = "a b"; y = "b c j"; z = "b d j"; w = "a b c d j"; u = "a b c j"; v = "a b d j"
  one(other(sum(x), y)); one(other(sum(x), z)); one(other(sum(y), z))
  n0++; print "read q" n0 " = compare(other(other(" sum(x) ", " sum(y) "), other(" sum(z) ", other(" sum(w) ", j))), all)"; print "prove force(none, 0, q" n0 ", 0)"
  one(other("a", x)); one("other(" other("a", y) ", other(" other("a", z) ", [1]))"); one(other("a", w))
  nil(other(sum(x), w)); nil(other(sum(x), "j")); one(other("m", x)); one(other("m", y)); nil(other("m", z))
  one(other("a", "b")); one(other("a", u)); one(other("a", v)); one(other("b", u)); one(other("b", v)); one(other(sum(u), v)); nil(other(sum("a b"), u))
  n0++; print "read q" n0 " = other(" other("m", z) ", [1])"; print "refute force(one, 0, q" n0 ", 0)"; n0++; print "read q" n0 " = other(" other(sum("a b"), u) ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
}
