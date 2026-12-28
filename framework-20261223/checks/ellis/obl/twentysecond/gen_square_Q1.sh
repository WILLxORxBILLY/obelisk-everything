#!/bin/bash
# Writes Q1 (text only; obelisk-lang decides every judgment). One pair. By twos, the counts of a port and its opposite add up to size times weight.
cat > Q1_adds_to_the_whole.obl <<'X'
# Q1. One pair. The opposite of x is j, the opposite of j is x, and by twos y is its own opposite.
model Pair {
  port [x, j]
  compare = [[0, 1], [1, 0]]
}
y = produce(x, j)
case replies = [x, j, y]
read cx = compare(x, replies)
read cj = compare(j, replies)
read cy = compare(y, replies)
read none = [0, 0, 0]
# asked at x: the replies x, j, y weigh 1, 1, 0 (by twos: 1, 1, 2)
read sx = other(cx, cj)
read vx = [1, 1, 0]
read dx = other(sx, vx)
prove force(none, 0, dx, 0)
# asked at j: the same weights
read sj = other(cj, cx)
read dj = other(sj, vx)
prove force(none, 0, dj, 0)
# asked at y: its size is 2, so by twos all counts are 0
read sy = other(cy, cy)
prove force(none, 0, sy, 0)
X
