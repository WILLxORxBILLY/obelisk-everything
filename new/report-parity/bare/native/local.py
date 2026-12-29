"""Check the original profile turns and the two seed actors."""
import importlib.util
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def verify(v):
    bank = [(x+2*y,b) for x,y,b in zip(v["bx"],v["bY"],v["mark"],strict=True)]
    check(len(set(bank))==6,"six readings")
    check(v["tx"]==v["jx"] and v["ty"]==v["jy"],"same profile")
    check(v["before"]==[0,0,1,1] and v["after"]==[0,0,0,0],"bits")
    print("Actors X, Y, X*Y, Y*X at the ordered pair X,Y.")
    print("Turn the product",v["before"],"turn the makers",v["after"])


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Local"))
        data = (HERE/"LocalRows.lean").read_bytes()
        print(f"{common.sha(data)}  LocalRows.lean")
        run.lean("LocalRows",data,"LocalRows")
    print("PASS")


if __name__ == "__main__":
    main()
