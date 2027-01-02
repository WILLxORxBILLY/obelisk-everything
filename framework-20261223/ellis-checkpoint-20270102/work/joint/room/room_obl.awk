# makes G32.obl : awk -f room_obl.awk > G32.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
BEGIN {
  print "# G32. Twins and a reader are a new cell. Start things: a row u, v, x. Two things made by acts stand as ports of their own: s, which means u v, and t, which means v x. Each has the comparisons of its meaning. w is new: it reads s and t, and is silent to u, v and x."
  print "# d = u v s: what s has beyond its meaning. That is what tells it from its twin. e = v x t: the same for t."
  print "# 1 to 5: d is silent to all that is old, u, v, x, and to s and t. So nothing old tells the twins apart. 6: w does."
  print "# 7 to 9: w is no sum of old things: every old thing is silent to d, and w is not. Here: u, v x and u v x are silent to d, taken as sums."
  print "# 10 to 14: one reader, one cell. w reads e as well, 10. But d and e together are silent to u, v, x and w. So nothing tells d from e."
  print "# 15: d and e are silent to each other."
  print "# 16: it is not so that d is silent to w. 17: it is not so that d and e together are other to w."
  split("u v x s t w", P, " "); L["1 2"]; L["2 3"]; L["1 4"]; L["2 4"]; L["3 4"]; L["1 5"]; L["2 5"]; L["3 5"]; L["4 6"]; L["5 6"]
  s = ""; for (i = 1; i <= 6; i++) { r = ""; for (k = 1; k <= 6; k++) r = r (k > 1 ? "," : "") (((i " " k) in L || (k " " i) in L) ? 1 : 0); s = s (i > 1 ? ", " : "") "[" r "]" }
  print "model Twin {"; print "  port [u, v, x, s, t, w]"; print "  compare = [" s "]"; print "}"; for (i = 1; i <= 6; i++) print "case c" P[i] " = [" P[i] "]"; print "read one = [0]"
  d = "u v s"; e = "v x t"; f = "other(" sum(d) ", " sum(e) ")"
  nil(other(sum(d), "u")); nil(other(sum(d), "v")); nil(other(sum(d), "x")); nil(other(sum(d), "s")); nil(other(sum(d), "t")); one(other(sum(d), "w"))
  nil(other("u", d)); nil(other(sum("v x"), d)); nil(other(sum("u v x"), d))
  one(other(sum(e), "w")); nil(other(f, "u")); nil(other(f, "v")); nil(other(f, "x")); nil(other(f, "w")); nil(other(sum(d), e))
  n0++; print "read q" n0 " = " other(sum(d), "w"); print "refute force(one, 0, q" n0 ", 0)"; n0++; print "read q" n0 " = other(" other(f, "w") ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
}
