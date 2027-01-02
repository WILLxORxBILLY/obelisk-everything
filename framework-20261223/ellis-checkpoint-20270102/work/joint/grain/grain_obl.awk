# makes G13.obl : awk -f grain_obl.awk > G13.obl
BEGIN {
  print "# G13. A long way with near ends. x and j: two start things, other to each other. far = [[x, j], j]."
  print "# 1: each of the two acts is a real one: x is other to j, and so is [x, j]."
  print "# 2: far means just what x means, and so it stands where x stands. 3: the act in its middle means something else."
  print "# 4: twins have opposite signs, so where both are there nothing is left of a bend. 5: the same for the twin of far itself."
  print "model Near {"; print "  port [x, j]"; print "  compare = [[0,1], [1,0]]"; print "}"
  print "case res = [x, j]"; print "read none = [0, 0]"; print "read one = [0]"
  print "mid = other(x, j)"; print "far = other(mid, j)"
  print "case beside = [j]"; print "read d1 = other(change(compare(x, beside), compare(mid, beside)), [1])"; print "prove force(one, 0, d1, 0)"
  print "read d2 = other(compare(far, res), compare(x, res))"; print "prove force(none, 0, d2, 0)"
  print "read d3 = other(compare(mid, res), compare(x, res))"; print "refute force(none, 0, d3, 0)"
  print "wx = word(\"X\")"; print "wj = word(\"Z\")"
  print "a = enact(enact(wx, wj), \"sign\")"; print "b = enact(enact(wj, wx), \"sign\")"
  print "read d4 = other([other(a, b)], [1])"; print "prove force(one, 0, d4, 0)"
  print "m = enact(wx, wj)"; print "c = enact(enact(m, wj), \"sign\")"; print "e = enact(enact(wj, m), \"sign\")"
  print "read d5 = other([other(c, e)], [1])"; print "prove force(one, 0, d5, 0)"
}
