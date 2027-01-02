# makes G27.obl : awk -f shared_obl.awk > G27.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read d" n0 " = other(" q ", [1])"; print "prove force(one, 0, d" n0 ", 0)" }
function nil(q) { n0++; print "read d" n0 " = " q; print "prove force(one, 0, d" n0 ", 0)" }
BEGIN {
  print "# G27. One keeper, two records. j is kept. Two rows a, b, m, c, d and e, f, n, g, h, and j beside both middles, m and n."
  print "# The first thing is [a, b], its record [c, d], and \"they agree\" is w = a b c d j. The second thing is [e, f], its record [g, h], and \"they agree\" is x = e f g h j. These two are the times of the two records (run 98)."
  print "# 1: w and x are silent to each other. 2, 3: both are silent to j. So all three can be sure together, and they are one time."
  print "# 4 to 6: m holds the first record open, together with j. m is other to j, to w, and to x. So one who is sure of m shares in none of these times."
  print "# 7 to 12: the three ways of the first cell, [a, b], b c j, b d j, are silent to both times. So both times stand against the same three ways."
  print "# 13 to 15: the three ways of the second cell, [e, f], f g j, f h j, are silent to the first time too."
  print "# 16 to 19: the open ways of the first cell are silent to the open ways of the second."
  print "# 20, 21: take b c j from the first and f g j from the second, together. That is other to the first thing, and to the second. So one who has read either thing can not know how these two ways stand to each other."
  print "# 22, 23: but the three relations between the ways of the two cells, [a, b] with [e, f], b c j with f g j, b d j with f h j, are silent to each other. So one who has read nothing can be sure of all three, with each way still open."
  print "# 24: it is not so that m is silent to the second time. 25: it is not so that the two ways together are silent to the first thing."
  print "model Two {"; print "  port [a, b, m, c, d, e, f, n, g, h, j]"
  split("a b m c d e f n g h j", P, " "); L["1 2"]; L["2 3"]; L["3 4"]; L["4 5"]; L["6 7"]; L["7 8"]; L["8 9"]; L["9 10"]; L["3 11"]; L["8 11"]
  s = ""; for (i = 1; i <= 11; i++) { r = ""; for (k = 1; k <= 11; k++) r = r (k > 1 ? "," : "") (((i " " k) in L || (k " " i) in L) ? 1 : 0); s = s (i > 1 ? ", " : "") "[" r "]" } print "  compare = [" s "]"; print "}"
  for (i = 1; i <= 11; i++) print "case c" P[i] " = [" P[i] "]"; print "read one = [0]"
  w = "a b c d j"; x = "e f g h j"; W[1] = "a b"; W[2] = "b c j"; W[3] = "b d j"; X[1] = "e f"; X[2] = "f g j"; X[3] = "f h j"
  nil(other(sum(w), x)); nil(other(sum(w), "j")); nil(other(sum(x), "j")); one(other("m", "j")); one(other("m", w)); one(other("m", x))
  for (i = 1; i <= 3; i++) { nil(other(sum(W[i]), w)); nil(other(sum(W[i]), x)) } for (i = 1; i <= 3; i++) nil(other(sum(X[i]), w))
  for (i = 2; i <= 3; i++) for (k = 2; k <= 3; k++) nil(other(sum(W[i]), X[k]))
  y = "other(" sum(W[2]) ", " sum(X[2]) ")"; one(other(y, "a b")); one(other(y, "e f"))
  nil(other(y, "a b e f")); nil(other(y, "b d j f h j"))
  n0++; print "read d" n0 " = " other("m", x); print "refute force(one, 0, d" n0 ", 0)"; n0++; print "read d" n0 " = " other(y, "a b"); print "refute force(one, 0, d" n0 ", 0)"
}
