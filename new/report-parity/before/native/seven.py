"""Replay the seven-port path, then use X as an eighth probe and actor."""
import importlib.util
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def row(n,s):
    # Neighbours on the path. The low bit is A.
    return ((s<<1) ^ (s>>1)) & ((1<<n)-1)


def closure(n):
    active = {1<<i for i in range(n)}
    while True:
        grown = active | {a^b for a,b in combinations(active,2)
                          if (row(n,a)&b).bit_count()%2}
        if grown==active:
            break
        active = grown
    intervals = [((1<<w)-1)<<j for w in range(1,n+1) for j in range(n+1-w)]
    check(active==set(intervals),"positive closure")
    return intervals


def verify(v):
    before,after = closure(7),closure(8)
    probes = "abcdefg"
    old = common.rows(v,["q"+a for a in probes])
    check(old==[row(7,s) for s in before] and len(set(old))==28,"old rows")
    x = [s>>6 & 1 for s in before]
    check(x==v["qx"]==v["decoder"],"native decoder")

    # Count old seed subsets which distinguish every pair needing
    # different new answers. This tests fixed seed subsets only.
    gaps = {old[i]^old[j] for i,j in combinations(range(28),2) if x[i]!=x[j]}
    winners = [m for m in range(128) if all(m & d for d in gaps)]
    check([m for m in winners if m.bit_count()<=4]==[120],"smallest seed subset")
    print("28 distinct old rows. The unique smallest fixed seed subset for X is D,E,F,G.")

    check(v["annihilator"]==[0]*7+[1],"radical exposed")
    check([s for s in range(128) if row(7,s)==0]==[0,85],"old radical")
    check(all([(old_i&s).bit_count()%2 for old_i in old]!=x for s in range(128)),
          "no old XOR query")
    print("No fit among 128 old XOR masks. Old radical masks 0,85.")

    twins = common.rows(v,["t"+a for a in probes])
    check(twins==[2,2] and v["tx"]==[0,1],"A versus C+E+G")
    check(84 not in before and 84 not in after,"missing mask")
    bank = after+[84]
    check(common.rows(v,["x"+a for a in "ABCDEFGX"])==bank,"recovered masks")
    grown = common.rows(v,["b"+a for a in probes+"x"])
    check(grown==[row(8,s) for s in bank] and len(set(grown))==37,"separate rows")
    charge = [(s.bit_count()+(s&(s>>1)).bit_count())%2 for s in bank]
    check(charge==v["charge"]==[1]*37,"charge")
    print("A and C+E+G share old row 2. Extended rows 2 and 130.")
    print("With X active, 36 reached rows. The charged row 130 remains absent.")


def main():
    p = common.parser()
    p.description = __doc__
    with TemporaryDirectory() as tmp:
        run = common.Replay(p.parse_args(),tmp)
        verify(run.native("Seven"))
        data = (HERE/"SevenRows.lean").read_bytes()
        print(f"{common.sha(data)}  SevenRows.lean")
        run.lean("SevenRows",data,"SevenRows")
    print("PASS")


if __name__ == "__main__":
    main()
