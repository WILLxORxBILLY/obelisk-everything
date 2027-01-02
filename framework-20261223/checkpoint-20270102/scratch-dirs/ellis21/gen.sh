#!/bin/bash
# Writes A1 (text only; obelisk-lang decides every judgment). One pair. Ports made by firing, and what they mean by twos.
cat > A1_ports_by_twos.obl <<'X'
# A1. One pair, x and j. Each item is written pPQ: made from P times x and Q times j.
model Pair {
  port [p10, p01]
  compare = [[0, 1], [1, 0]]
}
n0 = other(p10, p10)
read zero = n0
p11 = produce(p10, p01)
p12 = produce(p11, p01)
p21 = produce(p11, p10)
p31 = produce(p21, p10)
p52 = produce(p21, p31)
# by twos the port (1, 2) is x
a = other(p12, p10)
read ra = a
prove force(zero, 0, ra, 0)
# (2, 1) is j
b = other(p21, p01)
read rb = b
prove force(zero, 0, rb, 0)
# (3, 1) is [x, j]
c = other(p31, p11)
read rc = c
prove force(zero, 0, rc, 0)
# (5, 2) is x
d = other(p52, p10)
read rd = d
prove force(zero, 0, rd, 0)
# and the three meanings are three
e = other(p10, p01)
read re = e
refute force(zero, 0, re, 0)
X
