# makes G9.obl : awk -f rings_obl.awk > G9.obl
function sgn(name,a,b){print name " = enact(enact(" a ", " b "), \"sign\")"}
BEGIN{print "# G9. A ring round a link, in signed words. r1, r2, r3, r4: the places round the link, each other to the next. On each link of the ring two things are made, one for each order: twins."
print "# 1: round the ring the four things add up to nothing. 2: the twins on each link have opposite signs. 3: so the sign of the ring turns if one of its things is taken from the other twin, and comes back if two are. 4: two of the four places are silent to each other, so not all rings of places are such rings."
print "model Rings {";print "  port [r1, r2, r3, r4]";print "  compare = [[0,1,0,1], [1,0,1,0], [0,1,0,1], [1,0,1,0]]";print "}"
print "case res = [r1, r2, r3, r4]";print "read none = [0, 0, 0, 0]"
print "read d1 = compare(other(other(other(r1, r2), other(r2, r3)), other(other(r3, r4), other(r4, r1))), res)";print "prove force(none, 0, d1, 0)"
print "w1 = word(\"XI\")";print "w2 = word(\"ZI\")";print "w3 = word(\"XX\")";print "w4 = word(\"ZX\")"
split("w1 w2 w3 w4 w1",W," ");for(i=1;i<=4;i++){sgn("p" i,W[i],W[i+1]);sgn("m" i,W[i+1],W[i]);print "t" i " = other(p" i ", m" i ")"}
print "read twins = [t1, t2, t3, t4]";print "read d2 = other(twins, [1, 1, 1, 1])";print "prove force(none, 0, d2, 0)"
# the sign of the ring: the sum of the four signs, and what two neighbours give when put one after the other (the same in every pick)
print "ringp = other(other(p1, p2), other(p3, p4))";print "ring1 = other(other(m1, p2), other(p3, p4))";print "ring2 = other(other(m1, m2), other(p3, p4))";print "ring3 = other(other(m1, m2), other(m3, p4))";print "ring4 = other(other(m1, m2), other(m3, m4))"
print "read picks = [other(ring1, ringp), other(ring2, ringp), other(ring3, ringp), other(ring4, ringp)]";print "read d3 = other(picks, [1, 0, 1, 0])";print "prove force(none, 0, d3, 0)"
print "read d4 = other(compare(r1, res), [0, 1, 1, 1])";print "refute force(none, 0, d4, 0)"}
