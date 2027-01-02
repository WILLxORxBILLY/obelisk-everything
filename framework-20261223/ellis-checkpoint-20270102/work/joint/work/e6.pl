s{other\(compare\(\[" res "\], " x "\), compare\(\[" res "\], " y "\)\)}{other(compare(" x ", res), compare(" y ", res))}g;
s{print "read four = \[0, 0, 0, 0\]"}{print "read four = [0, 0, 0, 0]"; print "case res = [" res "]"};
s{other\(compare\(\[" res "\], turn\(" A ", t\)\), compare\(\[" res "\], t\)\)}{other(compare(turn(" A ", t), res), compare(t, res))};
