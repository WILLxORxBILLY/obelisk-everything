"""Replay the existing Direct evidence and check ReuseRows.lean with no source writes."""
import argparse
import importlib.util
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("direct", HERE / "direct.py")
direct = importlib.util.module_from_spec(spec)
spec.loader.exec_module(direct)
common, check = direct.common, direct.check


class Replay(common.Replay):
    def evidence(self, name, data):
        if name == "ReuseRows.lean.log":
            print(data.decode(), end="")
        else:
            super().evidence(name, data)


def verify(v):
    total = 0
    print("sign XY YX | Z rows | erased image size | active triples | failures")
    for signed in [0,1]:
        for xy,yx in [(0,0),(1,0),(0,1),(1,1)]:
            rows = [(x+2*y,s*signed,b) for x,y,s,b in
                    zip(v["bx"],v["byY"],v["sign"],v[f"m{xy}{yx}"],strict=True)]
            states = set(rows)
            z = {s for s in states if s[0]==3}
            active = [(s,t) for s,t in product(states,repeat=2) if s[0]!=t[0]]

            def op(s,t):
                i,u,a = s
                j,w,b = t
                check(i!=j,"silent use")
                sign = (u ^ w ^ int((i,j) in [(2,1),(3,2),(1,3)]))*signed
                return i^j, sign, a*b*{(1,2):xy,(2,1):yx}.get((i,j),0)

            def turn(c,s):
                return s if c[0]==s[0] else op(s,c)

            def erase(s):
                if s in z:
                    for _ in range(4):
                        s = turn(rows[0],s)
                return s

            def uses(s):
                return {t:(op(s,t),op(t,s)) for t in states if t[0]!=s[0]}

            image = {erase(s) for s in states}
            check(image=={s for s in states if not (s in z and s[2])},"image")
            check(erase(rows[2])==rows[3] and erase(rows[4])==rows[5],"direct rows")
            for s in states:
                check(erase(s)==(s[0],s[1],0 if s in z else s[2]),"projection")
                check(uses(s)==uses(erase(s)),"later uses")
            for s,t in product(z,repeat=2):
                check((uses(s)==uses(t))==(op(s,rows[0])==op(t,rows[0]))==
                      (erase(s)==erase(t)),"one use")
            failures = 0
            for c,(s,t) in product(states,active):
                p = op(s,t)
                before,after = turn(c,p),op(turn(c,s),turn(c,t))
                check(erase(before)==after,"carrying after erasure")
                check((before!=after)==(c in z and bool(p[2])),"discrepancy")
                failures += before!=after
            count = len(active)*len(states)
            check((failures==0)==(image==states)==(len({op(s,rows[0]) for s in z})==len(z)),
                  "criteria")
            print(signed,xy,yx,len(z),len(image),count,failures)
            total += count
    print("Checked right carrying on",total,"active triples.")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("kernel",type=Path)
    p.add_argument("binary",type=Path)
    p.set_defaults(record=False)
    with TemporaryDirectory() as tmp:
        run = Replay(p.parse_args(),tmp)
        v = run.native("Direct")
        direct.verify(v)
        verify(v)
        for name in ["DirectRows","ReuseRows"]:
            data = (HERE/(name+".lean")).read_bytes()
            print(f"{common.sha(data)}  {name}.lean")
            run.lean(name,data,name)
    print("PASS")


if __name__ == "__main__":
    main()
