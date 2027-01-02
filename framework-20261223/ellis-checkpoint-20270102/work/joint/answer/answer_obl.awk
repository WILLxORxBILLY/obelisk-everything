# makes G21.obl : awk -f answer_obl.awk > G21.obl
function one(n, q) { print "read d" n " = other(" q ", [1])"; print "prove force(one, 0, d" n ", 0)" }
function nil(n, q) { print "read d" n " = " q; print "prove force(one, 0, d" n ", 0)" }
BEGIN {
  print "# G21. A record that three share, made in a net of places. Start: a row of five places p0 .. p4, and three places beside it, x beside p0, r beside p2, d beside p4. Places are other to the next ones and to no more."
  print "# x: the thing. r: the record. d: one who has read it."
  print "# 1 to 4: the row is made, one act at a time: each next place is other to what is there. c is the whole row."
  print "# 5 to 7: c is other to x, to r and to d. 8 to 10: x, r and d are silent to each other."
  print "# 11 to 14: two more things can be made from c: s = [r, [x, c]] and t = [d, [x, c]]. 15 to 17: c, s and t are silent to each other, so they can be sure together."
  print "# 18: c and s together are x and r together: everything answers c, s, x and r with nothing in all. So x and r agree, surely. 19: the same for x and d, with t."
  print "# 20: and c, which is sure, is other to x. So x itself is open. (c answers x with 1, as in 5; here: it is not so that it answers with nothing.)"
  print "# 21, 22: who leaves d out: s and c together are silent to d, and to x too."
  print "# 23 to 25: with plus and minus. Going round with c turns x into its opposite, and r, and keeps x r as it is."
  print "# 26: links, a second piece of the start. Points 1 to 6, and the links 12, 23, 34, 45, 56, each other to the next. 12, 34 and 56 are silent to each other, and 23 is other to 12 and to 34. It is not so that it is other to 56: a link has two ends."
  print "model Places {"; print "  port [p0, p1, p2, p3, p4, x, r, d, l12, l23, l34, l45, l56]"
  n = split("p0 p1 p2 p3 p4 x r d l12 l23 l34 l45 l56", P, " "); split("p0-p1 p1-p2 p2-p3 p3-p4 p0-x p2-r p4-d l12-l23 l23-l34 l34-l45 l45-l56", E, " "); for (k in E) { split(E[k], e, "-"); A[e[1], e[2]] = A[e[2], e[1]] = 1 }
  printf "  compare = ["; for (i = 1; i <= n; i++) { printf "%s[", (i > 1 ? ", " : ""); for (j = 1; j <= n; j++) printf "%s%d", (j > 1 ? "," : ""), A[P[i], P[j]]; printf "]" } print "]"; print "}"
  print "case all = [p0, p1, p2, p3, p4, x, r, d, l12, l23, l34, l45, l56]"; for (i = 1; i <= n; i++) print "case c" P[i] " = [" P[i] "]"; print "read one = [0]"; print "read every = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]"
  c1 = "other(p0, p1)"; c2 = "other(" c1 ", p2)"; c3 = "other(" c2 ", p3)"; c = "other(" c3 ", p4)"
  one(1, "compare(p0, cp1)"); one(2, "compare(" c1 ", cp2)"); one(3, "compare(" c2 ", cp3)"); one(4, "compare(" c3 ", cp4)")
  one(5, "compare(" c ", cx)"); one(6, "compare(" c ", cr)"); one(7, "compare(" c ", cd)"); nil(8, "compare(x, cr)"); nil(9, "compare(x, cd)"); nil(10, "compare(r, cd)")
  xc = "other(x, " c ")"; s = "other(r, " xc ")"; t = "other(d, " xc ")"
  one(11, "compare(x, cp0)"); one(12, "compare(" xc ", cr)"); one(13, "compare(" xc ", cd)"); one(14, "compare(" c ", cx)")
  # c, s and t against each other: s is c, x and r together
  nil(15, "other(other(other(other(other(other(compare(" c ", cp0), compare(" c ", cp1)), compare(" c ", cp2)), compare(" c ", cp3)), compare(" c ", cp4)), compare(" c ", cx)), compare(" c ", cr))")
  nil(16, "other(other(other(other(other(other(compare(" c ", cp0), compare(" c ", cp1)), compare(" c ", cp2)), compare(" c ", cp3)), compare(" c ", cp4)), compare(" c ", cx)), compare(" c ", cd))")
  nil(17, "other(other(other(other(other(other(compare(" s ", cp0), compare(" s ", cp1)), compare(" s ", cp2)), compare(" s ", cp3)), compare(" s ", cp4)), compare(" s ", cx)), compare(" s ", cd))")
  print "read d18 = compare(other(other(" c ", " s "), other(x, r)), all)"; print "prove force(every, 0, d18, 0)"
  print "read d19 = compare(other(other(" c ", " t "), other(x, d)), all)"; print "prove force(every, 0, d19, 0)"
  print "read d20 = compare(" c ", cx)"; print "refute force(one, 0, d20, 0)"
  nil(21, "compare(other(" c ", " s "), cd)"); nil(22, "compare(other(" c ", " s "), cx)")
  print "wc = word(\"XXX\")"; print "wx = word(\"ZII\")"; print "wr = word(\"IZI\")"; print "xr = enact(wx, wr)"
  print "m1 = enact(enact(enact(wc, wx), wc), wx)"; print "m2 = enact(enact(enact(wc, wr), wc), wr)"; print "m3 = enact(enact(enact(wc, xr), wc), xr)"
  for (i = 1; i <= 3; i++) print "g" i " = enact(m" i ", \"sign\")"
  one(23, "[g1]"); one(24, "[g2]"); nil(25, "[g3]")
  print "read d26 = other(compare(l23, cl56), [1])"; print "refute force(one, 0, d26, 0)"
}
