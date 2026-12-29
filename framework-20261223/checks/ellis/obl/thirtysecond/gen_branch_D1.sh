#!/bin/bash
# Writes D1 (text only; obelisk-lang decides every judgment). A row of seven, and the same row with one more item at its middle.
{ echo "# D1. A row r1 to r7, and b at r4. The item r4 joins three sides: r3, r5 and b. In the row alone no such item is made."
echo "model Branch {"; echo "  port [r1, r2, r3, r4, r5, r6, r7, b]"
echo "  compare = [[0, 1, 0, 0, 0, 0, 0, 0], [1, 0, 1, 0, 0, 0, 0, 0], [0, 1, 0, 1, 0, 0, 0, 0], [0, 0, 1, 0, 1, 0, 0, 1], [0, 0, 0, 1, 0, 1, 0, 0], [0, 0, 0, 0, 1, 0, 1, 0], [0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0]]"; echo "}"
cat <<'X'
case sides = [r3, r5, b]
read all3 = [1, 1, 1]
read none3 = [0, 0, 0]
# r4 is other to all three
read d1 = other(compare(r4, sides), all3)
prove force(none3, 0, d1, 0)
# the three are silent to each other
read s1 = compare(r3, sides)
prove force(none3, 0, s1, 0)
read s2 = compare(r5, sides)
prove force(none3, 0, s2, 0)
read s3 = compare(b, sides)
prove force(none3, 0, s3, 0)
# in the row, r2 with r6 would be other to r1, r3 and r5 ...
case odd = [r1, r3, r5]
u = other(r2, r6)
read d2 = other(compare(u, odd), all3)
prove force(none3, 0, d2, 0)
# ... but r2 and r6 are silent, so firing never makes it
case six = [r6]
read none1 = [0]
read s4 = compare(r2, six)
prove force(none1, 0, s4, 0)
X
} > D1_branch.obl
