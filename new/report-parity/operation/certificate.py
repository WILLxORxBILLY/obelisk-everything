"""Generate the finite list of simultaneous products used by Lean and .obl."""
from itertools import combinations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
NAMES = "ABCDE"
SITES = list(combinations(range(6), 2))


def pack(i,j):
    return (1 << i | 1 << j) >> 1


def parse(s):
    return [pack(int(i),int(j)) for i,j in s.split()]


LEFT = parse("03 04 05 12 13 14 23 25 34 35")
RIGHT = parse("03 02 05 12 24 14 23 35 04 34")
START = list(zip(LEFT,RIGHT))
ALL = [pack(*p) for p in SITES]


def hit(x,y):
    return ((x&y).bit_count()+x.bit_count()*y.bit_count())%2


def derive():
    bank = START.copy()
    steps = []
    for i,(x,y) in enumerate(bank):
        for u,v in bank[:i]:
            if hit(x,u) and hit(y,v) and (x^u,y^v) not in bank:
                steps.append(((x,y),(u,v)))
                bank.append((x^u,y^v))
    assert set(bank)==set(product(ALL,repeat=2))
    assert len(steps)==215
    return steps


def source():
    def lines(xs):
        return ",\n  ".join(str(xs[i:i+5])[1:-1] for i in range(0,len(xs),5))
    return """import FiveSpace
namespace Ten
open FiveSpace
-- Generated data. The kernel checks each gate and the complete target list.
def initial : List Z := %s
def edges : List Nat := %s
def steps : List (Z × Z) := [
  %s]
def goal := edges.flatMap fun a => edges.map fun b => (a,b)
set_option maxRecDepth 10000
set_option maxHeartbeats 6000000
theorem covered : check initial steps goal = true := by decide +kernel
#print axioms covered
end Ten
""" % (START, ALL, lines(derive()))


if __name__=="__main__":
    assert source().encode()==(HERE/"Data.lean").read_bytes()
    print("PASS 10 starting pairs, 215 positive products, 225 targets")
