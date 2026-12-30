"""Replay the fixed pair panel and check every record and parity matrix."""
from collections import defaultdict
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parents[2]/"native"))
import replay
from replay import check, sha

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
WORDS = list(product(range(2), repeat=4))
PAIRS = list(product(range(4), repeat=2))
SIGNS = "abcd"
PATH = ["p01", "p12", "p23"]
PAIR_COLUMNS = [f"p{i}{j}" for i,j in PAIRS]


def string(bits):
    return "".join(map(str,bits))


def source():
    yield "# Lexicographic lists of four F_b or four G_b. Each b is the sign of a unit."
    yield "# F_b starts with that unit. G_b has the tautology (not x or x) first."
    yield "model PairControl { case [" + ",".join("s"+string(x) for x in WORDS) + "] }"
    for j,a in enumerate(SIGNS):
        yield f"read {a} = [" + ",".join(str(x[j]) for x in WORDS) + "]"
    yield "read zero = [" + ",".join("0" for _ in WORDS) + "]"
    yield "read fixed = other(zero,zero)"
    yield "read anchored = other(a,zero)"
    # Constant build targets export an unused x in this version of the CLI.
    # Check their values on all cases via force, keep warnings fatal.
    for b in (0,1):
        yield f"prove force(a,{b},zero,0)"
        yield f"prove force(a,{b},fixed,0)"
    yield "prove build([a,b,c,d],[anchored],0)"
    for i,j in PAIRS:
        yield f"read p{i}{j} = other({SIGNS[i]},{SIGNS[j]})"
        if i==j:
            yield f"prove force(zero,0,p{i}{j},0)"
        else:
            yield f"prove build([a,b,c,d],[p{i}{j}],0)"
    for i,j in ((0,2),(0,3),(1,3)):
        yield f"prove build([p01,p12,p23],[p{i}{j}],0)"
    yield "refute covers([p01,p23],p12)"
    yield "prove covers([p01,p23],p32)"
    for a in SIGNS:
        yield f"refute covers([zero],{a})"
        yield f"refute covers([p01,p23],{a})"
        yield f"refute covers([p01,p12,p23],{a})"
        yield f"refute covers([{','.join(PAIR_COLUMNS)}],{a})"
        yield f"prove covers([p01,p12,p23,anchored],{a})"
        yield f"prove covers([a,b,c,d],{a})"
        yield f"refute covers([fixed],{a})"


def rank(rows):
    span = {0}
    for row in rows:
        span |= {v ^ int(row,2) for v in span}
    return len(span).bit_length()-1


def controls(v):
    # Literal is (variable, satisfying value). Variables are x,z. No clause uses z.
    families = {}
    for tag in ("F","G"):
        by_answer = {}
        for b in (0,1):
            cnf = ([] if tag=="F" else [[(0,0),(0,1)]]) + [[(0,b)]]
            models = [x for x in product(range(2),repeat=2)
                      if all(any(x[i]==s for i,s in clause) for clause in cnf)]
            check(models==[(b,0),(b,1)], (tag,b))
            by_answer[str(b)] = {"clauses":cnf,"solutions":models,"first_sign":cnf[0][0][1]}
        families[tag] = by_answer
    for n,x in enumerate(WORDS):
        signs = [families["F"][str(b)]["first_sign"] for b in x]
        fixed = [families["G"][str(b)]["first_sign"] for b in x]
        check([v[a][n] for a in SIGNS]==signs, (n,"source signs"))
        check(v["zero"][n]==0 and v["anchored"][n]==signs[0],n)
        for i,j in PAIRS:
            check(v[f"p{i}{j}"][n]==signs[i]^signs[j], (n,i,j))
            check(v["fixed"][n]==fixed[i]^fixed[j]==fixed[0]^0==0,n)
    names = [
        ("constant", ["zero"]*4, 0),
        ("disconnected", ["p01","p23"], 2),
        ("path", PATH, 3),
        ("pairs", PAIR_COLUMNS, 3),
        ("anchored", PATH+["anchored"], 4),
        ("identity", list(SIGNS), 4),
        ("padded", ["fixed"]*16, 0),
        ("padded_anchored", ["fixed"]*17, 0),
    ]
    panels = {}
    for name,cols,r in names:
        # Recover each row from the unit input words, test it on every input.
        rows = [string(v[z][i] for i in (8,4,2,1)) for z in cols]
        check(rank(rows)==r,name)
        labels = []
        support = defaultdict(list)
        for n,x in enumerate(WORDS):
            record = string(v[z][n] for z in cols)
            check(record==string(sum(a*int(b) for a,b in zip(x,row,strict=True))%2
                                 for row in rows), (name,n))
            labels.append(record)
            support[record].append(string(x))
        check(len(support)==2**r and all(len(t)==2**(4-r) for t in support.values()),name)
        if name in ("pairs","path"):
            check(all(int(t[0],2)^int(t[1],2)==15 for t in support.values()),name)
        if name=="disconnected":
            for t in support.values():
                check({int(y,2)^int(t[0],2) for y in t}=={0,3,12,15},t)
        if name=="anchored":
            check(labels==[panels["path"]["labels"][n]+str(x[0]) for n,x in enumerate(WORDS)],name)
        panels[name] = {"family":"G" if name.startswith("padded") else "F", "columns":cols,
                        "rows":rows, "labels":labels, "support":dict(sorted(support.items())),
                        "rank":r, "paid_changes":0}
        print(name,"width",len(cols),"rank",r,"records",2**r,"words per record",2**(4-r))
    check(sorted(panels["path"]["support"].values())==sorted(panels["pairs"]["support"].values()),
          "different partitions")
    return {"words":list(map(string,WORDS)),"variables":["x","z"],"families":families,"panels":panels}


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    data = ("\n".join(source())+"\n").encode()
    path = HERE/"PairControl.obl"
    if args.record:
        path.write_bytes(data)
    check(data==path.read_bytes(),path)
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args,d)
        v = test.native("PairControl")
        table = json.dumps(controls(v),indent=2)+"\n"
        test.evidence("matrices.json",table.encode())
        export = Path(d)/"PairControl.lean"
        # Uses LEAN_PATH with the independent StandardReplay dependency.
        payload = json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload==baseline and payload["result"]["all_satisfied"],"payload")
        raw = export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        n = len(payload["result"]["judgments"])
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        costs = [j["evidence"]["gates_used"] for j in payload["result"]["judgments"]
                 if j["head"]=="build"]
        check(costs==[0]*16,"nonzero charge")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        check(n==54,"judgment count")
        print(len(costs),"zero-change builds. 30 coverage judgments. 8 force checks.")
        print("PASS")


if __name__=="__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
