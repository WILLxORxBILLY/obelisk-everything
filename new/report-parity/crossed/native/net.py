"""Replay the three-site profile turns, OR reading and Net bridge."""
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
    check(v["baseX"] == [0,1,1] and v["baseZ"] == [1,0,1], "X,Z,J order")
    words = ["", "XX", "ZZ", "XXX", "ZZX"]
    length = [2*h+l for h,l in zip(v["hi"], v["lo"], strict=True)]
    check(length == list(map(len,words)), "length")
    check(v["support"] == [int("X" in w) for w in words], "moved Z")
    judgments = json.loads((HERE/"Net.json").read_bytes())["payload"]["result"]["judgments"]
    collisions = [j["evidence"]["collision"] for j in judgments if j["head"]=="covers"]
    check(collisions == [[1,2],[3,4]], "before and after common X")
    print("Rows empty, XX, ZZ, XXX, ZZX. Lengths",length,"support at Z",v["support"])
    print("Native collisions at zero-based rows",collisions)


def main():
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Net"))
        for src,label in [(HERE/"../../futures/Future.lean","NetFuture"),
                          (HERE.parent/"Net.lean","NetTheorem"),
                          (HERE/"NetRows.lean","NetRows")]:
            data = src.read_bytes()
            print(f"{common.sha(data)}  {src.name}")
            run.lean(src.stem,data,label)
    print("PASS")


if __name__ == "__main__":
    main()
