"""Nested switch controls. Certificate protocol adapted from ../../witness/native/verify.py."""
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
SOURCE = "92cee365c77062c358c025fb7fd24ce5058164248d3982ba3b4462335e0a3079"
WORDS = list(product((0, 1), repeat=3))
TERMS = ["base", "off", "on"]


def gamma(n):
    return "0" * (n.bit_length()-1) + format(n, "b")


def fixture(a, k):
    cs = [[[0, 1]], [[1, 0], [2, 1]], [[1, 0], [2, a]]]
    if k:
        cs.append([[1, k-1]])
    bits = gamma(3) + gamma(1) + gamma(len(cs)+1) + "".join(
        gamma(len(c)+1) + "".join(f"{i:02b}{b}" for i, b in c) for c in cs)
    models = ["".join(map(str, v)) for v in WORDS
              if all(any(v[i] == b for i, b in c) for c in cs)]
    check(len(bits) == (39 if k else 33), "size")
    return dict(clauses=cs, bits=bits, size=len(bits), models=models)


def controls(values):
    source = json.loads((HERE.parents[1] / "witness/controls.json").read_bytes())["guard"]
    guard = {str(a): [fixture(a, k) for k in range(3)] for a in range(2)}
    check(guard == source, "prior guard data")
    rows = []
    for t, tags in enumerate(("00", "10", "11")):
        cols = [guard[tag] for tag in tags]
        bases, off, on = zip(*cols, strict=True)
        original = [f["models"] for f in bases]
        fixed = [f["models"] for f in on]
        labels = [1 if z else None for z in fixed]
        check(all("100" in z and all(v[0] == "1" for v in z) for z in original), "base")
        check(all(f["models"] == ["100", "101"] for f in off), "off")
        check(all(z in ([], ["111"]) for z in fixed), "on")
        hits = "".join(str(int(bool(z))) for z in fixed)
        check(hits == tags, "survival")
        # Input to the native model is a block of eight possible assignment probes per pair.
        for j, word in enumerate(WORDS):
            r = 8*t+j
            def val(key):
                return values[key][r]
            check(tuple(val(k) for k in "xsu") == word, "assignment order")
            check([val(k) for k in ("first", "second")] == list(map(int, tags)), "tag")
            probe = "".join(map(str, word))
            for idx, key in enumerate("AB"):
                for k, op in enumerate(TERMS):
                    check(val(op+key) == int(probe in cols[idx][k]["models"]), (t, key, op))
                check(val("old"+key) == 1, "unrestricted")
                check(val("hit"+key) == int(bool(fixed[idx])), "witness probe")
                check(val("fail"+key) == 0, "failed branch")
            check([val("r"+str(i)) for i in range(3)] == [int(t == i) for i in range(3)], "rank")
            exclusions = [i for i in range(3) if val("omit"+str(i))]
            check(exclusions == [(t+1) % 3], "cyclic omission")
            check(val("e") == int(t == 0) and val("e") != t, "binary omission")
        rows.append(dict(rank=t, base_tags=tags, old_labels="11", fixed_labels=labels,
                         all_ones_extension="11", survival=hits, models_before=original,
                         models_after=fixed, independent_before=len(original[0])*len(original[1]),
                         independent_after=len(fixed[0])*len(fixed[1]),
                         sound_omissions=[i for i in range(3) if i != t],
                         binary_omission=int(t == 0), cyclic_omission=(t+1) % 3))
    records = {}
    for key in ["old_labels", "all_ones_extension", "binary_omission", "cyclic_omission"]:
        cells = {}
        for row in rows:
            cells.setdefault(str(row[key]), []).append(row["rank"])
        records[key] = cells
    check(records["old_labels"] == records["all_ones_extension"] == {"11":[0,1,2]}, "constant record")
    check(set.intersection(*(set(r["sound_omissions"]) for r in rows)) == set(), "no common omission")
    check(records["binary_omission"] == {"1":[0], "0":[1,2]}, "binary record")
    print("Three ranks share label 11. No common sound exclusion. A literal sign suffices here.")
    print("Independent witness tuple counts before and after switch fixes:",
          [(r["independent_before"], r["independent_after"]) for r in rows])
    return dict(variables=["x", "s", "u"], guard_order=TERMS, guard=guard,
                pairs=rows, records=records, pair_payload_bits={"before":66, "after":78},
                length_prefixed_pair_bits={"before":69, "after":81})


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Nested.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Nested")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Nested.lean"
        payload = json.loads(subprocess.check_output([binary, "certify", path, export], cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel", None)
        check(payload == baseline and payload["result"]["all_satisfied"], "payload")
        raw = export.read_bytes()
        check(raw == (Path(d) / "Raw.lean").read_bytes(), "raw mismatch")
        test.evidence("Nested.raw.lean", raw)
        judgments = payload["result"]["judgments"]
        counts = Counter((j["mode"], j["head"]) for j in judgments)
        check(counts == {("prove","force"):33, ("prove","build"):4,
                         ("prove","covers"):1, ("refute","covers"):6}, counts)
        n = len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check(all(j["evidence"]["gates_used"] == 0 for j in judgments if j["head"] == "build"), "budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("4 zero-product builds, 7 coverage judgments, 33 force checks.")
        print("PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("binary", type=Path)
    parser.add_argument("--kernel", type=Path, required=True)
    parser.add_argument("--record", action="store_true")
    main(parser.parse_args())
