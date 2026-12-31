"""The .obl programs written out inside the Dec 21 transcripts, run through my own evaluator (my script).
Each program is copied here from a reconstruction or archive file (cited below); all are verbatim except two fragments whose
missing declarations follow from the surrounding text, completed as marked. Duplicates (the same program in several
files) are kept once. One-line fragments whose names are defined elsewhere are not included. The fragments that use r01 to
r23, direction, ac and bd come from the collection's Direction.obl (1-obl-language/20261222-repo-obelisk-obl-foundations/
obl-direction-29580/), which obl_eval2.py already evaluates with the rest of the collection. This script writes each
program to a temporary folder outside the repo and runs checks/obl_eval2.py on it."""
import os, sys, subprocess, tempfile, re
HERE = os.path.dirname(os.path.abspath(__file__))
PROGRAMS = [
 [
  "02-current/Midnight-foundation-excerpts-sprint30.md, line 89 (master zip)",
  "verbatim",
  "read a = [0,0,1,1]\nread b = [0,1,0,1]\n\nread difference = other(a,b)\nread joint = change(a,b)\n\nprove force(difference, 1, joint, 0)\nprove force(difference, 0, joint, \"free\")\n\nrefute covers(difference, joint)\n"
 ],
 [
  "06-sprint30b/Fork-0118-to-0124-contact-permission.md, line 132 (master zip; Junction.obl)",
  "verbatim",
  "model Junction {\n  port [A = [1,0], B = [0,1], C = [1,1]]\n}\n\nline ab = line(A,B)\nline cb = line(C,B)\nline ac = line(A,C)\nline bc = line(B,C)\n\ncase inputs = [ab,cb,ac]\n\nread seesB = compare(B,inputs)\nread seesC = compare(C,inputs)\n\nprove compose(ab,bc)\nrefute compose(cb,bc)\nrefute compose(ac,bc)\n\nrefute reuse(inputs,seesB,[compose(bc)])\nprove reuse(inputs,[seesB,seesC],[compose(bc)])\n"
 ],
 [
  "09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, line 578 (master zip; TwoBits)",
  "verbatim",
  "model TwoBits {\n    case [ff, ft, tf, tt]\n}\n\nread a = [0,0,1,1]\nread b = [0,1,0,1]\n\nread difference = other(a,b)\nread joint = change(a,b)\n\nprove force(difference, 1, joint, 0)\nprove force(difference, 0, joint, \"free\")\n\nrefute covers(difference, joint)\n"
 ],
 [
  "13-sprint30i/archive-matched-spans/G01164.md, line 67 (3.26 GB set; Both)",
  "verbatim",
  "model Both {\n port [A,B,C,D]\n compare([[A,B],[B,C],[C,D]])\n}\n\nline ab = line(A,B)\nline bc = line(B,C)\nline cd = line(C,D)\n\nprove compose(ab,bc)\nprove compose(bc,cd)\n\ng = compare\nb_to_c = turn(B,C,compare)\nc_to_b = turn(C,B,compare)\n"
 ],
 [
  "06-sprint30b/Fork-0118-to-0124-contact-permission.md, line 714 (master zip)",
  "with x, y, z declared as three independent bits (my completion)",
  "read x = [0,0,0,0,1,1,1,1]\nread y = [0,0,1,1,0,0,1,1]\nread z = [0,1,0,1,0,1,0,1]\nread lhs = other(x,y)\nread rhs = other(y,z)\nread result = other(lhs,rhs)\nread target = other(x,z)\n\nprove covers([lhs,rhs],target)\nrefute covers(lhs,target)\nrefute covers(rhs,target)\n"
 ],
 [
  "06-sprint30b/Fork-0527-to-0547-reconstruction.md, lines 584 and 598 (master zip)",
  "with source = srcBit, dest = dstBit, high = fused = other(srcBit, dstBit) (my completion, from the arc's F07: high is a XOR b)",
  "read srcBit = [0,0,1,1]\nread dstBit = [0,1,0,1]\nread source = srcBit\nread dest = dstBit\nread high = other(srcBit,dstBit)\nread fused = other(srcBit,dstBit)\nrefute covers([source],high)\nrefute covers([dest],high)\n\nprove covers([srcBit,dstBit],high)\n\nprove force(fused,0,high,0)\nprove force(fused,1,high,1)\nprove build([srcBit,dstBit],[high],0)\n"
 ],
 [
  "01-previous/exact-archive/language-fork.md, line 595 (master zip)",
  "verbatim",
  "model Derivation {\n    case [ff,ft,tf,tt]\n}\n\nread a = [0,0,1,1]\nread b = [0,1,0,1]\n\nread both = change(a,b)\nread difference = other(a,b)\n\nprove covers([a,b],both)\n\nrefute covers(difference,both)\n"
 ],
 [
  "06-sprint30b/exact-pinned/obelisk-obl-foundations/obl-complete-edition/Foundations.md, line 593 (master zip)",
  "verbatim",
  "prove switch(1, [[1, 1, 1], [-1, -1, -1]])\n"
 ],
 [
  "06-sprint30b/exact-pinned/obelisk-obl-foundations/obl-complete-edition/Foundations.md, line 784 (master zip)",
  "verbatim",
  "model Adder {\n    case [fff, fft, ftf, ftt, tff, tft, ttf, ttt]\n}\nread a = [0,0,0,0,1,1,1,1]\nread b = [0,0,1,1,0,0,1,1]\nread c = [0,1,0,1,0,1,0,1]\nread u = other(a,b)\nread sum = other(u,c)\nread direct = other(change(a,b),change(u,c))\nread v = other(a,c)\nread carry = other(a,change(u,v))\nread unit = [1,1,1,1,1,1,1,1]\nread expectCarry = [0,0,0,1,0,1,1,1]\nread expectSum = [0,1,1,0,1,0,0,1]\nprove force(unit,1,other(sum,expectSum),0)\nprove force(unit,1,other(direct,expectCarry),0)\nprove force(unit,1,other(carry,expectCarry),0)\nrefute covers(sum,carry)\nprove covers([sum,carry],direct)\nrefute covers([sum,carry],a)\nrefute build([a,b,c],[sum,carry],0)\nprove build([a,b,c],[sum,carry],1)\n"
 ]
]
ok = True; tot = held = 0
for src_, how, text in PROGRAMS:
    with tempfile.TemporaryDirectory() as td:
        open(os.path.join(td, "P.obl"), "w").write(text)
        out = subprocess.run([sys.executable, "-I", os.path.join(HERE, "obl_eval2.py"), td], capture_output=True, text=True, timeout=300).stdout
    m = re.search(r"TOTAL evaluated (\d+), hold (\d+), do not hold (\d+), skipped (\d+)", out)
    ev, ho, no, sk = map(int, m.groups())
    tot += ev; held += ho; ok &= (no == 0 and sk == 0 and ev == ho and ev > 0)
    print(f"{src_} [{how}]: evaluated {ev}, hold {ho}, do not hold {no}, skipped {sk}")
print(f"all {tot} judgments of the transcript programs hold: {ok and held == tot}")
print("PASS" if ok else "FAIL")
