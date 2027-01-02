# makes G14.obl : awk -f forced_obl.awk > G14.obl
function sg(n, a) { print n " = enact(" a ", \"sign\")" }
BEGIN {
  print "# G14. What can be told of signs round a ring, if no name may matter? r1 .. r4: places, each other to the next. On each link one thing is made: a1 .. a4. b1 .. b4: their twins."
  print "# To give a place its other name turns the two signs there: the thing before it and the thing after it both become their twins."
  print "# 1: round the closed ring the product of the signs stays, when r2 gets its other name. 2: the same for r1, where the ring closes."
  print "# 3: before the ring is closed (a4 left out) it does not stay: the other name of r1 turns it. So nothing is told there. 4: a real change, one twin for one thing, turns the closed ring. 5: so not all changes are alike."
  print "model Names {"; print "  port [r1, r2, r3, r4]"; print "  compare = [[0,1,0,1], [1,0,1,0], [0,1,0,1], [1,0,1,0]]"; print "}"
  print "read one = [0]"
  print "w1 = word(\"XI\")"; print "w2 = word(\"ZI\")"; print "w3 = word(\"XX\")"; print "w4 = word(\"ZX\")"
  split("w1 w2 w3 w4 w1", W, " ")
  for (i = 1; i <= 4; i++) { print "a" i " = enact(" W[i] ", " W[i+1] ")"; print "b" i " = enact(" W[i+1] ", " W[i] ")"; sg("s" i, "a" i); sg("t" i, "b" i) }
  print "ring = other(other(s1, s2), other(s3, s4))"
  print "name2 = other(other(t1, t2), other(s3, s4))"; print "name1 = other(other(t1, s2), other(s3, t4))"
  print "chain = other(other(s1, s2), s3)"; print "chain1 = other(other(t1, s2), s3)"; print "real = other(other(t1, s2), other(s3, s4))"
  print "read d1 = [other(ring, name2)]"; print "prove force(one, 0, d1, 0)"
  print "read d2 = [other(ring, name1)]"; print "prove force(one, 0, d2, 0)"
  print "read d3 = other([other(chain, chain1)], [1])"; print "prove force(one, 0, d3, 0)"
  print "read d4 = other([other(ring, real)], [1])"; print "prove force(one, 0, d4, 0)"
  print "read d5 = [other(ring, real)]"; print "refute force(one, 0, d5, 0)"
}
