"""Replay Direct.obl and check the eight readings against the dictionary."""
import importlib.util
import json
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE
check = common.check


def verify(v):
    check(v["qA"] == v["qU"] and v["qB"] == v["qV"],"full word comparisons")
    check(v["relative"] == [0,0,1,1],"relative signs")
    js = json.loads((HERE/"Direct.json").read_bytes())["payload"]["result"]["judgments"]
    check([j["evidence"]["collision"] for j in js if j["head"]=="covers"] ==
          [[2,3],[4,5]], "directness collisions")
    print("keep sign | XY YX | states | active pairs | order-sensitive | seed failures | all failures on each side")
    for signed in [0,1]:
        for xy,yx in [(0,0),(1,0),(0,1),(1,1)]:
            bank = [(x+2*y,s*signed,b) for x,y,s,b in
                    zip(v["bx"],v["byY"],v["sign"],v[f"m{xy}{yx}"],strict=True)]
            check((bank[2]!=bank[3],bank[4]!=bank[5])==(xy,yx),"pattern")
            states = set(bank)
            active = [(u,t) for u,t in product(states,repeat=2) if u[0]!=t[0]]

            def read(u,t):
                i,s,a = u
                j,r,b = t
                bit = a*b*{(1,2):xy,(2,1):yx}.get((i,j),0)
                return 6-i-j, signed*(s ^ r ^ int(i==j%3+1)), bit

            check(all(read(u,t) in states for u,t in active),"closure")
            order = sum(read(u,t)!=read(t,u) for u,t in active)
            failures,seeds = [0,0],0
            for side,c in product([0,1],states):
                def turn(u):
                    if c[0]==u[0]:
                        return u
                    return read(c,u) if side else read(u,c)
                for u,t in active:
                    delta = turn(read(u,t)) != read(turn(u),turn(t))
                    check(delta == (c[0]==3 and read(u,t)[2]==1),"crossing difference")
                    failures[side] += delta
                    seeds += delta and c in bank[:2]
            check(not seeds and failures[0]==failures[1],"seed tests")
            print(signed,xy,yx,len(states),len(active),order,seeds,failures[0])


def main():
    p = common.parser()
    p.description = __doc__
    args = p.parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args,tmp)
        verify(run.native("Direct"))
        data = (HERE/"DirectRows.lean").read_bytes()
        print(f"{common.sha(data)}  DirectRows.lean")
        run.lean("DirectRows",data,"DirectRows")
    print("PASS")


if __name__ == "__main__":
    main()
