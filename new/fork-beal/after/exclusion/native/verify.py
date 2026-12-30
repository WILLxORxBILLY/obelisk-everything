"""Thirty-two guarded cases. Native protocol from ../../sensitivity/native/verify.py."""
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
SOURCE = "3c51f9846c33a57352fe83411cb361b97afb0cbe7c69e111aa422e951b3bb881"


def component(e, indices, fixed):
    """Only the two ordered clause fixtures. Retain repeated literal occurrences."""
    n = 8 if indices else 3
    clauses = [[(0, 1)], [(1, 0), (2, 1)], [(1, 0), (2, e)]]
    if indices:
        clauses.extend([[(1, 0), (4+k, int(k > 0))] for k in range(4)])
        clauses.append([(1, 0), *((4+k, 1) for k in indices)])
    if fixed:
        clauses.append([(1, 1)])
    bits = encode(n, clauses)
    check(decode(bits) == (n, clauses), "encoding")
    check(len(bits) == (105+7*fixed if indices else 33+6*fixed), "gamma size")
    models = ["".join(map(str, v)) for v in product(range(2), repeat=n)
              if all(any(v[i] == b for i, b in clause) for clause in clauses)]
    return dict(clauses=clauses, bits=bits, size=len(bits), models=models)


def field(key, word):
    """Expand the native grouped probes by assignment. Read z after the unused h."""
    if word[0] == '0':
        return key+'0'
    if word[1] == '0':
        return key+'10'
    if word[2] == '0' or key == 'A':
        return key+word[:3]
    return 'B111on' if word[4:] == "0111" else 'B111off'


def controls(values):
    rows = []
    previous = json.loads((HERE.parents[1] / "bridge/native/fixtures.json").read_bytes())
    for j, (e,a,b) in enumerate(product(range(2), range(4), range(4))):
        tags = f"{a:02b}{b:02b}"
        check([values[k][j] for k in ("e","ah","al","bh","bl")] ==
              [e,*map(int, tags)], "ordering")
        A, B = [{term:component(e, indices, fixed)
                 for fixed,term in enumerate(["base","fixed"])} for indices in ((),(a,b))]
        for i, term in enumerate(("base","fixed")):
            check(json.loads(json.dumps(A[term])) == previous["guard"][str(e)][2*i], "A")
        for n,key,record in [(3,"A",A),(8,"B",B)]:
            words = [format(i, f"0{n}b") for i in range(2**n)]
            native = [w for w in words if values[field(key,w)][j]]
            check(record["base"]["models"] == native, "base probes")
            check(record["fixed"]["models"] == [w for w in native if w[1]=="1"], "fixed probes")
            check(native and all(w[0]=="1" for w in native), "prefix")
        labels = [1 if rec["fixed"]["models"] else None for rec in (A,B)]
        survival = "".join(str(int(y is not None)) for y in labels)
        rank = survival.count("1")
        live = int(a+b > 0)
        check(values["live"][j] == live, "OR")
        check(survival == str(e)+str(e*live), "survival")
        check([values["rank"+k][j] for k in ("Zero","One","Two")] ==
              [int(rank == t) for t in range(3)], "rank")
        check(all(not values["bad"+k][j] for k in "ABC"), "infeasible")
        check(A["fixed"]["models"] == ["111"]*e, "committed A")
        check(B["fixed"]["models"] == ["11100111", "11110111"]*(e*live), "committed B")
        before, after = [len(A[k]["models"])*len(B[k]["models"]) for k in ("base","fixed")]
        check((before, after) == ((2+e)*(64+2*e*live), 2*e*live), "independent counts")
        rows.append(dict(e=e,a=a,b=b,tags=tags,A=A,B=B,rank=rank,survival=survival,
                         old_labels="11",fixed_labels=labels,live=live,
                         independent_before=before,independent_after=after))

    check(len({tuple(tuple(r[k][t]["models"]) for k in ("A","B") for t in ("base","fixed"))
               for r in rows[:16]}) == 1, "constant model sets at e=0")
    check([r["rank"] for r in rows] == [0]*16+[1]+[2]*15, "profiles")
    varying = {}
    sizes = {}
    for term in ("base","fixed"):
        for start in (0,16):
            section = rows[start:start+16]
            seqs = [r["B"][term]["bits"] for r in section]
            pos = [j for j,bits in enumerate(zip(*seqs,strict=True)) if len(set(bits))>1]
            check(pos == [98,99,102,103] and all("".join(bits[k] for k in pos)==r["tags"]
                  for r,bits in zip(section,seqs,strict=True)), "index positions")
            varying[term] = pos
        lengths = {len(gamma(2)+r["A"][term]["bits"]+r["B"][term]["bits"]) for r in rows}
        check(len(lengths)==1, "uniform frame")
        sizes[term] = lengths.pop()
    check(sizes == {"base":141,"fixed":154}, "pair frame")

    live = [r["live"] for r in rows[:16]]
    periods = [k for k in range(16) if all(live[i]==live[i^k] for i in range(16))]
    check(periods == [0], "nonperiodicity")
    translation = [[1-live[i^k] for i in range(16)] for k in range(16)]
    check(translation == [[int(i==k) for i in range(16)] for k in range(16)], "corners")
    for (a,b),vector in zip(product(range(4),repeat=2),translation,strict=True):
        check(values[f"corner{a}{b}"] == vector*2, "native translation")
    check(sum(live) == sum(values["B111on"]) == 15, "odd wire support")
    check(all(r["independent_after"] % 2 == 0 for r in rows), "even counts")
    print("32 cases. Each of 264 assignments tested before and after commitment per case.")
    print("A and B sizes 33 and 105 before, 39 and 112 after. Framed lengths 141 and 154.")
    print("B index offsets from bit zero:", varying)
    print("Constant negative model sets. Ranks:", [r["rank"] for r in rows])
    print("Corner translations on both slices give the 16 x 16 identity.")
    print("15 nonempty committed pairs of model sets. Each has exactly 2 joint witnesses.")
    return dict(variables={"A":["x","s","w"],"B":["x","s","w","h","z0","z1","z2","z3"]},
                rows=rows,length_prefixed_pair_bits=sizes,index_offsets_B=varying,
                live_periods=periods,translation=translation)


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Index.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Index")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Index.lean"
        payload = json.loads(subprocess.check_output([binary, "certify", path, export], cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel", None)
        check(payload == baseline and payload["result"]["all_satisfied"], "payload")
        raw = export.read_bytes()
        check(raw == (Path(d) / "Raw.lean").read_bytes(), "raw mismatch")
        test.evidence("Index.raw.lean", raw)
        judgments = payload["result"]["judgments"]
        counts = Counter((j["mode"], j["head"]) for j in judgments)
        check(counts == {("prove","force"):36, ("prove","build"):4, ("refute","build"):1,
                         ("prove","covers"):3, ("refute","covers"):5}, counts)
        n = len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check(all(j["evidence"]["gates_used"] == 1 for j in judgments
                  if j["head"] == "build" and j["mode"]=="prove"), "budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("5 build judgments, 8 coverage judgments, 36 force checks.")
        print("PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path)
    parser.add_argument("--kernel", type=Path, required=True)
    parser.add_argument("--record", action="store_true")
    main(parser.parse_args())
