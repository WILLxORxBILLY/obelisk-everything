# makes G20.obl : awk -f minus_obl.awk > G20.obl
function sum3(a, b, c) { return "other(other(" a ", " b "), " c ")" }
function vs(t, a, b, c) { return "other(other(compare(" t ", c" a "), compare(" t ", c" b ")), compare(" t ", c" c "))" }
BEGIN {
  print "# G20. A star of five rounds. Three places with two letters each, x1 y1, x2 y2, x3 y3. Four things join all three: q is x1 y2 y3, p is y1 x2 y3, r is y1 y2 x3, and z is x1 x2 x3."
  print "# 1: the letters x1, y2, y3 are silent to each other. 2 to 4: q and p, p and r, r and z are silent to each other. 5: q, p, r and z cancel: every letter answers the four together with nothing."
  print "# Then the words, with plus and minus. 6 to 9: each of the four rounds of three letters and the thing that joins them says plus. 10: the round of q, p, r and z says minus. 11: so the star says minus."
  print "# 12: give q its other name. It stands in two rounds, and both turn. The star still says minus. 13: it is not so that the star says plus."
  print "model Letters {"; print "  port [x1, y1, x2, y2, x3, y3]"; print "  compare = [[0,1,0,0,0,0], [1,0,0,0,0,0], [0,0,0,1,0,0], [0,0,1,0,0,0], [0,0,0,0,0,1], [0,0,0,0,1,0]]"; print "}"
  n = split("x1 y1 x2 y2 x3 y3", P, " "); for (i = 1; i <= n; i++) print "case c" P[i] " = [" P[i] "]"
  print "case all = [x1, y1, x2, y2, x3, y3]"; print "case two = [y2, y3]"; print "read six = [0, 0, 0, 0, 0, 0]"; print "read pair = [0, 0]"; print "read one = [0]"
  q = sum3("x1", "y2", "y3"); p = sum3("y1", "x2", "y3"); r = sum3("y1", "y2", "x3"); z = sum3("x1", "x2", "x3")
  print "read d1 = compare(x1, two)"; print "prove force(pair, 0, d1, 0)"
  print "read d2 = " vs(q, "y1", "x2", "y3"); print "prove force(one, 0, d2, 0)"
  print "read d3 = " vs(p, "y1", "y2", "x3"); print "prove force(one, 0, d3, 0)"
  print "read d4 = " vs(r, "x1", "x2", "x3"); print "prove force(one, 0, d4, 0)"
  print "read d5 = compare(other(other(" q ", " p "), other(" r ", " z ")), all)"; print "prove force(six, 0, d5, 0)"
  split("XII ZII IXI IZI IIX IIZ", W, " "); for (i = 1; i <= n; i++) print "w" P[i] " = word(\"" W[i] "\")"
  print "wq = word(\"XZZ\")"; print "wp = word(\"ZXZ\")"; print "wr = word(\"ZZX\")"; print "wz = word(\"XXX\")"
  m = split("x1 y2 y3 q|y1 x2 y3 p|y1 y2 x3 r|x1 x2 x3 z|q p r z", C, "|")
  for (i = 1; i <= m; i++) { split(C[i], t, " "); print "k" i " = enact(enact(enact(w" t[1] ", w" t[2] "), w" t[3] "), w" t[4] ")"; print "s" i " = enact(k" i ", \"sign\")" }
  for (i = 1; i <= 4; i++) { print "read e" i " = [s" i "]"; print "prove force(one, 0, e" i ", 0)" }
  print "read e5 = other([s5], [1])"; print "prove force(one, 0, e5, 0)"
  print "star = other(other(other(s1, s2), other(s3, s4)), s5)"; print "read e6 = other([star], [1])"; print "prove force(one, 0, e6, 0)"
  print "read e7 = other(other([s1], [1]), other(other([other(other(s2, s3), s4)], other([s5], [1])), [1]))"; print "prove force(one, 0, e7, 0)"
  print "read e8 = [star]"; print "refute force(one, 0, e8, 0)"
}
