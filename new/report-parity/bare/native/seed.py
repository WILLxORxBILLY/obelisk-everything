"""Check the original profile turns and a ternary reading of their positive nodes."""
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
    def profile(key,k):
        return "IXZJ"[v[key+"X"][k]+2*v[key+"Z"][k]]

    def sign(a,b):
        check(a!=b and a!="I" and b!="I",(a,b))
        return 1 if a+b in ("XZ","ZJ","JX") else -1

    labels = []
    check(v["hit1"] == v["hit2"] == [1]*8,"positive nodes")
    for k in range(8):
        p,q,r,s = [profile(key,k) for key in "pqrs"]
        a,b = sign(p,q),sign(r,s)
        check([v["rev1"][k],v["rev2"][k]]==[int(a<0),int(b<0)],k)
        tag = (a+b)%3
        check([v[name][k] for name in ["isZero","isOne","isTwo"]]
              ==[int(i==tag) for i in range(3)],k)
        labels.append(profile("end",k)+str(tag))
    check(labels==["Z2","X1","X0","Z0","Z1","X2","X0","Z0"],labels)
    j = json.loads((HERE/"Seed.json").read_bytes())["payload"]["result"]["judgments"][-1]
    check(j["head"]=="covers" and j["evidence"]["collision"]==[0,4],"collision")
    for i,t in enumerate(["XZX","ZXZ","XZZ","ZXX"]):
        print("u v c",*t,"left",labels[i],"right",labels[i+4])
    print("Same inputs and output profile, different readings at rows 0 and 4.")


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Seed"))
        data = (HERE/"SeedRows.lean").read_bytes()
        print(f"{common.sha(data)}  SeedRows.lean")
        run.lean("SeedRows",data,"SeedRows")
    print("PASS")


if __name__ == "__main__":
    main()
