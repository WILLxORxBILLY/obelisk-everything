# makes G12.obl : awk -f place_obl.awk > G12.obl
BEGIN {
  print "# G12. A row of four start things i1 .. i4, each other to the next: each joins a point and the next."
  print "# 1: [i1, i2] and its twin get the same answer from all. No act tells them apart."
  print "# 2: [i1, i2] and [i3, i4] are alike but for their place, and the four do tell them apart."
  print "# 3: [i1, i2] is silent to i4, which is not next to it. 4: [[i1, i2], i3] answers at its two ends and beyond, and is silent to i2 in its middle."
  print "# 5: the ends are all it means: [i1, [i2, i3]] gets the same answers."
  print "model Row {"; print "  port [i1, i2, i3, i4]"; print "  compare = [[0,1,0,0], [1,0,1,0], [0,1,0,1], [0,0,1,0]]"; print "}"
  print "case res = [i1, i2, i3, i4]"; print "read none = [0, 0, 0, 0]"
  print "a = other(i1, i2)"; print "b = other(i2, i1)"; print "c = other(i3, i4)"
  print "read d1 = other(compare(a, res), compare(b, res))"; print "prove force(none, 0, d1, 0)"
  print "read d2 = other(compare(a, res), compare(c, res))"; print "refute force(none, 0, d2, 0)"
  print "read d3 = other(compare(a, res), [1, 1, 1, 0])"; print "prove force(none, 0, d3, 0)"
  print "w = other(a, i3)"; print "u = other(i1, other(i2, i3))"
  print "read d4 = other(compare(w, res), [1, 0, 1, 1])"; print "prove force(none, 0, d4, 0)"
  print "read d5 = other(compare(w, res), compare(u, res))"; print "prove force(none, 0, d5, 0)"
}
