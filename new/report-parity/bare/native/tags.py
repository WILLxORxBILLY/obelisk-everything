"""Replay the 14 readings and compare their projections to comparisons.tsv."""
import csv
import importlib.util
import json
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def verify(v):
    names = "XYabcdefghijkl"
    roots = ["XY","YX","Xa","Xb","Ya","Yb","aY","bX","Xc","Yf","ac","bf"]
    terms = dict(X="x",Y="y")
    readings = dict(X=(0,0,0,0),Y=(1,0,1,0))

    def combine(p,q):
        i,s,f,_ = p
        j,t,_,_ = q
        check(i!=j,"silent node")
        return 3-i-j, s^t^int(i==(j+1)%3), f, 1

    for name,(u,w) in zip(names[2:],roots,strict=True):
        terms[name] = f"[{terms[u]},{terms[w]}]"
        readings[name] = combine(readings[u],readings[w])
    rows = [(x+2*y-1,s,f,m) for x,y,s,f,m in
            zip(*(v[k] for k in ["bitX","bitY","sign","first","made"]),strict=True)]
    check(rows==list(readings.values()) and len(set(rows))==14,"representatives")
    goals = json.loads((HERE/"Tags.json").read_bytes())["payload"]["result"]["judgments"]
    hits = [g["evidence"]["collision"] for g in goals if g["head"]=="covers"]
    check(hits==[[0,12],[2,11],[2,10],[0,2]],"native collisions")
    for omitted,(i,j) in zip(["made","first","sign"],hits[:3],strict=True):
        print(omitted,"alone separates",terms[names[i]],terms[names[j]])
    check(v["routeFirst"]==[0,0,1] and v["routeSign"]==[0,0,0] and
          v["routeMade"]==v["routeX"]==v["routeY"]==[1,1,1],"route")
    print("Actor [y,x] at x,y. Held and right route start with x, left route starts with y.")
    normal = {readings[k]:terms[k] for k in names}
    expected = []
    for p in rows:
        for q in rows:
            if p[0]==q[0]:
                continue
            lhs = f"[{normal[p]},{normal[q]}]"
            rhs = normal[combine(p,q)]
            if lhs!=rhs:
                expected.append((lhs,rhs))
    with (HERE.parent/"comparisons.tsv").open() as source:
        found = [(r["lhs"],r["rhs"]) for r in csv.DictReader(source,delimiter="\t")
                 if r["suite"]=="right"]
    check(found==expected and len(found)==118,"right suite")
    print("14 native representatives reproduce the 118 ordered right-suite comparisons.")


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Tags"))
        data = (HERE/"TagsRows.lean").read_bytes()
        print(f"{common.sha(data)}  TagsRows.lean")
        run.lean("TagsRows",data,"TagsRows")
    print("PASS")


if __name__ == "__main__":
    main()
