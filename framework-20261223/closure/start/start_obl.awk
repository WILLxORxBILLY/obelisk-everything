# makes G17.obl : awk -f start_obl.awk > G17.obl
BEGIN {
  print "# G17. The least exception. Six things a to f, all other to each other, but a is silent to b and to c. And beside them p, q, r, s, all other to each other, with no exception."
  print "# 1: p is other to q, r and s, and these are other to each other too. So among the things that are other to p there are no two that are silent to each other. 2 to 7: with the one exception, d has three sides: a, b, and what d and f make."
  print "# 2: d is other to a and b. 3: and to [d, f]. 4 and 5: the three are silent to each other. 6 and 7: and told apart: c reads 0 of a and 1 of b, and e reads 1 of both but 0 of [d, f]. 8: it is not so that c reads a and b alike."
  print "model Start {"; print "  port [a, b, c, d, e, f, p, q, r, s]"
  print "  compare = [[0,0,0,1,1,1,0,0,0,0], [0,0,1,1,1,1,0,0,0,0], [0,1,0,1,1,1,0,0,0,0], [1,1,1,0,1,1,0,0,0,0], [1,1,1,1,0,1,0,0,0,0], [1,1,1,1,1,0,0,0,0,0], [0,0,0,0,0,0,0,1,1,1], [0,0,0,0,0,0,1,0,1,1], [0,0,0,0,0,0,1,1,0,1], [0,0,0,0,0,0,1,1,1,0]]"; print "}"
  print "case ab = [a, b]"; print "case asa = [a]"; print "case asb = [b]"; print "case asd = [d]"; print "case ase = [e]"; print "case rs = [r, s]"; print "read two = [0, 0]"; print "read one = [0]"
  print "read d1 = other(compare(q, rs), [1, 1])"; print "prove force(two, 0, d1, 0)"
  print "read d2 = other(compare(d, ab), [1, 1])"; print "prove force(two, 0, d2, 0)"
  print "read d3 = other(compare(other(d, f), asd), [1])"; print "prove force(one, 0, d3, 0)"
  print "read d4 = compare(other(d, f), ab)"; print "prove force(two, 0, d4, 0)"; print "read d4b = compare(a, asb)"; print "prove force(one, 0, d4b, 0)"
  print "read d5 = other(compare(c, ab), [0, 1])"; print "prove force(two, 0, d5, 0)"; print "read d5b = compare(other(d, f), ase)"; print "prove force(one, 0, d5b, 0)"
  print "read d6 = other(compare(c, asa), compare(c, asb))"; print "refute force(one, 0, d6, 0)"
}
