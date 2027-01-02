#!/bin/bash
# Writes T1 (text only; obelisk-lang decides every judgment).
cat > T1_at_once.obl <<'X'
# T1. A start of five items, all other to each other. The first beat makes the sums of two. The second beat makes nothing that the first did not.
model Point {
  port [a, b, c, d, e]
  compare = [[0,1,1,1,1], [1,0,1,1,1], [1,1,0,1,1], [1,1,1,0,1], [1,1,1,1,0]]
}
case all = [a, b, c, d, e]
read none = [0, 0, 0, 0, 0]
# beat 2: two sums that share c. What they make was made at beat 1 already, of a and d
read r1 = other(compare(turn(turn(c, d), turn(c, a)), all), compare(turn(d, a), all))
prove force(none, 0, r1, 0)
# beat 2: two sums that share b
read r2 = other(compare(turn(turn(b, e), turn(b, c)), all), compare(turn(e, c), all))
prove force(none, 0, r2, 0)
# beat 2: an item and a sum that holds it make the other item of the sum
read r3 = other(compare(turn(a, turn(b, a)), all), compare(b, all))
prove force(none, 0, r3, 0)
# two sums that share nothing are silent: the turn leaves the one as it is
read r4 = other(compare(turn(turn(d, c), turn(b, a)), all), compare(turn(b, a), all))
prove force(none, 0, r4, 0)
# an item and a sum without it are silent too
read r5 = other(compare(turn(turn(c, b), a), all), compare(a, all))
prove force(none, 0, r5, 0)
# but the first beat did make something new: the sum of a and b reads as no item of the start does
read r6 = other(compare(turn(b, a), all), compare(a, all))
refute force(none, 0, r6, 0)
read r7 = other(compare(turn(b, a), all), compare(c, all))
refute force(none, 0, r7, 0)
X
