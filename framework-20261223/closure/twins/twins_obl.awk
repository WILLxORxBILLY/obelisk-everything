# makes G10.obl : awk -f twins_obl.awk > G10.obl
function put(x,a,b){print x " = enact(" a ", " b ")"} function sg(n,a){print n " = enact(" a ", \"sign\")"}
BEGIN{print "# G10. A thing and its twin in one past. p, q, r: p other to q, and r other to their sum."
print "# 1: twins mean the same. 2: twins are silent to each other, so no act joins them. 3: a third thing r lets one thing hold both. 4: to put in the twin at one place deep in the past turns the sign of the whole; to do it at two places brings it back. 5: and the whole means the same all the while."
print "model Past {";print "  port [p, q, r]";print "  compare = [[0,1,1], [1,0,0], [1,0,0]]";print "}"
print "case res = [p, q, r]";print "read none = [0, 0, 0]";print "pq = other(p, q)";print "qp = other(q, p)";print "far = other(qp, r)"
print "read d1 = other(compare(pq, res), compare(qp, res))";print "prove force(none, 0, d1, 0)"
print "case tw = [qp]";print "read one = [0]";print "read d2 = compare(pq, tw)";print "prove force(one, 0, d2, 0)"
print "case third = [far]";print "read d3 = other(compare(pq, third), [1])";print "prove force(one, 0, d3, 0)"
print "wp = word(\"XI\")";print "wq = word(\"ZI\")";print "wr = word(\"ZX\")"
put("a1","wp","wq");put("a2","wq","wp")
# the whole: [[p,q],[[q,p],r]] with the twin put in at the first place, at the second, at both
put("b1","a2","wr");put("b2","a1","wr");put("w0","a1","b1");put("w1","a2","b1");put("w2","a1","b2");put("w3","a2","b2")
for(i=0;i<4;i++)sg("s" i,"w" i)
print "read turns = [other(s0, s1), other(s0, s2), other(s0, s3)]";print "read d4 = other(turns, [1, 1, 0])";print "prove force(none, 0, d4, 0)"
print "whole = other(pq, far)";print "whole2 = other(qp, other(pq, r))";print "read d5 = other(compare(whole, res), compare(whole2, res))";print "prove force(none, 0, d5, 0)"
print "read d6 = other(turns, [0, 0, 0])";print "refute force(none, 0, d6, 0)"}
