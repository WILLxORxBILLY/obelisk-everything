"""Check the original profile turns and the two-bit fourth-power witness."""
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
    check(v["odd"]==v["cross"]==[1,0] and v["even"]==[0,1], "relative signs")
    check(v["A"]["coord"]==v["B"]["coord"]==3 and v["hold"]==[0], "first stage")
    check(v["L"]["coord"]==v["R"]["coord"]==1, "meaning")
    check(v["sign"]==[0,0] and v["extra"]==[1,0], "root bits")
    check(v["backA"]["coord"]==v["backB"]["coord"]==3, "third profile")
    check(v["afterSign"]==[1,0] and v["afterExtra"]==[0,0], "return bits")
    rows = json.loads((HERE/"Fourth.json").read_bytes())["payload"]["result"]["judgments"]
    check([j["evidence"]["collision"] for j in rows if j["head"]=="covers"]==[[0,1]],"collision")
    print("(Y*X)*Y = X01. Y*(X*Y) = X00. Y*((Y*X)*Y) = Z10, while Y*X = Z11.")
    for i,side in enumerate(["left","right"]):
        orbit = ["X00"]
        for n in range(1,5):
            m = "IXYZ"[v["p"+str(n)]["coord"]]
            s,t = (v["odd"][i],)*2 if n==1 else (v["s"+str(n)][i],v["t"+str(n)][i])
            orbit.append(f"{m}{s}{t}")
        check(len(set(orbit[:4]))==4 and orbit[-1]==orbit[0], side)
        print("Y on the",side,*orbit)


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Fourth"))
        data = (HERE/"FourthRows.lean").read_bytes()
        print(f"{common.sha(data)}  FourthRows.lean")
        run.lean("FourthRows",data,"FourthRows")
    print("PASS")


if __name__ == "__main__":
    main()
