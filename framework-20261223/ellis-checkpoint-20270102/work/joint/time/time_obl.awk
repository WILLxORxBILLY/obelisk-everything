# makes G15.obl : awk -f time_obl.awk > G15.obl
function sg(n, a) { print n " = enact(" a ", \"sign\")" }
BEGIN {
  print "# G15. Two-way, and yet an order. p and q: other to each other. r: other to p only."
  print "# 1: what p reads of q is what q reads of p. 2: so what the two make means the same in both orders, and no act tells which was first."
  print "# 3: but the sign does tell it: the two orders have opposite signs. 4: and the act can be taken back: q acting again on [p, q] gives what p means. So nothing in the meanings has an arrow. 5: the signs of the two orders are not the same."
  print "model Two {"; print "  port [p, q, r]"; print "  compare = [[0,1,1], [1,0,0], [1,0,0]]"; print "}"
  print "case res = [p, q, r]"; print "case asp = [p]"; print "case asq = [q]"; print "read none = [0, 0, 0]"; print "read one = [0]"
  print "read d1 = other(compare(p, asq), compare(q, asp))"; print "prove force(one, 0, d1, 0)"
  print "read d2 = other(compare(other(p, q), res), compare(other(q, p), res))"; print "prove force(none, 0, d2, 0)"
  print "wp = word(\"X\")"; print "wq = word(\"Z\")"; print "a = enact(wp, wq)"; print "b = enact(wq, wp)"; sg("sa", "a"); sg("sb", "b")
  print "read d3 = other([other(sa, sb)], [1])"; print "prove force(one, 0, d3, 0)"
  print "read d4 = other(compare(other(other(p, q), q), res), compare(p, res))"; print "prove force(none, 0, d4, 0)"
  print "read d5 = [other(sa, sb)]"; print "refute force(one, 0, d5, 0)"
}
