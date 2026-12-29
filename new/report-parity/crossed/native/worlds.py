"""Check both native Worlds tables against the supplied two-plane realization."""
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


def verify(v):
    # Two-wire vectors as tuples of masks (x,z). The first wire has weight one.
    X, Y, A, D = (1,0), (0,3), (2,0), (0,1)
    seeds = [X,Y,A,D]

    def vector(n):
        x, z = 0, 0
        for i,(u,w) in enumerate(seeds):
            if n & (1 << i):
                x, z = x ^ u, z ^ w
        return x,z

    def B(p,q):
        return ((p[0] & q[1]) ^ (p[1] & q[0])).bit_count() % 2

    check(len({vector(i) for i in range(16)})==16, "seed basis")
    check(v["activity"]==[0,1,1,1,1] and v["meetD"]==[1,0], "comparisons")
    for name,n in dict(crossed=1,midL=3,midR=6,endL=7,endR=7).items():
        check(v[name]["coord"]==n and v[name]["answers"]==[B(vector(n),s) for s in seeds],name)
    print("Silent T_A X = X. Four active target comparisons. Both endpoints X+Y+A.")
    tables = []
    pairs = list(combinations(range(6),2))
    for side,mid,total in [("L",3,11),("R",6,10)]:
        items = seeds + [vector(mid),vector(7)]
        rows = [v[k+side] for k in "XYADME"]
        check(len(set(items))==6 and len({tuple(r) for r in rows})==6, side)
        check(rows==[[B(u,w) for w in items] for u in items],side)
        count = sum(rows[i][j] for i,j in pairs)
        check(count==total,side)
        print(side,"XYADME",["".join(map(str,r)) for r in rows],count,"active unordered pairs")
        tables.append(rows)
    left,right = tables
    check([(i,j) for i,j in pairs if left[i][j]!=right[i][j]]==[(3,4)],"changed edge")
    print("Only D-M differs. Present on the left, absent on the right.")


def main():
    parser = common.parser()
    parser.description = __doc__
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Worlds"))
        data = (HERE/"WorldRows.lean").read_bytes()
        print(f"{common.sha(data)}  WorldRows.lean")
        run.lean("WorldRows",data,"WorldRows")
    print("PASS")


if __name__ == "__main__":
    main()
