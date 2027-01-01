# makes G11.obl : awk -f reader_obl.awk > G11.obl
function sg(n, a) { print n " = enact(" a ", \"sign\")" }
BEGIN {
  print "# G11. Who reads a ring of four? r1, r2, r3, r4: the places round a link, each other to the next. t1 .. t4: what each makes with the next."
  print "# 1 to 4: the four things of the ring are silent to each other, so no act joins any two of them."
  print "# 5: three of them together mean what the fourth means. 6: so they are silent to it, and no last act closes the ring."
  print "# 7: what the ring tells is if the fourth is the same as the three or its twin: to take the twin of one thing turns it, of two turns it back."
  print "# 8: the one ring that an act has of its own is p, q and [p, q]. Its sign is the order."
  print "model Ring {"; print "  port [r1, r2, r3, r4]"; print "  compare = [[0,1,0,1], [1,0,1,0], [0,1,0,1], [1,0,1,0]]"; print "}"
  print "case res = [r1, r2, r3, r4]"; print "read none = [0, 0, 0, 0]"
  print "t1 = other(r1, r2)"; print "t2 = other(r2, r3)"; print "t3 = other(r3, r4)"; print "t4 = other(r4, r1)"
  print "case things = [t1, t2, t3, t4]"
  for (i = 1; i <= 4; i++) { print "read d" i " = compare(t" i ", things)"; print "prove force(none, 0, d" i ", 0)" }
  print "three = other(other(t1, t2), t3)"
  print "read d5 = other(compare(three, res), compare(t4, res))"; print "prove force(none, 0, d5, 0)"
  print "case last = [t4]"; print "read one = [0]"; print "read d6 = compare(three, last)"; print "prove force(one, 0, d6, 0)"
  print "w1 = word(\"XI\")"; print "w2 = word(\"ZI\")"; print "w3 = word(\"XX\")"; print "w4 = word(\"ZX\")"
  print "a1 = enact(w1, w2)"; print "b1 = enact(w2, w1)"; print "a2 = enact(w2, w3)"; print "b2 = enact(w3, w2)"; print "a3 = enact(w3, w4)"; print "a4 = enact(w4, w1)"
  print "p0 = enact(enact(a1, a2), a3)"; print "p1 = enact(enact(b1, a2), a3)"; print "p2 = enact(enact(b1, b2), a3)"
  sg("s0", "p0"); sg("s1", "p1"); sg("s2", "p2"); sg("s4", "a4")
  print "read turns = [other(other(s0, s4), other(s1, s4)), other(other(s0, s4), other(s2, s4))]"
  print "read d7 = other(turns, [1, 0])"; print "read nil2 = [0, 0]"; print "prove force(nil2, 0, d7, 0)"
  sg("o1", "a1"); sg("o2", "b1")
  print "read d8 = other([other(o1, o2)], [1])"; print "prove force(one, 0, d8, 0)"
  print "read d9 = [other(o1, o2)]"; print "refute force(one, 0, d9, 0)"
}
