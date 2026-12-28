#!/usr/bin/env python3
"""Fresh local build. The scratch argument must be a new directory."""
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = ROOT / "1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052"
CORE = ROOT / "obl-20261223/obl/obelisk-core-stand-in"
W = Path(sys.argv[1]).resolve()
F = W / "w/fundamental"
BIN = W / "target/debug/obelisk-lang"
ENV = dict(os.environ, CARGO_TARGET_DIR=str(W/"target"), LEAN_PATH=str(W/"tree"))
W.mkdir(parents=True)
if not __debug__:
    raise RuntimeError("Assertions required")
commands = (W / "commands.log").open("w")


def run(*args, cwd=W, code=0):
    p = subprocess.run(args, capture_output=True, cwd=cwd, env=ENV)
    print(str(cwd), " ".join(map(str, args)), "->", p.returncode, file=commands, flush=True)
    if p.returncode != code:
        print(p.stdout[:1400].decode(errors="replace"), p.stderr[:1400].decode(errors="replace"))
        raise RuntimeError(f"{args} exit {p.returncode}, expected {code}")
    return p.stdout


def sha(data):
    return hashlib.sha256(data).hexdigest()


print("Python", sys.version.split()[0], flush=True)
for exe in ["lean", "cargo", "rustc"]:
    print(run(exe, "--version").decode().strip(), flush=True)
for src, dst in [(BASE / "rust", F / "rust"), (CORE, W / "obelisk-v8/rust/crates/obelisk-core")]:
    shutil.copytree(src, dst)
    for file in sorted(src.rglob("*")):
        if file.is_file():
            print(sha(file.read_bytes()), file.relative_to(ROOT), file=commands)
run("cargo", "build", "--locked", cwd=F / "rust")
assert run(BIN, "dict") == (BASE / "certs/dictionary.receipt.json").read_bytes()
examples = sorted((BASE / "examples").glob("*.obl"))
assert len(examples) == 5
for file in examples:
    old = json.loads((BASE / "certs" / (file.stem + ".receipt.json")).read_bytes())["payload"]
    old["result"].pop("lean_kernel", None)
    assert json.loads(run(BIN, "run", file))["payload"] == old
print("Dictionary identical. All five reference payloads match after excluding historical lean_kernel.", flush=True)

modules = (HERE / "modules.txt").read_text().splitlines()
for line in modules:
    m, rel, h = line.split()
    src = ROOT / rel
    assert sha(src.read_bytes()) == h, rel
    dest = W / "tree" / (m.replace(".", "/") + ".lean")
    dest.parent.mkdir(exist_ok=True, parents=True)
    shutil.copyfile(src, dest)
    log = run("lean", "-j1", "-o", dest.with_suffix(".olean"), dest, cwd=W/"tree")
    (W / (m + ".log")).write_bytes(log)
    assert b"sorryAx" not in log
print("Built", len(modules), "pinned Lean modules to ForceDictionary", flush=True)

# Keep all Rust/Lean source and intermediate files in W. The archived compiler
# writes its raw certificate before reporting the missing, unused import.
def check_cert(path):
    raw = W / (path.stem + "Raw.lean")
    result = subprocess.run([BIN,"certify",path,raw],capture_output=True,env=ENV,cwd=W)
    print(BIN, "certify", path, raw, "->", result.returncode, file=commands, flush=True)
    (W / (path.stem + ".raw.log")).write_bytes(result.stdout + result.stderr)
    assert result.returncode == 2 and b"unknown module prefix 'StandardComplexity'" in result.stderr
    content = raw.read_text()
    assert content.count("import StandardComplexity\n") == 1
    adapted = content.replace("import StandardComplexity\n","")
    if path.stem == "Crossing294":
        # Keep the 588-row terms and goal statements. Replace only the three
        # quadratic all-pairs checks with explicit linear decoder proofs.
        marker = 'open ObeliskFundamental'
        assert adapted.count(marker) == 1
        adapted = adapted.replace(marker, marker + "\n" + (HERE/"decoder.lean.inc").read_text())
        decoders = {7: "id",
                    8: "(fun j => if j < 269 then 0 else if j < 286 then 1 else 2)",
                    10: "(fun j => if j < 538 then 0 else if j < 572 then 1 else j%2)"}
        for i,dec in decoders.items():
            old = f"(fibre_iff r_{i} q_{i}).mp (checkFibre_sound rfl)"
            assert adapted.count(old) == 1
            adapted = adapted.replace(old,f"from_table r_{i}_list q_{i}_list {dec} rfl rfl")
    goals = lambda t: re.findall(r"^theorem (j_.*) :=", t, re.M)
    assert goals(adapted) == goals(content)
    assert not re.search(r"\b(sorry|admit|axiom|native_decide)\b",adapted)
    checked = W / (path.stem + "Checked.lean")
    checked.write_text(adapted)
    out = run("lean","-j1","-DwarningAsError=true","-DmaxRecDepth=100000",
              "-DmaxHeartbeats=4000000",checked)
    (W / (path.stem + ".axioms.log")).write_bytes(out)
    reports = out.decode().splitlines()
    checked_goals = 0
    for line in reports:
        assert "does not depend on any axioms" in line or (
            "depends on axioms: [" in line and
            set(line.split("[",1)[1].rstrip("]").split(", ")) <= {"Classical.choice","propext","Quot.sound"})
        checked_goals += ".j_" in line
    assert checked_goals == len(goals(content))
    print(f"{path.stem}: raw exit 2 (StandardComplexity), adapted Lean exit 0 "
          f"({len(reports)} axiom reports, {checked_goals} judgments)",flush=True)
    print(f"  raw SHA256 {sha(raw.read_bytes())}\n  adapted SHA256 {sha(checked.read_bytes())}")
    return checked_goals


def verdicts(data):
    return json.loads(data)["payload"]["result"]["judgments"]


run(sys.executable,"-I",HERE/"make_cases.py")
programs = sorted(HERE.glob("*.obl"))
assert len(programs) == 5
total = 0
for path in programs:
    data = run(BIN,"run",path)
    (W / (path.stem + ".receipt.json")).write_bytes(data)
    assert json.loads(data)["payload"]["input"]["source_sha256"] == sha(path.read_bytes())
    lines = path.read_text().splitlines(keepends=True)
    claims = [i for i,s in enumerate(lines) if re.match(r"^(prove|refute) ",s)]
    good = verdicts(data)
    assert len(good)==len(claims) and all(j["satisfied"] for j in good)
    for k,i in enumerate(claims):
        rev = lines.copy()
        mode,rest = rev[i].split(" ",1)
        rev[i] = ("prove" if mode=="refute" else "refute") + " " + rest
        neg = W / f"{path.stem}-negative-{k}.obl"
        neg.write_text("".join(rev))
        if path.stem == "Reentry" and k == 1:
            assert neg.read_bytes() == (HERE/"negative/Reentry.obl").read_bytes()
        bad = verdicts(run(BIN,"run",neg,code=2))
        assert len(bad) == len(good)
        assert [j["index"] for j in bad if not j["satisfied"]] == [k]
    total += len(good)
    print(f"{path.name}: accepted {len(good)}, isolated reversals rejected {len(good)}, "
          f"receipt SHA256 {sha(data)}", flush=True)
print(run(sys.executable,"-I",HERE/"controls.py",W).decode(),end="",flush=True)
assert sum(check_cert(p) for p in sorted(programs,key=lambda p:p.stem=="Crossing294")) == total
print("All checks passed.",total,"judgments.",flush=True)
