"""Sixteen sign fixtures. Native protocol follows ../../bridge/native/verify.py."""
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
sys.path.insert(0, str(HERE.parents[1] / "witness"))
import replay
from replay import check, sha
from scale.scale import encode, decode, gamma

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
SOURCE = "93632aa21ab925509d38ac334adf64c657e5ff01a62da81947dc45245d5f2771"


def component(d, tags, fixed):
    # Two literal lists only. A has x,s,w. B has x,s,w,z.
    n = 4 if tags else 3
    cs = [[(0, 1)], [(1, 0), (2, 1)], [(1, 0), (2, d)]]
    if tags:
        cs += [[(1, 0), (3, 1)], [(1, 0), *[(3, a) for a in tags]]]
    if fixed:
        cs += [[(1, 1)]]
    bits = encode(n, cs)
    check(decode(bits) == (n, cs), "encoding")
    check(len(bits) == (61 if tags else 33) + 6*fixed, "bit size")
    models = ["".join(map(str, v)) for v in product(range(2), repeat=n)
              if all(any(v[i] == b for i, b in clause) for clause in cs)]
    return dict(clauses=cs, bits=bits, size=len(bits), models=models)


def controls(values):
    rows = []
    previous = json.loads((HERE.parents[1] / "bridge/native/fixtures.json").read_bytes())
    for j, (d,a,b,c) in enumerate(product(range(2), repeat=4)):
        check([values[k][j] for k in "dabc"] == [d,a,b,c], "ordering")
        tags = [a,b,c]
        signs = "".join(map(str, tags))
        A, B = [{term:component(d, inputs, fixed) for fixed,term in enumerate(["base","fixed"])}
                for inputs in ([],tags)]
        check(json.loads(json.dumps(A["base"])) == previous["guard"][str(d)][0], "first base")
        check(json.loads(json.dumps(A["fixed"])) == previous["guard"][str(d)][2], "first fix")
        for n,key,record in [(3,"A",A),(4,"B",B)]:
            words = [format(i, f"0{n}b") for i in range(2**n)]
            native = [w for w in words if values[key+w][j]]
            check(record["base"]["models"] == native, "base probes")
            check(record["fixed"]["models"] == [w for w in native if w[1]=="1"], "fixed probes")
            check(native and all(w[0]=="1" for w in native), "prefix")
        labels = [1 if rec["fixed"]["models"] else None for rec in (A,B)]
        survive = "".join(str(int(y is not None)) for y in labels)
        rank = survive.count("1")
        live = int(any(tags))
        check(values["live"][j] == live, "OR")
        check(survive == str(d)+str(d*live), "survival")
        check([values["rank"+k][j] for k in ("Zero","One","Two")] ==
              [int(rank == t) for t in range(3)], "rank")
        check(all(not values["bad"+k][j] for k in "ABC"), "infeasible")
        before, after = [len(A[k]["models"])*len(B[k]["models"]) for k in ("base","fixed")]
        check((before, after) == ((2+d)*(4+d*live), d*live), "independent counts")
        rows.append(dict(d=d, tags=signs, A=A, B=B, rank=rank, survival=survive,
                         old_labels="11", fixed_labels=labels, live=live,
                         independent_before=before, independent_after=after))
    check(len({tuple(tuple(r[k][t]["models"]) for k in ("A","B") for t in ("base","fixed"))
               for r in rows[:8]}) == 1, "all failed layouts have identical model sets")
    check([r["rank"] for r in rows] == [0]*8+[1]+[2]*7, "truth profiles")
    varying = {}
    for term in ("base","fixed"):
        seqs = [r["B"][term]["bits"] for r in rows[:8]]
        pos = [j for j,b in enumerate(zip(*seqs,strict=True)) if len(set(b))>1]
        check(len(pos)==3 and all("".join(bits[k] for k in pos)==r["tags"]
              for r,bits in zip(rows[:8],seqs,strict=True)), "sign positions")
        varying[term]=pos
    # The all-zero sign word is the only zero of the disjunction. Its only
    # affine translation period is zero, so fewer than three free wires fail.
    live_vector = [r["live"] for r in rows[:8]]
    periods = [k for k in range(8) if all(live_vector[i]==live_vector[i^k] for i in range(8))]
    check(periods == [0], "OR periods")
    check(sum(live_vector)%2==1 and sum(values["B1111"])%2==1, "full degree parities")
    sizes = {t:len(gamma(2))+sum(rows[0][k][t]["size"] for k in ("A","B"))
             for t in ("base","fixed")}
    check(sizes == {"base":97,"fixed":109}, "header")
    print("16 sign choices and 24 assignment probes per choice. Framed pair lengths 97 and 109.")
    print("Negative model sets constant. Ranks:", [r["rank"] for r in rows])
    print("B sign offsets from bit zero:", varying)
    return dict(variables={"A":["x","s","w"],"B":["x","s","w","z"]},
                rows=rows, length_prefixed_pair_bits=sizes,
                sign_offsets_B=varying, live_periods=periods)


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Mask.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Mask")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Mask.lean"
        payload = json.loads(subprocess.check_output([binary, "certify", path, export], cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel", None)
        check(payload == baseline and payload["result"]["all_satisfied"], "payload")
        raw = export.read_bytes()
        check(raw == (Path(d) / "Raw.lean").read_bytes(), "raw mismatch")
        test.evidence("Mask.raw.lean", raw)
        judgments = payload["result"]["judgments"]
        counts = Counter((j["mode"], j["head"]) for j in judgments)
        check(counts == {("prove","force"):35, ("prove","build"):3, ("refute","build"):1,
                         ("prove","covers"):1, ("refute","covers"):4}, counts)
        n = len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check(all(j["evidence"]["gates_used"] == 1 for j in judgments
                  if j["head"] == "build" and j["mode"]=="prove"), "budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("4 build judgments, 5 coverage judgments, 35 force checks.")
        print("PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path)
    parser.add_argument("--kernel", type=Path, required=True)
    parser.add_argument("--record", action="store_true")
    main(parser.parse_args())
