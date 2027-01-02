# makes G25.obl : awk -f keep_obl.awk > G25.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read d" n0 " = other(" q ", [1])"; print "prove force(one, 0, d" n0 ", 0)" }
function nil(q) { n0++; print "read d" n0 " = " q; print "prove force(one, 0, d" n0 ", 0)" }
BEGIN {
  print "# G25. The least world with records: a row a, b, m, c, d, and j beside the middle m. Three pairs: a b, the cell of the thing. c d, the cell of its record. m j, the cell of the judge. The judge keeps j."
  print "# 1 to 3: in each pair the two are other. 4, 5: the first two pairs are silent to each other. 6: j is silent to both of them."
  print "# 7, 8: m is other to the thing, [a, b], and to its record, [c, d]. With 3 that makes three sides: thing, record, and what the judge keeps share one open answer. 9: thing and record are silent to each other."
  print "# 10 to 19: beside j there are five things, each two other: a, b, u = a b c j, v = a b d j, w = a b c d j."
  print "# 20 to 22: u, v and w are silent to j, as a and b are (6). 23: the five and j together are nothing. So for this place j is the i."
  print "# 24: it is not so that j is silent to m. So for the whole world j is no i."
  print "model Six {"; print "  port [a, b, m, c, d, j]"; print "  compare = [[0,1,0,0,0,0], [1,0,1,0,0,0], [0,1,0,1,0,1], [0,0,1,0,1,0], [0,0,0,1,0,0], [0,0,1,0,0,0]]"; print "}"
  split("a b m c d j", P, " "); for (i = 1; i <= 6; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, m, c, d, j]"; print "case right = [c, d]"; print "case both = [a, b, c, d]"
  print "read one = [0]"; print "read two = [0, 0]"; print "read four = [0, 0, 0, 0]"; print "read six = [0, 0, 0, 0, 0, 0]"
  one("compare(a, cb)"); one("compare(c, cd)"); one("compare(m, cj)")
  n0++; print "read d" n0 " = compare(a, right)"; print "prove force(two, 0, d" n0 ", 0)"; n0++; print "read d" n0 " = compare(b, right)"; print "prove force(two, 0, d" n0 ", 0)"; n0++; print "read d" n0 " = compare(j, both)"; print "prove force(four, 0, d" n0 ", 0)"
  one(other("m", "a b")); one(other("m", "c d")); nil(other(sum("a b"), "c d"))
  F[1] = "a"; F[2] = "b"; F[3] = "a b c j"; F[4] = "a b d j"; F[5] = "a b c d j"; for (i = 1; i <= 5; i++) for (k = i + 1; k <= 5; k++) one(other(sum(F[i]), F[k]))
  for (i = 3; i <= 5; i++) nil("compare(" sum(F[i]) ", cj)")
  s = "j"; for (i = 1; i <= 5; i++) s = "other(" s ", " sum(F[i]) ")"; n0++; print "read d" n0 " = compare(" s ", all)"; print "prove force(six, 0, d" n0 ", 0)"
  n0++; print "read d" n0 " = compare(j, cm)"; print "refute force(one, 0, d" n0 ", 0)"
}
