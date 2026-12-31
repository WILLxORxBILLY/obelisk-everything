"""Report 13. Native witness computation. Replay adapted from Report 12."""
import argparse
from collections import Counter
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/"native"))
sys.path.insert(0,str(HERE.parents[1]/"replace"))
import replay
from replay import check,sha
from examples import Bank
from syntax import parse,bits,gamma
BIN="b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PINS=dict(Select="6ce489bf8a55aa1e63b69a2aaead807fad483f63102f7983ded0dbb2c3e0e706")

def controls(values):
    receipts=[]
    for i,(a,b,c,d) in enumerate(product([0,1],repeat=4)):
        table=[a,b,c,d]
        row=c if a!=c else int(d>b)
        col=1-table[2*row]
        first=table[2*row]
        second=table[2*row+1]
        ok=max(table)
        assert table[2*row+col]==ok
        case=dict(a=a,b=b,c=c,d=d,one=1,t=a^c,u=d*(1-b),row=row,first=first,second=second,
                  col=col,win=ok,anyL=max(a,b),anyR=max(c,d),possible=ok,error=0,bad=ok*(1-a),empty=0)
        assert {k:v[i] for k,v in values.items()}==case
        # Disclosed two-variable gate stream including both failed and successful assignments.
        K=Bank(2)
        g=K.gate
        def mux(x,i,j):return K.xor(i,g(x,K.xor(i,j)))
        en=mux(0,mux(1,2+a,2+b),mux(1,2+c,2+d))
        rec=K.encode(en,[(list(map(int,bits(j,2))),s) for j,s in enumerate(table)])
        receipts.append(dict(**case,source=rec))
    print("16 full disclosures, 64 complete evaluations, 15 nonempty witnesses, one genuine failure")
    return receipts

def run(args,name):
    binary=args.binary.resolve()
    path=HERE/(name+".obl")
    check(sha(path.read_bytes())==PINS[name],"source pin")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        values=test.native(name)
        export=Path(d)/(name+".lean")
        payload=json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof=payload["result"].pop("lean_kernel")
        baseline=json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload==baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence(name+".raw.lean",raw)
        judgments=payload["result"]["judgments"]
        counts=Counter((j["mode"],j["head"]) for j in judgments)
        check(counts=={("prove","force"):9,("prove","covers"):2,("refute","covers"):3,
                       ("prove","build"):2,("refute","build"):2},counts)
        check([j["evidence"]["gates_used"] for j in judgments if j["mode"]=="prove"
               and j["head"]=="build"]==[1,1],"budget")
        n=len(judgments)
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    values=run(args,"Select")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        test.evidence("fixtures.json",(json.dumps(controls(values),indent=2)+"\n").encode())

    print("PASS")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
