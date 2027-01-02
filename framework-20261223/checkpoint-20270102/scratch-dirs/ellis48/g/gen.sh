#!/bin/bash
# Writes E1 (text only; obelisk-lang decides every judgment). A new place in an empty cell: each old wall reads as the three new walls that go up from it.
cat > E1_cut_cell.obl <<'X'
# E1. The cell of four places 0 to 3 with its six edge charges j, and a new place m with the edges a0 to a3 to them. A place is other to its own edges.
model Cut {
  port [j01, x01, j02, x02, j03, x03, j12, x12, j23, x23, j31, x31, a0, y0, a1, y1, a2, y2, a3, y3]
  compare = [
X
for i in $(seq 0 19); do printf '    [' ; for j in $(seq 0 19); do p=$((i^1)); [ $j = $p ] && printf 1 || printf 0; [ $j -lt 19 ] && printf ', '; done; [ $i -lt 19 ] && echo '],' || echo ']'; done >> E1_cut_cell.obl
cat >> E1_cut_cell.obl <<'X'
  ]
}
p0 = other(other(other(x01, x02), x03), y0)
p1 = other(other(other(x01, x12), x31), y1)
p2 = other(other(other(x02, x12), x23), y2)
p3 = other(other(other(x03, x23), x31), y3)
m = other(other(other(y0, y1), y2), y3)
case all = [p0, p1, p2, p3, m, j01, j02, j03, j12, j23, j31, a0, a1, a2, a3]
case new = [m]
read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
read zero = [0]
nothing = other(j01, j01)
read empty = nothing
# the six new walls: m with each old edge
w01 = other(other(a0, j01), a1)
w02 = other(other(a0, j02), a2)
w03 = other(other(a0, j03), a3)
w12 = other(other(a1, j12), a2)
w23 = other(other(a2, j23), a3)
w31 = other(other(a3, j31), a1)
# each old wall is the sum of the three new ones over its edges
read s1 = other(other(other(w01, w12), w02), other(other(j01, j12), j02))
prove force(empty, 0, s1, 0)
read s2 = other(other(other(w02, w23), w03), other(other(j02, j23), j03))
prove force(empty, 0, s2, 0)
read s3 = other(other(other(w03, w31), w01), other(other(j03, j31), j01))
prove force(empty, 0, s3, 0)
read s4 = other(other(other(w12, w23), w31), other(other(j12, j23), j31))
prove force(empty, 0, s4, 0)
# two new walls alone do not make the old one
read t1 = other(other(w01, w12), other(other(j01, j12), j02))
refute force(empty, 0, t1, 0)
# the new place does not see any wall, old or new
read u1 = compare(w01, new)
prove force(zero, 0, u1, 0)
read u2 = compare(other(other(j01, j12), j02), new)
prove force(zero, 0, u2, 0)
# but it sees each of its own edges
read u3 = compare(a0, new)
refute force(zero, 0, u3, 0)
X
