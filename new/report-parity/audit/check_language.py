"""Compare the native replay manifest against all three files at each recorded commit.
This checks source identity. It does not invoke the archived checker or compile Lean.
"""
import hashlib
import json
from pathlib import Path
import subprocess

here = Path(__file__).resolve().parent
meta = json.loads((here / "language.json").read_bytes())


def git_file(commit, name):
    return subprocess.check_output(["git", "show", f"{commit}:obl-20261223/obl/{name}"], cwd=here)


def require(test, detail):
    if not test:
        raise ValueError(detail)


counts = [0, 0]
for i, row in enumerate(meta["programs"], 1):
    name = row["name"]
    require(i == int(name.split("-")[0]), name)
    key = "base" if i <= 49 else ("language_branch_50_and_51" if i <= 51 else f"language_branch_{i}")
    rev = meta[key]
    for path, digest in [(name + ".obl", "source_sha256"),
                         ("checked/" + name + ".receipt.json", "receipt_sha256"),
                         ("checked/" + name + ".cert.lean", "certificate_sha256")]:
        data = git_file(rev, path)
        require(hashlib.sha256(data).hexdigest() == row[digest], path)
        if digest == "receipt_sha256":
            payload = json.loads(data)["payload"]
            require(payload["input"]["source_sha256"] == row["source_sha256"], path)
            verdicts = payload["result"]["judgments"]
            require(len(verdicts) == row["judgments"] and all(v["satisfied"] for v in verdicts), path)
            counts[0] += len(verdicts)
        if digest == "certificate_sha256":
            reports = data.count(b"#print axioms ")
            require(reports == row["lean_axiom_reports"], path)
            counts[1] += reports
require(len(meta["programs"]) == 53 and counts == [703, 852], counts)
print("Matched 53 sources, receipts and certificates at their pinned commits.")
print("703 native judgments and 852 printed declaration requests. PASS")
