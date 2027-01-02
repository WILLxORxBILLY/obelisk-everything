# makes G37.obl : awk -f join_obl.awk > G37.obl
function other(x, els,   n, e, i, s) { n = split(els, e, " "); s = "compare(" x ", c" e[1] ")"; for (i = 2; i <= n; i++) s = "other(" s ", compare(" x ", c" e[i] "))"; return s }
function sum(els,   n, e, i, s) { n = split(els, e, " "); s = e[1]; for (i = 2; i <= n; i++) s = "other(" s ", " e[i] ")"; return s }
function one(q) { n0++; print "read q" n0 " = other(" q ", [1])"; print "prove force(one, 0, q" n0 ", 0)" }
function nil(q) { n0++; print "read q" n0 " = " q; print "prove force(one, 0, q" n0 ", 0)" }
BEGIN {
  print "# G37. The least pattern of joined records. Four writers p, q, r, s, and six facts, each a side of two: a of p and q, b of p and r, c of p and s, d of q and r, e of r and s, f of s and q."
  print "# 1 to 24: each writer is other to its own three facts and silent to the three others."
  print "# 25 to 27: the three facts of p are silent to each other, so all three can be sure at once."
  print "# 28 to 39: the facts round a ring of three (a d b, a f c, d e f), taken together, are silent to every writer. 40 to 43: so are those round the ring of four a d e c. Rings last."
  print "# 44 to 47: the three facts of p together are other to every writer. 48 to 53: all four writers together are silent to every fact."
  print "# 54: the open way a b, from q by p to r, is other to q. 55: it is not so that it is silent to q. 56: it is not so that p is other to d."
  N = split("p q r s a b c d e f", P, " "); split("a b c|a d f|b d e|c e f", S, "|"); for (i = 1; i <= 4; i++) { m = split(S[i], x, " "); for (j = 1; j <= m; j++) has[P[i], x[j]] = has[x[j], P[i]] = 1 }
  print "model Ten {"; printf "  port ["; for (i = 1; i <= N; i++) printf "%s%s", P[i], i < N ? ", " : "]\n"; printf "  compare = ["; for (i = 1; i <= N; i++) { printf "["; for (j = 1; j <= N; j++) printf "%d%s", has[P[i], P[j]], j < N ? "," : "]"; printf "%s", i < N ? ", " : "]\n" } print "}"
  for (i = 1; i <= N; i++) print "case c" P[i] " = [" P[i] "]"; print "read one = [0]"
  for (i = 1; i <= 4; i++) for (j = 5; j <= 10; j++) if (has[P[i], P[j]]) one(other(P[i], P[j])); else nil(other(P[i], P[j]))
  nil(other("a", "b")); nil(other("a", "c")); nil(other("b", "c"))
  M = split("a d b|a f c|d e f|a d e c", R, "|"); for (k = 1; k <= M; k++) for (i = 1; i <= 4; i++) nil(other(P[i], R[k]))
  for (i = 1; i <= 4; i++) one(other(P[i], "a b c")); for (j = 5; j <= 10; j++) nil(other(P[j], "p q r s"))
  one(other("q", "a b"))
  n0++; print "read q" n0 " = " other("q", "a b"); print "refute force(one, 0, q" n0 ", 0)"
  n0++; print "read q" n0 " = other(" other("p", "d") ", [1])"; print "refute force(one, 0, q" n0 ", 0)"
}
