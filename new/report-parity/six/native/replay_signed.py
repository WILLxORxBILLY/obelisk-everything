"""Replay TwoLifts.obl after the SixGaps checks.

Use the kernel directory and obelisk-lang executable supplied to replay.py.
Run from this folder or by absolute path. Python 3.10+, Lean 4.36 on PATH.
All group arithmetic below is only for the admitted two-wire real words.
"""
import importlib.util
from itertools import combinations, product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("gap_replay", HERE/"replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
check, Q, B = common.check, common.Q, common.B
ORIGIN = (0,0,0)
MINUS = (0,0,1)


def unpack(w):
    check(w["kind"]=="word" and w["phase"] in (0,2) and w["phase"]==2*w["sign"],w)
    return int(w["x"],2), int(w["z"],2), w["sign"]


def mul(u,v):
    x,z,s = u
    a,b,t = v
    return x^a, z^b, s^t^((z&a).bit_count()%2)


def name(i):
    return "".join(c for j,c in enumerate("LRBC") if i>>j & 1) or "I"


def bit(i,j):
    return i>>j & 1


def split(i):
    return (bit(i,0)&bit(i,1)) ^ (bit(i,2)&bit(i,3))


def examine(prefix,data):
    words = [unpack(data[prefix+name(i)]) for i in range(16)]
    check(words[0]==ORIGIN and len({w[:2] for w in words})==16, prefix)
    squares = Q if prefix=="q" else split
    check(data[prefix+"Squares"]==[squares(i) for i in range(16)],"squares")
    six = [i for i in range(16) if Q(i)]
    check(data[prefix+"OnSix"]==[squares(i) for i in six],"six")
    check(data[prefix+"Orders"]==[B(i,j) for i,j in combinations(six,2)],"orders")
    for i in range(16):
        check(mul(words[i],words[i])==(0,0,squares(i)),(prefix,i))
    for i,j in product(range(16),repeat=2):
        # The concrete representatives are multiplied in L,R,B,C order.
        # Carrying a later label across an earlier one contributes RL' + CB'.
        twist = (bit(i,1)&bit(j,0)) ^ (bit(i,3)&bit(j,2))
        if prefix=="q":
            twist ^= (i&j).bit_count()%2
        uv = mul(words[i],words[j])
        check(uv==mul((0,0,twist),words[i^j]),(prefix,"section",i,j))
        check(uv==mul((0,0,B(i,j)),mul(words[j],words[i])),(prefix,"polar",i,j))
    planes = []
    for domain in [[0,1,2,3],[0,4,8,12]]:
        group = {mul((0,0,s),words[i]) for i in domain for s in (0,1)}
        check(len(group)==8 and all(mul(x,y) in group for x in group for y in group),"closure")
        check(all(mul(x,x) in (ORIGIN,MINUS) for x in group),"central square")
        count = sum(mul(x,x)==MINUS for x in group)
        check(count==(6 if prefix=="q" else 2), "order-four elements")
        planes.append(group)
    left,right = planes
    check(left & right == {ORIGIN,MINUS},"common center")
    check(all(mul(x,y)==mul(y,x) for x in left for y in right),"commuting factors")
    full = {mul(x,y) for x in left for y in right}
    check(len(full)==32 and full=={mul((0,0,s),w) for s in (0,1) for w in words}, "central product")
    print(prefix, "256 signed products and commutator checks. Each named plane has 8 elements,",
          count,"of order four. Factors commute and meet in the two scalars.")
    return words, full


def control(data):
    q, qgroup = examine("q",data)
    d, dgroup = examine("d",data)
    check(qgroup==dgroup,"ambient words")
    for i in range(16):
        l,r,b,c = [bit(i,j) for j in range(4)]
        reverse = (l<<3)|(r<<2)|(b<<1)|c
        image = reverse ^ (15 if i.bit_count()%2 else 0)
        h = (l&r) ^ (b&c) ^ (l&b) ^ (r&c)
        check(q[i]==mul((0,0,h),d[image]), ("index and section change",i))
    print("Same 32 real signed words under reindexing T(reverse(i)) with sign LR + BC + LB + RC.")
    check(unpack(data["qNegL"])==mul(MINUS,q[1]),"negative representative")
    for prefix,first,bank in [("q",q[1],q),("d",d[1],d),("n",mul(MINUS,q[1]),q)]:
        forward = [mul(first,bank[i])[2] for i in [2,4]]
        reverse = [mul(bank[i],first)[2] for i in [2,4]]
        check(data[prefix+"Forward"]==forward and data[prefix+"Reverse"]==reverse, prefix)
        check(data[prefix+"Relative"]==[1,0], "relative signs")
        print(prefix, "raw forward / reverse for LR and LB:", forward, reverse, "relative signs [1, 0]")


def main():
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        # Import the prior checked definitions as modules for WordRows.lean.
        # This script never updates the original SixGaps evidence.
        setting = run.record
        run.record = False
        run.lean("SixGapsCert",(HERE/"SixGaps.cert.lean").read_bytes(),"SixGaps")
        run.lean("GapRows",(HERE/"GapRows.lean").read_bytes(),"GapRows")
        run.record = setting
        control(run.native("TwoLifts"))
        data = (HERE/"WordRows.lean").read_bytes()
        print(f"{common.sha(data)}  WordRows.lean")
        run.lean("WordRows",data,"WordRows")
    print("PASS")


if __name__=="__main__":
    main()
