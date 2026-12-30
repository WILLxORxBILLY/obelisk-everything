"""Check all small charts through width three against explicit fibres."""
from itertools import product
from pathlib import Path
import json
import subprocess
import sys


def linear(rows, x):
    return sum(((r & x).bit_count() % 2) << i for i, r in enumerate(rows))


def main(binary):
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    cases=[]
    answers=[]
    for n in range(4):
        for m in range(n+1):
            for rows in product(range(2**n),repeat=m):
                ys=[linear(rows,x) for x in range(2**n)]
                onto=len(set(ys))==2**m
                for b in range(2**m):
                    # All source codes are payloads, since their least copies equal one.
                    cases.append(dict(widths=[n,m],budget=0,edges=[[0,0,1]],
                        charts=[[0,0,list(map(str,rows)),str(b)]],
                        probes=[[0,str(x)] for x in range(2**n)]))
                    answers.append((onto,[y^b for y in ys]))
    request="".join(json.dumps(g)+"\n" for g in cases)
    result=subprocess.check_output([Path(binary).resolve()],input=request.encode())
    passed=rejected=probes=0
    for g,(onto,ys),r in zip(cases,answers,map(json.loads,result.splitlines()),strict=True):
        if not onto:
            assert r=={"error":"target not covered"}
            rejected+=1
            continue
        n,m=g["widths"]
        c=max(1,(2**n)//(2*2**m))
        assert r["equal"] and r["hi"]==["1",str(c)]
        assert int(r["upper"])==2**n+c*2**m
        images=set()
        for y,(z,digit) in zip(ys,r["outcomes"],strict=True):
            # Rust also runs undo on every successful probe.
            assert digit in (0,1) and (int(z)-2**n)//c==y
            assert (z,digit) not in images
            images.add((z,digit))
        passed+=1
        probes+=len(images)
    print(f"{passed} full-rank charts, {probes} exact round trips, {rejected} non-surjective rejections")


if __name__=="__main__":
    main(sys.argv[1])
