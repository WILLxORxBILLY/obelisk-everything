"""Replay Round.obl. Check the two cyclic readings on all positive pairs."""
import importlib.util
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def native_rows(v):
    def tag3(k):
        return v[k]["coord"] - 1

    def tag4(k):
        w = v[k]
        check(w["x"] == w["z"] == "0", k)
        return w["phase"]

    check([v[k]["coord"] for k in ("Z","C","XC","YC","L","R","back")] ==
          [3,3,2,1,3,3,1], "base turns")
    check(v["orientation"] == [0,1,1,0,1,0] and v["active"] == [1]*6 and
          v["held"]==[0], "routing")
    check(v["relativeSigns"] == [0]*3+[1]*3, "relative signs")
    for m,tag,want in [(3,tag3,[1,2,0,2,0,0]), (4,tag4,[0,1,0,3,2,0])]:
        results = [tag(k+str(m)) for k in ("uv","c","xc","yc","r","back")]
        check(results==want,m)
        print("mod",m,"at c = Y * X, labels for L,R",results[0],results[4])
    check([tag3("t"+str(i)) for i in range(1,7)]==[1,1,0,2,2,0], "ternary period")
    check([tag4("f"+str(i)) for i in range(1,9)]==[0,1,3,2,2,3,1,0], "four phases")


def census(m):
    states = list(product(range(3), range(m)))
    pairs = [(u,v) for u,v in product(states,repeat=2) if u[0]!=v[0]]

    def fold(u,v):
        (i,r),(j,s) = u,v
        if i==j:
            return u
        rev = int((i+1)%3 != j)
        offset = 1+rev if m==3 else rev
        return 3-i-j, (offset-r-s)%m

    bad = 0
    for u,v in pairs:
        w = fold(u,v)
        check(fold(v,w)==u and w!=fold(v,u), (u,v))
        for c in states:
            left,right = fold(w,c),fold(fold(u,c),fold(v,c))
            d = next(p for p in (u,v,w) if p[0]==c[0])
            check(left[0]==right[0] and
                  (right[1]-left[1]-2*(c[1]-d[1]))%m==0, (u,v,c))
            bad += left!=right
    check(bad=={3:324,4:576}[m], m)
    print(f"mod {m}, {len(pairs)} active pairs, exact defect on every triple. "
          f"Carry failures {bad}/{len(pairs)*len(states)}.")


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        native_rows(run.native("Round"))
        for m in [3,4]:
            census(m)
        data = (HERE/"RoundRows.lean").read_bytes()
        print(f"{common.sha(data)}  RoundRows.lean")
        run.lean("RoundRows",data,"RoundRows")
    print("PASS")


if __name__ == "__main__":
    main()
