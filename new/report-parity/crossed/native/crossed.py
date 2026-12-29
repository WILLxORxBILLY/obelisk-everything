"""Replay Crossed.obl and a 64-triple check with the original dictionary."""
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
    # Read the native result. No simulator for turn or braid.
    def columns(names, expected):
        for name in names.split():
            check(v[name] == expected, (name, v[name]))

    columns("leftX rightX parityL", [0,1,0,1])
    columns("leftZ rightZ parityR nextZ", [0,1,1,0])
    columns("hitX nextJ parityGap", [0,0,1,1])
    columns("hitZ", [0,1,0,1])
    columns("firstL firstR", [0,1,1,1])
    for i, name in enumerate("IXZJ"):
        endpoint = "IXZJ"[v["leftZ"][i] + 2*v["leftX"][i]]
        print(name, "->", endpoint, "hits L,R",
              (v["hitX"][i],v["nextZ"][i]), (v["hitZ"][i],v["nextJ"][i]),
              "parities", v["parityL"][i], v["parityR"][i])
    columns("firstHits markPlus shownPlus", [1,0])
    columns("lastHits endB extra extA extB", [1,1])
    columns("endA shown", [0,0])
    columns("mark", [0,1])
    print("At Z, parity AND current X answer", v["shown"], "then common Z", v["shownPlus"])
    for key, value in dict(I=0,J=3,K=2,actorL=2,actorR=1).items():
        check(v[key]["coord"] == value, key)
    check([s["name"] for s in v["slots"]] == ["Z","X"], "slots")
    for key, coords in [("crossing",[3,2]),("crossing2",[1,3])]:
        check([s["coord"] for s in v[key]] == coords, key)
    columns("viewNow signNow", [0,0])
    columns("slotNow", [1,1])
    columns("viewLater slotLater signAfterX signAfterJ", [1,0])
    print("Actor sum, slot head and raw word signs each split after their displayed common suffix.")
    for name, code in dict(xz="+J",zj="-X",xj="+Z",jz="+X",xjx="-J",jzx="+I",
                           xjj="-X",jzj="+Z",wi="+I",wx="+X",wz="+Z",wj="+J",
                           mi="-I",mx="-X",mz="-Z",mj="-J").items():
        w = v[name]
        n = "IXZJ".index(code[1])
        s = int(code[0]=="-")
        check((int(w["x"]),int(w["z"]),w["sign"],w["phase"]) == (n%2,n//2,s,2*s), name)
    columns("rawSigns", [0,0,0,0,1,1,1,1])
    judgments = json.loads((HERE/"Crossed.json").read_bytes())["payload"]["result"]["judgments"]
    comp, reuse = judgments[-2:]
    check(comp["head"] == "compile" and reuse["head"] == "reuse" and
          reuse["verdict"] == "refuted" and comp["evidence"]["is_reversible"], "word actions")
    classes = comp["evidence"]["class_of"]
    check(classes == [0,0,1,1,2,2,3,3], classes)
    print("Native future sign classes for +I,+X,+Z,+J,-I,-X,-Z,-J", classes)


def main():
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Crossed"))
        data = (HERE/"CrossedRows.lean").read_bytes()
        print(f"{common.sha(data)}  CrossedRows.lean")
        run.lean("CrossedRows",data,"CrossedRows")
        print("64 ordered plane triples. Equal endpoints, equal any-hit answers, 12 parity splits.")
    print("PASS")


if __name__ == "__main__":
    main()
