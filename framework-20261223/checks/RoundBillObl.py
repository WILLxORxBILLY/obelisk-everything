#!/usr/bin/env python3
"""Writes checks/obl/79a_one_record_two_bills.obl (step 248; Maldacena session, Jan 1, 2027): the 92 things of the bare pair's
round end 3 under H-all (squares -1), in the order they are made (depth, then first maker, then second). Run it again to check
that the committed file is what it writes: python3 RoundBillObl.py --check"""
import os, sys
def B1(u, v): return ((u & 1) & (v >> 1 & 1)) ^ ((u >> 1 & 1) & (v & 1))
def beta(u, v): return ((u & 1) & (v & 1)) ^ ((u >> 1 & 1) & (v >> 1 & 1)) ^ ((u >> 1 & 1) & (v & 1))
# a thing: (meaning, sign, acts, depth, first maker's acts, second maker's acts)
things = [(1, 0, 0, 0, 0, 0), (2, 0, 0, 0, 0, 0)]; last = list(range(2))
for d in range(1, 4):
    new = []
    for i, a in enumerate(things):
        for j, b in enumerate(things):
            if (i in last or j in last) and B1(a[0], b[0]):
                new.append((a[0] ^ b[0], a[1] ^ b[1] ^ beta(a[0], b[0]), a[2] + b[2] + 1, d, a[2], b[2]))
    last = list(range(len(things), len(things) + len(new))); things += new
assert len(things) == 92
def read(name, vals): return f"read {name} = [{','.join(str(int(v)) for v in vals)}]"
reads = [read("one", [1] * 92), read("start", [t[3] == 0 for t in things]), read("rd1", [t[3] <= 1 for t in things]),
         read("rd2", [t[3] <= 2 for t in things]), read("mx", [t[0] & 1 for t in things]), read("my", [t[0] >> 1 & 1 for t in things]),
         read("sgn", [t[1] for t in things]), read("big", [t[2] >= 4 for t in things]),
         read("a0", [t[2] & 1 for t in things]), read("a1", [t[2] >> 1 & 1 for t in things]), read("a2", [t[2] >> 2 & 1 for t in things]),
         read("f0", [t[4] & 1 for t in things]), read("f1", [t[4] >> 1 & 1 for t in things]),
         read("s0", [t[5] & 1 for t in things]), read("s1", [t[5] >> 1 & 1 for t in things])]
text = f"""# Step 248. Billy, Jan 1: "Bill in forced rounds" (the framework session's question: under H-all, is there one bill, read at a round end?).
# The bare pair x, y (xy = -yx, squares -1) under H-all: every act of two that are other is done, both orders. Round end d = the things
#   of depth at most d (audit 14a, clock-free): 4, 12, 92 things, so the round bill is 2, 10, 90 acts.
# Cases: the 92 things of round end 3, in the order they are made. Reads: start; rd1, rd2 = in round end 1, 2; mx, my = meaning bits;
#   sgn = the sign; big = the thing's own word has 4 acts or more; a0 a1 a2 = bits of its number of acts; f0 f1, s0 s1 = bits of the
#   acts of its first and second maker.
# Lean: checks/RoundBill.lean (record_misses_word: [[[x, y], x], x] and [[[x, y], x], [y, [x, y]]], 3 acts and 5, same record).
# Written by checks/RoundBillObl.py. With one read, the number in a judgment is its value.
model Bills {{ case [{', '.join('t' + str(k) for k in range(92))}] }}
""" + "\n".join(reads) + """
# the round-end record (meaning, sign, depth) does not fix the bill of a thing's own word
refute covers([start, rd1, rd2, mx, my, sgn], big)
refute covers([start, rd1, rd2, mx, my, sgn], a1)
# (the parity of the acts it does fix: 3 and 5 are both odd)
prove covers([start, rd1, rd2, mx, my, sgn], a0)
# the per-act record does: the makers' acts fix it (one act more than theirs together)
prove covers([start, f0, f1, s0, s1], a0)
prove covers([start, f0, f1, s0, s1], a1)
prove covers([start, f0, f1, s0, s1], a2)
# within round end 2 every word has at most 2 acts; only round end 3 holds words of 4 or more
prove force(rd2, 1, big, 0)
prove force(rd2, 0, big, "free")
"""
path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "obl", "79a_one_record_two_bills.obl")
if "--check" in sys.argv:
    ok = open(path).read() == text; print("79a_one_record_two_bills.obl is as written by RoundBillObl.py:", ok); sys.exit(0 if ok else 1)
open(path, "w").write(text); print("written", path)
