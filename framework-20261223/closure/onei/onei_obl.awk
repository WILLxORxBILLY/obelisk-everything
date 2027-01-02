# makes G24.obl : awk -f onei_obl.awk > G24.obl
function nil(q) { n++; print "read d" n " = " q; print "prove force(one, 0, d" n ", 0)" }
function one(q) { n++; print "read d" n " = other(" q ", [1])"; print "prove force(one, 0, d" n ", 0)" }
function five(p) { return "other(other(other(" p "1, " p "2), other(" p "3, " p "4)), " p "5)" }
BEGIN {
  print "# G24. Three places, a, b and g, of five things each, each two of a place other to each other. Their i's: the sum of the five of a place. Two links: c between a and b, other to two things of each. And m between b and g, other to one thing of each."
  print "# 1 to 3: each i is silent to the things of all three places. 4, 5: c is silent to the i of a and to the i of b. 6: and to the i of g."
  print "# 7, 8: m is other to the i of b and to the i of g. 9: and silent to the i of a."
  print "# 10: m leaves alone that b and g agree: it turns both. 11: but that a and b agree, it does not leave alone. So a link that is odd at both ends breaks the agreement with a third place."
  print "# 12: without m, the i of a and the i of b answer everything alike: they are one. 13: m is the only one that tells them apart."
  print "# 14, 15: c looks at a like a thing of a: it answers the five of a as a1 and a2 together do. The same at b."
  print "# 16: no thing of b, and no sum of them, looks like m there. For each is silent to the i of b, and m is not: it is not so that m answers the i of b with nothing."
  print "model Places {"; k = split("a1 a2 a3 a4 a5 b1 b2 b3 b4 b5 g1 g2 g3 g4 g5 c m", P, " "); printf "  port ["; for (i = 1; i <= k; i++) printf "%s%s", (i > 1 ? ", " : ""), P[i]; print "]"
  for (i = 1; i <= 15; i++) for (j = 1; j <= 15; j++) if (i != j && int((i - 1) / 5) == int((j - 1) / 5)) A[P[i], P[j]] = 1
  s = split("c-a1 c-a2 c-b1 c-b2 m-b3 m-g1", E, " "); for (x = 1; x <= s; x++) { split(E[x], e, "-"); A[e[1], e[2]] = A[e[2], e[1]] = 1 }
  printf "  compare = ["; for (i = 1; i <= k; i++) { printf "%s[", (i > 1 ? ", " : ""); for (j = 1; j <= k; j++) printf "%s%d", (j > 1 ? "," : ""), A[P[i], P[j]]; printf "]" } print "]"; print "}"
  print "case things = [a1, a2, a3, a4, a5, b1, b2, b3, b4, b5, g1, g2, g3, g4, g5]"; print "case nomirror = [a1, a2, a3, a4, a5, b1, b2, b3, b4, b5, g1, g2, g3, g4, g5, c]"; print "case ofa = [a1, a2, a3, a4, a5]"; print "case ofb = [b1, b2, b3, b4, b5]"; print "case cc = [c]"; print "case cm = [m]"
  print "read one = [0]"; print "read z5 = [0, 0, 0, 0, 0]"; z = "0"; for (i = 2; i <= 15; i++) z = z ", 0"; print "read z15 = [" z "]"; print "read z16 = [" z ", 0]"
  for (x = 1; x <= 3; x++) { n++; print "read d" n " = compare(" five(substr("abg", x, 1)) ", things)"; print "prove force(z15, 0, d" n ", 0)" }
  nil("compare(" five("a") ", cc)"); nil("compare(" five("b") ", cc)"); nil("compare(" five("g") ", cc)"); one("compare(" five("b") ", cm)"); one("compare(" five("g") ", cm)"); nil("compare(" five("a") ", cm)")
  nil("compare(other(" five("b") ", " five("g") "), cm)"); one("compare(other(" five("a") ", " five("b") "), cm)")
  n++; print "read d" n " = compare(other(" five("a") ", " five("b") "), nomirror)"; print "prove force(z16, 0, d" n ", 0)"
  one("compare(other(" five("a") ", " five("b") "), cm)")
  n++; print "read d" n " = compare(other(c, other(a1, a2)), ofa)"; print "prove force(z5, 0, d" n ", 0)"; n++; print "read d" n " = compare(other(c, other(b1, b2)), ofb)"; print "prove force(z5, 0, d" n ", 0)"
  n++; print "read d" n " = compare(" five("b") ", cm)"; print "refute force(one, 0, d" n ", 0)"
}
