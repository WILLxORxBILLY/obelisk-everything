"""Replay Path, link to GroupCross, and count the retained edges."""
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
    for key,(x,z,p) in dict(X=("10","00",1), Y=("00","11",1), A=("01","00",1),
                            D=("00","10",1), ML=("10","11",0), MR=("01","11",0),
                            EL=("11","11",3), ER=("11","11",3), ratio=("00","00",0)).items():
        word = v[key]
        check((word["x"],word["z"],word["phase"]) == (x,z,p),key)
    check(v["squares"] == [1]*8,"squares")
    print("Intermediate JZ vs ZJ. Both endpoints -iJJ. Ratio +II.")
    for side,total in [("L",11),("R",10)]:
        bits = v["edges"+side]
        check(bits == [a^b for a,b in zip(v["forward"+side],v["backward"+side],strict=True)],side)
        check(len(bits)==15 and sum(bits)==total,side)
        print(side,bits,total,"active pairs")
    check([i for i in range(15) if v["edgesL"][i]!=v["edgesR"][i]]==[12],"D-M")


def main():
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Path"))
        for src,label in [(HERE.parent/"GroupCross.lean","PathGroup"),
                          (HERE/"PathRows.lean","PathRows")]:
            data = src.read_bytes()
            print(f"{common.sha(data)}  {src.name}")
            run.lean(src.stem,data,label)
    print("PASS")


if __name__ == "__main__":
    main()
