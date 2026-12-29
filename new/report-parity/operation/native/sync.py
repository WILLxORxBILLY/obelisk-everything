"""Replay Sync.obl and independently close pairs of simultaneous meanings."""
import importlib.util
from collections import Counter
from functools import reduce
from itertools import combinations, product
from operator import xor
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def pair(a,b):
    return (a.bit_count()*b.bit_count()+(a&b).bit_count())%2


def gate(u,v):
    return pair(u[0],v[0]),pair(u[1],v[1])


def add(u,v):
    return u[0]^v[0],u[1]^v[1]


def verify(v):
    left,right = [1,2,4,8,16],[1,3,6,12,8]
    starts = list(zip(left,right))
    totals = [reduce(xor,r) for r in (left,right)]
    check(totals==[31,0] and v["totalL"]==v["totalR"]==[0]*5,"silent totals")
    for s in range(32):
        if s.bit_count()%2:
            marks = [sum((s&x).bit_count() for x in r)%2 for r in (left,right)]
            check(marks==v["intrinsic"]==[1,0],"intrinsic bit")
    print("Seed totals 31,0. All 16 odd cuts give intrinsic bits 1,0.")

    attained = set(starts)
    while True:
        grew = attained | {add(a,b) for a,b in combinations(attained,2) if gate(a,b)==(1,1)}
        if grew==attained:
            break
        attained = grew
    bank = starts+[add(x,y) for x,y in zip(starts,starts[1:]+starts[:1])]
    check(len(attained)==10 and set(bank)==attained,"joint closure")
    triangles = [(i,(i+1)%5,i+5) for i in range(5)]
    for i,j,k in triangles:
        x,y,z = bank[i],bank[j],bank[k]
        check(all(gate(a,b)==(1,1) and add(a,b)==c for a,b,c in
                  [(x,y,z),(z,x,y),(y,z,x)]),"replenishment")
    counts = Counter()
    for i,j in product(range(10),repeat=2):
        p,q = gate(bank[i],bank[j])
        if i<j:
            counts[p,q] += 1
        together = i!=j and any(i in t and j in t for t in triangles)
        check((v[f"l{i}"][j],v[f"r{i}"][j],v[f"j{i}"][j])==(p,q,p*q),"native pair")
        check(together==p*q,"triangle edges")
    check(counts=={(1,1):15,(1,0):10,(0,1):15,(0,0):5},"classes")
    print("Paired closure",bank)
    print("Unordered distinct pairs: 15 shared, 10 left only, 15 right only, 5 silent.")
    codes = common.rows(v,[f"j{i}" for i in range(5)])
    check(set(codes)=={x for x in range(32) if x.bit_count()==2},"joint signatures")
    check(v["chord0"]==[1,0] and v["second"]==[0,1],"one-sided tests")
    print("The five original roles give all ten weight-two joint signatures.")


def main():
    parser = common.parser()
    parser.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(parser.parse_args(),tmp)
        verify(run.native("Sync"))
        data = (HERE/"SyncRows.lean").read_bytes()
        print(f"{common.sha(data)}  SyncRows.lean")
        run.lean("SyncRows",data,"SyncRows")
    print("PASS")


if __name__ == "__main__":
    main()
