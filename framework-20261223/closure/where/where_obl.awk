# makes G35.obl : awk -f where_obl.awk > G35.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
function same(u, v) { n0++; print "read q" n0 " = compare(other(" u ", " v "), all)"; print "prove force(none, 0, q" n0 ", 0)" }
BEGIN {
  print "# G35. Places come out of the core. A world of two cells: a with b, and c with d. Nobody has named a place."
  print "# Five things: p = a, q = b, r = a b c, s = a b d, t = a b c d."
  print "# 1 to 10: each two of them are other. 11: together they are nothing. So they are places, and there are no more."
  print "# 12 to 15: the link p r = b c is other to p and to r, and silent to q, s and t. So its act takes p to r and r to p, and moves nobody else."
  print "# 16: that p with the link is r."
  print "# 17 to 21: where is the thing c? It is other to s and to t only. 22: and it is s t. So a thing is the sum of its places."
  print "# 23: c and d share the one place t, and are other. 24: a b c d and c share t as well: t is the link from t to the place of who looks. 25: c and a share no place, and are silent."
  print "# 26 to 28: p, q and u = a b are the places of the first cell alone. The new cell c, d opens u into r, s and t: together these are u, and the links between them are c, d and c d."
  print "# 29: it is not so that the link p r is other to q. 30: it is not so that c is other to p."
  split("a b c d", P, " "); print "model Two {"; print "  port [a, b, c, d]"; print "  compare = [[0,1,0,0], [1,0,0,0], [0,0,0,1], [0,0,1,0]]"; print "}"
  for (i = 1; i <= 4; i++) print "case c" P[i] " = [" P[i] "]"; print "case all = [a, b, c, d]"; print "read one = [0]"; print "read none = [0, 0, 0, 0]"
  N = split("a|b|a b c|a b d|a b c d", Q, "|")
  for (i = 1; i <= 5; i++) for (j = i + 1; j <= 5; j++) one(other(sum(Q[i]), Q[j]))
  same("other(other(" sum(Q[1]) ", " sum(Q[2]) "), other(" sum(Q[3]) ", " sum(Q[4]) "))", sum(Q[5]))
  e = "b c"; one("other(" other(sum(e), Q[1]) ", other(" other(sum(e), Q[3]) ", [1]))"); nil(other(sum(e), Q[2])); nil(other(sum(e), Q[4])); nil(other(sum(e), Q[5]))
  same("other(a, " sum(e) ")", sum(Q[3]))
  nil(other("c", Q[1])); nil(other("c", Q[2])); nil(other("c", Q[3])); one(other("c", Q[4])); one(other("c", Q[5]))
  same("other(" sum(Q[4]) ", " sum(Q[5]) ")", "c")
  one(other("c", "d")); one(other(sum(Q[5]), "c")); nil(other("c", "a"))
  same("other(other(" sum(Q[3]) ", " sum(Q[4]) "), " sum(Q[5]) ")", sum("a b")); same("other(" sum(Q[3]) ", " sum(Q[5]) ")", "d"); same("other(" sum(Q[3]) ", " sum(Q[4]) ")", sum("c d"))
  n0++; print "read q" n0 " = other(" other(sum(e), Q[2]) ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
  n0++; print "read q" n0 " = other(" other("c", Q[1]) ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
}
