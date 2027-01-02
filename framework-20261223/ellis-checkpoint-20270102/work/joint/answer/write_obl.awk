# makes G22.obl : awk -f write_obl.awk > G22.obl
function one(q) { n++; print "read d" n " = other(" q ", [1])"; print "prove force(one, 0, d" n ", 0)" }
function nil(q) { n++; print "read d" n " = " q; print "prove force(one, 0, d" n ", 0)" }
BEGIN {
  print "# G22. Writing it down, by two acts (step 438), in a net of places. c is a place. q, h and r are three places next to it: east, west and north. p is the place beyond q."
  print "# h is asked. p, q and r belong to the one who asks."
  print "# 1 to 3: c is other to q, h and r. 4 to 6: q, h and r are silent to each other. 7 to 9: p is other to q, and silent to h and r."
  print "# 10 to 13: q, h and r together can be made: r acts on c, h on what came, q on what came, and then c acts on all of it. Each act is between two others. 14: what comes is q + h + r."
  print "# 15: q + h + r is other to p + q, so the second act goes. 16: and what comes is p + h + r: h is written down. 17, 18: q + h + r is silent to h and to r, so both stay."
  print "# 19: and h is open to p: it is not so that c, which is other to h, answers h with nothing."
  print "model Places {"; print "  port [c, q, h, r, p]"; print "  compare = [[0,1,1,1,0], [1,0,0,0,1], [1,0,0,0,0], [1,0,0,0,0], [0,1,0,0,0]]"; print "}"
  split("c q h r p", P, " "); for (i = 1; i <= 5; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [c, q, h, r, p]"; print "read one = [0]"; print "read five = [0, 0, 0, 0, 0]"
  one("compare(c, cq)"); one("compare(c, ch)"); one("compare(c, cr)"); nil("compare(q, ch)"); nil("compare(q, cr)"); nil("compare(h, cr)"); one("compare(p, cq)"); nil("compare(p, ch)"); nil("compare(p, cr)")
  a = "other(c, r)"; b = "other(" a ", h)"; d = "other(" b ", q)"; w = "other(other(q, h), r)"
  one("compare(c, cr)"); one("compare(" a ", ch)"); one("compare(" b ", cq)"); one("other(other(compare(c, cc), compare(c, cr)), other(compare(c, ch), compare(c, cq)))")
  n++; print "read d" n " = compare(other(other(c, " d "), " w "), all)"; print "prove force(five, 0, d" n ", 0)"
  one("other(compare(" w ", cp), compare(" w ", cq))")
  n++; print "read d" n " = compare(other(other(other(p, q), " w "), other(other(p, h), r)), all)"; print "prove force(five, 0, d" n ", 0)"
  nil("compare(" w ", ch)"); nil("compare(" w ", cr)")
  n++; print "read d" n " = compare(c, ch)"; print "refute force(one, 0, d" n ", 0)"
}
