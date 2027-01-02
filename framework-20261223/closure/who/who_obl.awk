# makes G19.obl : awk -f who_obl.awk > G19.obl
BEGIN {
  print "# G19. Who reads? Six places: a - b - c - d in a row, e beside b, and f beyond e. A past knows a, b, c and d."
  print "# 1: a, b, c and d answer e just as they answer a. 2: and so does what they make: [b, c], [[b, c], d] and [a, b]. So to this past e looks like a. 3: f answers e with 1 and a with 0. The one who tells is not in that past."
  print "# 4: nobody reads how a thing was made: f answers [e, b] and [b, e] alike, as it answers e and b together. 5: what e has beyond a is silent to a, b, c and d. 6: it is not so that f answers e and a alike."
  print "# 7: one pair alone, a and b: to these two c looks like a as well. 8: and d, which they do not know, tells."
  print "model Six {"; print "  port [a, b, c, d, e, f]"; print "  compare = [[0,1,0,0,0,0], [1,0,1,0,1,0], [0,1,0,1,0,0], [0,0,1,0,0,0], [0,1,0,0,0,1], [0,0,0,0,1,0]]"; print "}"
  print "case known = [a, b, c, d]"; print "case two = [a, b]"; print "case ca = [a]"; print "case cb = [b]"; print "case ce = [e]"; print "case cc = [c]"; print "case cf = [f]"; print "read four = [0, 0, 0, 0]"; print "read pair = [0, 0]"; print "read one = [0]"
  print "read d1 = other(compare(e, known), compare(a, known))"; print "prove force(four, 0, d1, 0)"
  print "read d2 = other(compare(other(b, c), ce), compare(other(b, c), ca))"; print "prove force(one, 0, d2, 0)"
  print "read d2b = other(compare(other(other(b, c), d), ce), compare(other(other(b, c), d), ca))"; print "prove force(one, 0, d2b, 0)"
  print "read d2c = other(compare(other(a, b), ce), compare(other(a, b), ca))"; print "prove force(one, 0, d2c, 0)"
  print "read d3 = other(other(compare(f, ce), compare(f, ca)), [1])"; print "prove force(one, 0, d3, 0)"
  print "read d4 = other(compare(other(e, b), cf), compare(other(b, e), cf))"; print "prove force(one, 0, d4, 0)"
  print "read d5 = compare(other(e, a), known)"; print "prove force(four, 0, d5, 0)"
  print "read d6 = other(compare(f, ce), compare(f, ca))"; print "refute force(one, 0, d6, 0)"
  print "read d7 = other(compare(c, two), compare(a, two))"; print "prove force(pair, 0, d7, 0)"
  print "read d8 = other(other(compare(d, cc), compare(d, ca)), [1])"; print "prove force(one, 0, d8, 0)"
}
