BEGIN{print "# G1. What no reading shows is idle. u is silent to all ports (it is there, and it changes nothing). x, y, z are ordinary; s is another ordinary one."
print "# 1 to 3: x and x + u read alike by every port, also after a turn and after a making. So a charge for the part u could never be found wrong by a record. 4 and 5: with s in place of u a record shows it."
print "model Idle {\n  port [x, y, z, s, u]\n  compare = [[0,1,0,1,0], [1,0,1,0,0], [0,1,0,1,0], [1,0,1,0,0], [0,0,0,0,0]]\n}"
print "case all = [x, y, z, s, u]\nread none = [0, 0, 0, 0, 0]"
print "read d1 = other(compare(other(x, u), all), compare(x, all))\nprove force(none, 0, d1, 0)"
print "read d2 = other(compare(turn(other(x, u), y), all), compare(turn(x, y), all))\nprove force(none, 0, d2, 0)"
print "read d3 = other(compare(produce(other(x, u), y), all), compare(produce(x, y), all))\nprove force(none, 0, d3, 0)"
print "read d4 = other(compare(other(x, s), all), compare(x, all))\nrefute force(none, 0, d4, 0)"
print "read d5 = other(compare(turn(other(x, s), y), all), compare(turn(x, y), all))\nrefute force(none, 0, d5, 0)"}
