#!/bin/bash
# Writes S1 (text only; obelisk-lang decides every judgment). The four-place cell of FOUR.md: its six edges come in three opposite pairs.
{
cat <<'X'
# S1. The cell of four places p0 to p3, with a charge j for each of its six edges (as in F1 of the eleventh run). A place is other to its own three edges.
model Cell {
  port [j01, x01, j02, x02, j03, x03, j12, x12, j23, x23, j31, x31]
  compare = [[0,1,0,0,0,0,0,0,0,0,0,0], [1,0,0,0,0,0,0,0,0,0,0,0], [0,0,0,1,0,0,0,0,0,0,0,0], [0,0,1,0,0,0,0,0,0,0,0,0], [0,0,0,0,0,1,0,0,0,0,0,0], [0,0,0,0,1,0,0,0,0,0,0,0], [0,0,0,0,0,0,0,1,0,0,0,0], [0,0,0,0,0,0,1,0,0,0,0,0], [0,0,0,0,0,0,0,0,0,1,0,0], [0,0,0,0,0,0,0,0,1,0,0,0], [0,0,0,0,0,0,0,0,0,0,0,1], [0,0,0,0,0,0,0,0,0,0,1,0]]
}
p0 = other(other(x01, x02), x03)
p1 = other(other(x01, x12), x31)
p2 = other(other(x02, x12), x23)
p3 = other(other(x03, x23), x31)
case places = [p0, p1, p2, p3]
read none = [0, 0, 0, 0]
read all = [1, 1, 1, 1]
X
echo "# opposite edges: together they meet every place once"
i=0; pair(){ i=$((i+1)); echo "read r$i = other(other(compare($1, places), compare($2, places)), all)"; echo "$3 force(none, 0, r$i, 0)"; }
pair j01 j23 prove; pair j02 j31 prove; pair j03 j12 prove
echo "# edges that meet: they do not"
for a in "j01 j02" "j01 j03" "j01 j12" "j01 j31" "j02 j03" "j02 j12" "j02 j23" "j03 j23" "j03 j31" "j12 j23" "j12 j31" "j23 j31"; do pair $a refute; done
} > S1_three_pairs.obl
