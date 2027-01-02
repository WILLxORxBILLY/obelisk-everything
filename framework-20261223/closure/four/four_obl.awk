# makes G16.obl : awk -f four_obl.awk > G16.obl
BEGIN {
  print "# G16. When are two pasts silent to each other? Start things are links between points. Two are other if they have one point in common."
  print "# a = 1-2, b = 2-3, c = 3-4, d = 4-5 in a row. e = 6-2 and f = 2-7 cross the row at point 2."
  print "# 1: a and b have no point in common with d, and both are silent to it. 2: so what is made of them, the way 1-3, is silent to d too. 3: c has a point in common with both: with it joined, the way 1-4 is other to d."
  print "# 4: two ways that cross in their middles, 1-3 and 6-7, are silent as wholes. 5: but not in their parts: a and e are not silent. So pasts that have a place in common can tell each other something, and pasts that have none can not."
  print "model Links {"; print "  port [a, b, c, d, e, f]"; print "  compare = [[0,1,0,0,1,1], [1,0,1,0,1,1], [0,1,0,1,0,0], [0,0,1,0,0,0], [1,1,0,0,0,1], [1,1,0,0,1,0]]"; print "}"
  print "case ab = [a, b]"; print "case asd = [d]"; print "case ase = [e]"; print "case asa = [a]"; print "case asb = [b]"; print "read none = [0, 0]"; print "read one = [0]"
  print "read d1 = compare(d, ab)"; print "prove force(none, 0, d1, 0)"
  print "read d2 = compare(other(a, b), asd)"; print "prove force(one, 0, d2, 0)"
  print "read d3 = other(compare(other(other(a, b), c), asd), [1])"; print "prove force(one, 0, d3, 0)"
  print "read d4 = other(compare(other(e, f), asa), compare(other(e, f), asb))"; print "prove force(one, 0, d4, 0)"
  print "read d5 = compare(a, ase)"; print "refute force(one, 0, d5, 0)"
}
