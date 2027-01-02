# makes G23.obl : awk -f judge_obl.awk > G23.obl
function one(q) { n++; print "read d" n " = other(" q ", [1])"; print "prove force(one, 0, d" n ", 0)" }
function nil(q) { n++; print "read d" n " = " q; print "prove force(one, 0, d" n ", 0)" }
function vs(q, x, y) { return "other(compare(" q ", c" x "), compare(" q ", c" y "))" }
BEGIN {
  print "# G23. A complete place of two cells: five things, each two other to each other, and what each two make. It holds a thing and its record, and no reader."
  print "# 1 to 4: a, b, c, d and e are each two other. 5: all five together are silent to everything."
  print "# The thing is h = [a, b]. The record is r = [c, d]. 6: they are silent to each other. 7, 8: g = [b, c] is other to both, so the two can share an open answer."
  print "# 9: what tells h from r is carried by e: h and r together answer everything as e does."
  print "# Is there a third at the place, silent to h and r? 10, 11: e is silent to both. But 12: g is silent to e, so e does not share with them. It is what the two have together."
  print "# 13 to 24: each of the twelve others is other to h or to r: a, b, c, d, and what a c, a d, b c, b d, a e, b e, c e, d e make. So there is no third. Whoever reads comes from outside."
  print "# 25 to 29: and h can be written down at the place (the Pusey session). p = [d, e] is ready, and q = [c, d] is other to it. Both are silent to h. q acts on p, and e, which carries h and q together, acts on what came. What comes is c. And c answers as p and h together: h is on record. e is silent to h, so h stays."
  print "# 30: it is not so that g, which is other to h, answers h with nothing."
  print "model Place {"; print "  port [a, b, c, d, e]"; print "  compare = [[0,1,1,1,1], [1,0,1,1,1], [1,1,0,1,1], [1,1,1,0,1], [1,1,1,1,0]]"; print "}"
  split("a b c d e", P, " "); for (i = 1; i <= 5; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, c, d, e]"; print "case r1 = [b, c, d, e]"; print "case r2 = [c, d, e]"; print "case r3 = [d, e]"
  print "read one = [0]"; print "read two = [0, 0]"; print "read three = [0, 0, 0]"; print "read four = [0, 0, 0, 0]"; print "read five = [0, 0, 0, 0, 0]"
  n++; print "read d1 = other(compare(a, r1), [1, 1, 1, 1])"; print "prove force(four, 0, d1, 0)"; n++; print "read d2 = other(compare(b, r2), [1, 1, 1])"; print "prove force(three, 0, d2, 0)"; n++; print "read d3 = other(compare(c, r3), [1, 1])"; print "prove force(two, 0, d3, 0)"; one("compare(d, ce)")
  n++; print "read d5 = compare(other(other(other(a, b), other(c, d)), e), all)"; print "prove force(five, 0, d5, 0)"
  h = "other(a, b)"; g = "other(b, c)"; nil(vs(h, "c", "d")); one(vs(g, "a", "b")); one(vs(g, "c", "d"))
  n++; print "read d9 = other(compare(other(other(a, b), other(c, d)), all), compare(e, all))"; print "prove force(five, 0, d9, 0)"
  nil(vs("e", "a", "b")); nil(vs("e", "c", "d")); nil("compare(" g ", ce)")
  one(vs("a", "a", "b")); one(vs("b", "a", "b")); one(vs("c", "c", "d")); one(vs("d", "c", "d"))
  one(vs("other(a, c)", "a", "b")); one(vs("other(a, d)", "a", "b")); one(vs("other(b, c)", "a", "b")); one(vs("other(b, d)", "a", "b")); one(vs("other(a, e)", "a", "b")); one(vs("other(b, e)", "a", "b")); one(vs("other(c, e)", "c", "d")); one(vs("other(d, e)", "c", "d"))
  one(vs("other(d, e)", "c", "d")); nil(vs("other(d, e)", "a", "b")); one("compare(other(c, e), ce)"); nil(vs("e", "a", "b"))
  n++; print "read d" n " = compare(other(c, other(other(d, e), other(a, b))), all)"; print "prove force(five, 0, d" n ", 0)"
  n++; print "read d" n " = " vs(g, "a", "b"); print "refute force(one, 0, d" n ", 0)"
}
