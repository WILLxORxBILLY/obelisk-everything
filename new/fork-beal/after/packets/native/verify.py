"""Report 14. Native site acquisition. Replay adapted from Report 13."""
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
import replay
from replay import check,sha
BIN="b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PINS=dict(Receipt="02fba314bd12b8d08468d2fa6aba98129ff4e4b9361e25761918116eb06cad7c")

def controls(values):
    receipts=[]
    assert values["on"]["answers"] == [1,1,0,1]
    assert values["back"] == values["bypass"] and values["back"]["answers"] == [1,0,0,1]
    for i,(a,b,c,d) in enumerate(product([0,1],repeat=4)):
        x,y=a*b,c*d
        case=dict(a=a,b=b,c=c,d=d,first=x,second=y,privateBit=1,terminalB=1,odd=x^y,both=x*y,
                  anyHit=max(x,y),residual=0,residualB=0)
        assert {k:v[i] for k,v in values.items() if isinstance(v,list)}==case
        receipts.append(case)
    print("Two opportunities at site 15, all 16 request / enable words, equal terminals")
    return receipts

def lanes(test,receipts):
    """Run an identical two-turn-per-opportunity schedule in every bit installation."""
    template=(HERE/"Lane.obl").read_text()
    check(sha(template.encode())=="c37620b39061da7c6439548f92babd72f4d1959380a7d13202b4468a9a775d79","lane pin")
    pre,rest=template.split(" compare = ")
    model,body=rest.split("\n",1)
    check(body.count("turn(")==18 and body.count("other(")==19,"fixed cost")
    rows=[]
    for row in receipts:
        a,b,c,d=(row[k] for k in "abcd")
        # Explicitly charge all four 0/64 input rails in the installation.
        vec=[1,79,64,128,64*a,64*b,64*c,64*d]
        def pair(x,y):
            return ((((x&85)<<1)|((x&170)>>1))&y).bit_count() % 2
        gram=[[pair(x,y) for y in vec] for x in vec]
        if a*b*c*d:
            check(gram==json.loads(model),"literal matrix")
        src=pre+" compare = "+json.dumps(gram,separators=(",",":"))+"\n"+body
        trial=test.work/"Trial.obl"
        trial.write_text(src)
        out,_=test.run(test.binary,"run",trial.name)
        msg=json.loads(out)["payload"]
        check(msg["input"]["source_sha256"]==sha(src.encode()),"trial digest")
        v=msg["result"]["values"]
        x,y=row["first"],row["second"]
        check(v["atSite"]==[x,0,y,0,0,0,0,0,0],"active taps")
        check(v["atF"]==[1,1,1,1,x,y,x^y,a,c],"terminals and echoes")
        rows.append(dict(rails=[a,b,c,d],atSite=v["atSite"],atF=v["atF"],
                         source=sha(src.encode()),output=sha(out)))
    print("16 native Lane runs. Same 18 turns and 19 profile sums. Body SHA256",sha(body.encode()))
    test.evidence("lanes.json",(json.dumps(rows,indent=2)+"\n").encode())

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
        check(counts=={("prove","force"):7,("prove","covers"):2,("refute","covers"):3,
                       ("prove","build"):1,("refute","build"):1},counts)
        check([j["evidence"]["gates_used"] for j in judgments if j["mode"]=="prove"
               and j["head"]=="build"]==[1],"budget")
        n=len(judgments)+4  # validity of the model and three profile computations
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    values=run(args,"Receipt")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        receipts=controls(values)
        lanes(test,receipts)
        test.evidence("fixtures.json",(json.dumps(receipts,indent=2)+"\n").encode())

    print("PASS")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
