"""Replay the four equality tests on all 16 projections of the 14 tags."""
import importlib.util
from itertools import product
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
    t = json.loads((HERE/"Tags.json").read_bytes())["payload"]["result"]["values"]
    rows = list(zip(*(t[k] for k in ("bitX","bitY","sign","first","made")),strict=True))
    sizes = []
    for s,f,u,w in product(range(2),repeat=4):
        def project(row):
            x,y,sign,first,made = row
            return (x,y,s*sign,f*first,u*x*(1-made),w*y*(1-made))
        images = list(map(project,rows))
        diff = [int(images[i]!=images[j]) for i,j in [(2,10),(2,11),(0,12),(1,13)]]
        check(diff==v[f"d{s}{f}{u}{w}"]==[s,f,u,w],diff)
        size = len(set(images))
        check(size==3*2**(s+f)+u+w, (diff,size))
        sizes.append(size)
    print("Four equality tests distinguish sixteen projections, binary order S F U V.")
    print("Projected sizes",sizes)


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Flags"))
        # Dependencies are read only, even when recording the new evidence.
        run.record = False
        for file,module,label in [("Tags.cert.lean","TagsCert","Tags"),("TagsRows.lean","TagsRows","TagsRows")]:
            data = (HERE/file).read_bytes()
            print(f"{common.sha(data)}  {file}")
            run.lean(module,data,label)
        run.record = args.record
        data = (HERE/"FlagsRows.lean").read_bytes()
        print(f"{common.sha(data)}  FlagsRows.lean")
        run.lean("FlagsRows",data,"FlagsRows")
    print("PASS")


if __name__ == "__main__":
    main()
