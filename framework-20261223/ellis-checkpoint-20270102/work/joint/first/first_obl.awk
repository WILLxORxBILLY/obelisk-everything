# makes G18.obl : awk -f first_obl.awk > G18.obl
BEGIN {
  print "# G18. The first silence and the first branch. x and y are other. t is [x, y] and s is [y, x], each read by its own reader otherwise than its meaning: W reads t, V reads s. Nothing else is read by them."
  print "# 1: what x and y make, and what y and x make, are silent to each other. 2: and x and y answer both alike. So the first silence is there before anybody reads."
  print "# 3: W answers t with 1, and what x and y really make with 0. 4: t and s are silent to each other, as their meanings are. 5: W tells them apart."
  print "# Now three sides. b is what x makes of [s, V], and c is what [y, t] makes of [s, V]. 6: x is other to y, to b and to c. 7 to 9: y, b and c are silent to each other. 10: W and V tell them apart. 11: it is not so that W answers y and c alike."
  print "model First {"; print "  port [x, y, t, s, W, V]"; print "  compare = [[0,1,1,1,0,0], [1,0,1,1,0,0], [1,1,0,0,1,0], [1,1,0,0,0,1], [0,0,1,0,0,0], [0,0,0,1,0,0]]"; print "}"
  print "case old = [x, y]"; print "case cx = [x]"; print "case cy = [y]"; print "case ct = [t]"; print "case cs = [s]"; print "case cV = [V]"; print "case sV = [s, V]"; print "case ytsV = [y, t, s, V]"; print "case xsV = [x, s, V]"
  print "read one = [0]"; print "read two = [0, 0]"
  # a comparison with a made thing is the sum of the comparisons with its parts
  print "read d1 = other(compare(other(x, y), cx), compare(other(x, y), cy))"; print "prove force(one, 0, d1, 0)"
  print "read d2 = other(compare(other(x, y), old), compare(other(y, x), old))"; print "prove force(two, 0, d2, 0)"
  print "read d3 = other(other(compare(W, ct), [1]), other(compare(W, cx), compare(W, cy)))"; print "prove force(one, 0, d3, 0)"
  print "read d4 = compare(t, cs)"; print "prove force(one, 0, d4, 0)"
  print "read d5 = other(other(compare(W, ct), compare(W, cs)), [1])"; print "prove force(one, 0, d5, 0)"
  print "read d6 = other(compare(x, cy), [1])"; print "prove force(one, 0, d6, 0)"
  print "read d6b = other(compare(other(x, other(s, V)), cx), [1])"; print "prove force(one, 0, d6b, 0)"
  print "read d6c = other(compare(other(other(y, t), other(s, V)), cx), [1])"; print "prove force(one, 0, d6c, 0)"
  print "read d7 = compare(other(x, other(s, V)), cy)"; print "prove force(one, 0, d7, 0)"
  print "read d8 = compare(other(other(y, t), other(s, V)), cy)"; print "prove force(one, 0, d8, 0)"
  print "read d9 = other(other(compare(other(other(y, t), other(s, V)), cx), compare(other(other(y, t), other(s, V)), cs)), compare(other(other(y, t), other(s, V)), cV))"; print "prove force(one, 0, d9, 0)"
  print "read d10 = other(other(other(compare(W, cy), compare(W, ct)), other(compare(W, cs), compare(W, cV))), [1])"; print "prove force(one, 0, d10, 0)"
  print "read d11 = other(compare(V, cy), other(compare(V, cx), other(compare(V, cs), compare(V, cV))))"; print "refute force(one, 0, d11, 0)"
}
