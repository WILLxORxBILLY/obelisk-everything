"""Concrete port controls, replaying both certificate routes of report 05."""
import argparse
from collections import Counter
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parents[2] / "native"))
import replay
from replay import check, sha

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
SOURCE = "c81cfadb2d79746bed58f76eebcfba5353faa1d7fbbeebb38c6370a789e3cea5"
BITS = (0, 1)
PAIRS = list(product(BITS, repeat=2))


def force(xs):
    values = sorted(set(xs))
    return {(): "infeasible", (0,): "0", (1,): "1", (0, 1): "free"}[tuple(values)]


def member(mask, h, x):
    return bool(mask & 1 << (2*h+x))


def exhaustive():
    """Relational joins with one Boolean shared port and two one-bit answers."""
    out = []
    for A, B in product(range(16), repeat=2):
        joint = separate = 0
        boundary = []
        for x,y in PAIRS:
            first = {h for h in BITS if member(A,h,x)}
            second = {k for k in BITS if member(B,k,y)}
            common = sorted(first & second)
            port = [h for h in BITS if member(A,h,x) and member(B,h,y)]
            check(common == port, "overlap")
            bit = 1 << (2*x+y)
            joint |= bit if port else 0
            separate |= bit if first and second else 0
            boundary.append(common)
        alt = {(x,y) for h,x,k,y in product(BITS, repeat=4)
               if member(A,h,x) and member(B,k,y) and h == k}
        check(joint == sum(1 << (2*x+y) for x,y in alt), "join")
        check(joint & ~separate == 0, "support inclusion")
        check(bool(separate) == bool(A and B), "local feasibility")
        xor = [x^y for x,y in PAIRS if member(joint,x,y)]
        old = [x^y for x,y in PAIRS if member(separate,x,y)]
        if joint and force(old) in {"0","1"}:
            check(force(old)==force(xor), "constant restricts to nonempty subset")
        out.append(dict(A=A,B=B,joint=joint,separate=separate,exact=(joint==separate),
                        boundary=boundary,z=force(xor),zSeparate=force(old)))
    # A legal right singleton at port h and output 0 exposes exactly the left h-row.
    for A in range(16):
        for h,x in PAIRS:
            j = out[16*A+(1 << (2*h))]
            check(member(j['joint'],x,0)==member(A,h,x), "tester")
    return out


def controls(v):
    rows = []
    for i,(h,k,p,q) in enumerate(product(BITS, repeat=4)):
        x,y = h^p,k^q
        row = dict(h=h,k=k,p=p,q=q,x=x,y=y,z=x^y,same=int(h==k),crossed=h^k)
        check(all(v[key][i]==val for key,val in row.items()), "native row")
        check(v["predicted"][i] == x^y == (p^q^h^k), "XOR")
        check(v["violation"][i] == 0, "identity")
        for a,b in PAIRS:
            hit = int(p==a and q==b)
            check([v[f"{name}{a}{b}"][i] for name in "DSC"] ==
                  [hit,hit*int(h==k),hit*(h^k)], "selector")
        pins = int((p,q,x,y)==(0,0,0,1))
        check([v[key][i] for key in ("pins","compatible","incompatible")]==
              [pins,pins*(h^k),0], "pins")
        rows.append(row)
    relations = exhaustive()
    slices = []
    for p,q in PAIRS:
        # Build the supports from the original local relations too.
        A = sum(1 << (2*h+(h^p)) for h in BITS)
        B = sum(1 << (2*k+(k^q)) for k in BITS)
        for kind,lab in [('same','S'),('crossed','C'),('separate','D')]:
            ids = [i for i,b in enumerate(v[f"{lab}{p}{q}"]) if b]
            taken = [rows[i] for i in ids]
            pairs = sorted(set(str(r["x"])+str(r["y"]) for r in taken))
            xor = sorted(set(r["z"] for r in taken))
            conflicts = [f"{x}{y}" for x,y in PAIRS if f"{x}{y}" not in pairs]
            statuses = {a: force(r[a] for r in taken) for a in "xyz"}
            check(statuses['x']==statuses['y']=='free', "local projection")
            check(statuses['z']==('free' if lab=='D' else str(p^q^(lab=='C'))), "XOR slice")
            check(len(ids)==len(pairs)==(4 if lab=='D' else 2), "support")
            # Crossed k=h XOR 1 is encoded by permuting the right input rows only.
            b = ((B & 3)<<2 | B>>2) if lab=='C' else B
            rel = relations[16*A+b]
            check(rel['separate' if lab=='D' else 'joint']==sum(1<<int(w,2) for w in pairs), "table agreement")
            slices.append(dict(p=p,q=q,kind=kind,pairs=pairs,xor=xor,count=len(ids),
                               ids=ids,conflicts=conflicts,**statuses))
    pins = {name:[i for i,b in enumerate(v[name]) if b]
            for name in ("leftZero","rightOne","pins","incompatible","compatible")}
    check(pins==dict(leftZero=[0,4],rightOne=[4,12],pins=[4],incompatible=[],compatible=[4]), "pin ids")
    check(force(rows[i]['z'] for i in pins['incompatible'])=='infeasible', "empty")
    counts = Counter((r['zSeparate'],r['z']) for r in relations)
    exact = sum(r['exact'] for r in relations)
    empty = sum(bool(r['separate']) and not r['joint'] for r in relations)
    forced = sum(r['zSeparate']=='free' and r['z'] in {'0','1'} for r in relations)
    print("16 rows. 12 offset/link slices. 8 linked XORs forced, 4 separate XORs free.")
    print("Pin fibres", pins)
    print("All 256 joins. Exact early hiding",exact,"strict enlargement",256-exact)
    print("Locally nonempty yet incompatible",empty,"free to forced XOR",forced)
    print("Force transitions after identification",sorted(counts.items()))
    linked = [(r['A'],r['B'],r['joint']) for r in relations if r['joint'] in (6,9)]
    check(linked==[(6,6,9),(6,9,6),(9,6,6),(9,9,9)], "two full projections, forced XOR")
    doubled = []
    for i,r in enumerate(rows):
        h,k,p,q = [r[c] for c in "hkpq"]
        x,y = h^k^p,h^k^q
        check([v[key][i] for key in ("doubleX","doubleY","doubleZ","doubleBad")]==
              [x,y,p^q,0], "two-bit port")
        indices = [j for j in range(16) if
                   all(v[key][i]==v[key][j] for key in ("doubleX","doubleY","p","q"))]
        check(indices==sorted([i,i^12]), "ancestry twins")
        check(all(force(v[t][j] for j in indices)=="free" for t in "hk"), "forgotten ports")
        doubled.append(dict(h=h,k=k,p=p,q=q,x=x,y=y,z=x^y,twin=i^12))
    print("Four full-projection forced XOR joins", linked)
    print("Two-bit port. All 16 inputs have a twin. With offsets exactly parity of h,k survives.")
    return dict(rows=rows,slices=slices,pins=pins,relations=relations,doubled=doubled,linked=linked,
                summary=dict(exact=exact,enlarged=256-exact,incompatible=empty,newlyForced=forced))


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Glue.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Glue")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Glue.lean"
        payload = json.loads(subprocess.check_output([binary, "certify", path, export], cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel", None)
        check(payload == baseline and payload["result"]["all_satisfied"], "payload")
        raw = export.read_bytes()
        check(raw == (Path(d) / "Raw.lean").read_bytes(), "raw mismatch")
        test.evidence("Glue.raw.lean", raw)
        judgments = payload["result"]["judgments"]
        counts = Counter((j["mode"], j["head"]) for j in judgments)
        check(counts == {("prove","force"):54, ("prove","build"):7, ("refute","build"):1,
                         ("prove","covers"):7, ("refute","covers"):9}, counts)
        n = len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check([j["evidence"]["gates_used"] for j in judgments
               if j["head"] == "build" and j["mode"]=="prove"]==[0,0,0,0,1,0,0], "budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("8 build judgments, 16 coverage judgments, 54 force checks.")
        test.lean("Rectangles", (HERE/"Rectangles.lean").read_bytes(), "Rectangles")
        print("PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path)
    parser.add_argument("--kernel", type=Path, required=True)
    parser.add_argument("--record", action="store_true")
    main(parser.parse_args())
