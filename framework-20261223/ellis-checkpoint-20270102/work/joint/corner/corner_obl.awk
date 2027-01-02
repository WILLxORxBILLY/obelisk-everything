# makes G26.obl : awk -f corner_obl.awk > G26.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read d" n0 " = other(" q ", [1])"; print "prove force(one, 0, d" n0 ", 0)" }
function nil(q) { n0++; print "read d" n0 " = " q; print "prove force(one, 0, d" n0 ", 0)" }
function none(q) { n0++; print "read d" n0 " = compare(" q ", all)"; print "prove force(six, 0, d" n0 ", 0)" }
BEGIN {
  print "# G26. A record marks one of the five. The least world with records: a row a, b, m, c, d, and j beside the middle. j is kept. The thing is h = [a, b], its record r = [c, d]."
  print "# The five beside j, each two other (G25): a, b, u = a b c j, v = a b d j, w = a b c d j."
  print "# 1: h and r are silent to each other. 2, 3: w is silent to both, so it is sure with them. 4 to 7: a and b are other to h, u and v are other to r. These four are open."
  print "# 8 to 11: w is other to each of the four. 12: u and v together are r, as a and b together are h. So the thing and its record are two links that do not touch. 13: w, h, r and j together are nothing. So w says: they agree."
  print "# 14 to 19: the three ways to pair the four open ones, a with b, a with u, a with v: each is silent to w, and each two of them are other. They are the three words of one cell."
  print "# 20, 21: it is not so that the thing alone settles w: u is silent to h, and v too. So without the record nothing tells w from u and v."
  print "model Six {"; print "  port [a, b, m, c, d, j]"; print "  compare = [[0,1,0,0,0,0], [1,0,1,0,0,0], [0,1,0,1,0,1], [0,0,1,0,1,0], [0,0,0,1,0,0], [0,0,1,0,0,0]]"; print "}"
  split("a b m c d j", P, " "); for (i = 1; i <= 6; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, m, c, d, j]"
  print "read one = [0]"; print "read six = [0, 0, 0, 0, 0, 0]"
  h = "a b"; r = "c d"; a = "a"; b = "b"; u = "a b c j"; v = "a b d j"; w = "a b c d j"
  nil(other(sum(h), r)); nil(other(sum(w), h)); nil(other(sum(w), r)); one(other(a, h)); one(other(b, h)); one(other(sum(u), r)); one(other(sum(v), r))
  one(other(sum(w), a)); one(other(sum(w), b)); one(other(sum(w), u)); one(other(sum(w), v))
  none("other(other(" sum(u) ", " sum(v) "), " sum(r) ")"); none("other(other(other(" sum(w) ", " sum(h) "), " sum(r) "), j)")
  p1 = "a b"; p2 = "b c j"; p3 = "b d j"
  nil(other(sum(w), p1)); nil(other(sum(w), p2)); nil(other(sum(w), p3)); one(other(sum(p1), p2)); one(other(sum(p1), p3)); one(other(sum(p2), p3))
  for (k = 1; k <= 2; k++) { n0++; print "read d" n0 " = other(" other(sum(k == 1 ? u : v), h) ", [1])"; print "refute force(one, 0, d" n0 ", 0)" }
}
