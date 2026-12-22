#!/usr/bin/env python3
"""Rebuild both Kernel variants under a single API and separately audit the three local repairs."""
import argparse, collections, csv, hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path
here = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--checks", type=Path, default=here.parent)
parser.add_argument("--objects", type=Path, default=os.environ.get("CACHE"), required="CACHE" not in os.environ)
parser.add_argument("--output", type=Path, default=here, help="where audit.py wrote its inventory")
args = parser.parse_args()
source, objects, out = (p.resolve() for p in (args.checks, args.objects, args.output))
v6 = Path(os.environ.get("V6", Path.home() / "Developer/obelisk-v6")).resolve()
base = [v6/".lake/build/lib/lean", *sorted(v6.glob(".lake/packages/*/.lake/build/lib/lean"))]
def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def check(ok, reason):
    if not ok:
        raise RuntimeError(reason)
def readtable(p):
    with p.open() as f:
        return list(csv.DictReader(f, delimiter="\t"))
def writetable(p, rows):
    with p.open("w", newline="") as f:
        w = csv.DictWriter(f, list(rows[0]), delimiter="\t", lineterminator="\n")
        w.writeheader(); w.writerows(rows)
def save(p, data):
    p.write_text(json.dumps(data, indent=2, sort_keys=True, ensure_ascii=False) + "\n")
inventory = json.loads((out/"summary.json").read_text())
check(digest(source/"plan.json") == inventory["plan_sha256"], "audit the original selection first")
check(subprocess.check_output(["git", "-C", v6, "rev-parse", "HEAD"], text=True).strip() == inventory["git"], "checkout changed")
prefix = Path(subprocess.check_output(["lean", "--print-prefix"], cwd=source, text=True).strip())
check(subprocess.check_output([prefix/"bin/lean", "--version"], text=True).strip() == inventory["lean"], "Lean changed")
frozen = json.loads((source/"plan.json").read_text())
modules = {row["key"]: row for row in readtable(out/"modules.tsv")}
original = "0ae3842dec2d73a6/Kernel.lean"
# These are the three source versions that Singular itself requires. No source edits.
selected = {"Scalar": "8862383c5a75a0b4/Scalar.lean",
            "WordLaw": "1947b254254595a6/WordLaw.lean",
            "Discriminant": "496dae3ed5aacd2b/Discriminant.lean"}
patches = {"f40e23a01082c47a/FiniteTorsion.lean": "f9589822e4496bb59810a1d38d74e18976cf2823794bba09dc0c585dfeb40dbc",
           "3e3222e1ca3e6991/Sixteen.lean": "4ea7f6635b9d718f7b881e89f81236ecf75a312839e95bda64c40872a3e462c2",
           original: "5e5343118a7080bd80034a1c8df53ab7d864e726ff4e9eef19fec21001005042"}
repaired = {key: sha[:16] + "/" + Path(key).name for key, sha in patches.items()}
plan, closure, src = {}, {}, {}
def visit(key):
    if key in plan:
        return
    row = frozen[key]
    deps = [selected.get(Path(d).stem, d) for d in row["deps"]]
    for d in deps:
        visit(d)
    plan[key] = dict(row, deps=deps, original="input/" + key)
    src[key] = source/"input"/key
    closure[key] = list(dict.fromkeys([key] + [a for d in deps for a in closure[d]]))
visit(original)
for key, patch in repaired.items():
    check(modules[key]["result"] == "replay_fail", "unexpected original status " + key)
    for d in frozen[key]["deps"]:
        visit(d)
    plan[patch] = dict(frozen[key], sha256=patches[key], original="repairs/" + Path(key).name)
    src[patch] = source/"repairs"/Path(key).name
    closure[patch] = list(dict.fromkeys([patch] + [a for d in plan[patch]["deps"] for a in closure[d]]))
for key, deps in closure.items():
    check(len(deps) == len({Path(d).stem for d in deps}), "ambiguous module closure " + key)
rebuild = {original, *repaired.values(), *(key for key in plan if Path(key).stem in {"Predict","Attain","Singular"})}
records, checked = [], []
with tempfile.TemporaryDirectory(prefix="rebuild-", dir=out) as tmp:
    scratch = Path(tmp)
    checks, obj, report = scratch/"checks", scratch/"obj", scratch/"result"
    for d in [checks/"input", checks/"logs", obj]:
        d.mkdir(parents=True)
    shutil.copyfile(source/"lean-toolchain", checks/"lean-toolchain")
    (checks/"plan.json").write_text(json.dumps(plan, indent=2, ensure_ascii=False) + "\n")
    for key, row in plan.items():
        check(digest(src[key]) == row["sha256"], "source changed " + key)
        p = checks/"input"/key
        p.parent.mkdir(exist_ok=True)
        shutil.copyfile(src[key], p)
        target = obj/Path(key).with_suffix(".olean")
        target.parent.mkdir(exist_ok=True)
        log = checks/"logs"/(Path(key).parent.name + "-" + p.stem + ".log")
        if key in rebuild:
            paths = [obj/Path(dep).parent for dep in closure[key]] + base
            env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,paths)), LEAN_SYSROOT=str(prefix))
            print("Compiling", key, flush=True)
            run = subprocess.run([prefix/"bin/lean", "-j1", "-DwarningAsError=true", "--root="+str(p.parent),
                                  "-o", target, p], cwd=checks, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                 text=True, env=env, timeout=220)
            check(run.returncode == 0 and not re.search(r"sorryAx|ofReduceBool|ofReduceNat|failed to",run.stdout), run.stdout[:1500])
            log.write_text(run.stdout)
        else:
            prior = objects/Path(key).with_suffix(".olean")
            check(modules[key]["result"] == "pass" and digest(prior) == modules[key]["olean_sha256"], "unverified dependency " + key)
            shutil.copyfile(prior, target)
            shutil.copyfile(source/"logs"/log.name, log)
        (target.parent/"ok").touch()
        records.append(dict(result="pass", file=row["original"], sha256=row["sha256"], log=str(log.relative_to(checks))))
    # Replay the three groups separately. The two Kernel files intentionally
    # share a module name, and each gets a clean kernel above its own dependencies.
    def replay_group(keys):
        names = [Path(k).stem for k in keys]
        depkeys = list(dict.fromkeys(d for k in keys for d in closure[k]))
        check(len(depkeys) == len({Path(d).stem for d in depkeys}), "ambiguous replay group")
        paths = [obj/Path(d).parent for d in depkeys] + base
        env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,paths)), LEAN_SYSROOT=str(prefix))
        r = subprocess.run([prefix/"bin/lean","-j1","-DwarningAsError=true","--run",here/"ReplayRepairs.lean",*names],
                           env=env, cwd=checks, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=150)
        print(r.stdout.strip(), flush=True)
        if r.returncode and len(keys)>1:
            for k in keys:
                replay_group([k])
            return
        check(r.returncode == 0 and len(r.stdout.splitlines()) == len(keys), r.stdout[:1500])
        for key, line in zip(keys,r.stdout.splitlines()):
            ok, mod, count, thms = line.split()
            check(ok=="PASS" and mod==Path(key).stem, line)
            checked.append(dict(key=key, result="pass", method="replay above imports", constants=count, theorems=thms))
    spine = [k for k in plan if Path(k).stem in {"Predict","Attain","Singular"}]
    replay_group(spine + [original])
    replay_group([repaired[original]])
    replay_group([p for k,p in repaired.items() if k != original])
    writetable(checks/"replay.tsv", records)
    for tool in ["audit.py","compare_logs.py"]:
        cmd = [sys.executable, here/tool, "--checks", checks, "--output", report]
        if tool == "audit.py":
            cmd += ["--fresh","--objects",obj]
        subprocess.run(cmd, check=True)
    summary = json.loads((report/"summary.json").read_text())
    check(not summary["errors"] and summary["flagged"] == 0 and summary["audited"] == len(plan), "audit incomplete")
    for r in checked:
        row = next(x for x in readtable(report/"modules.tsv") if x["key"]==r["key"])
        check((r["constants"],r["theorems"])==(row["constants"],row["theorems"]), "kernel counts do not match audit")
    for label, keys in [("repaired",set(repaired.values())),("reselected",{original})]:
        folder = out/label
        folder.mkdir(exist_ok=True)
        for f in ["modules.tsv","constants.tsv"]:
            rows = [r for r in readtable(report/f) if r["key"] in keys]
            writetable(folder/f, rows)
        rows = readtable(folder/"constants.tsv")
        data = dict(modules=len(keys), constants=len(rows), kinds=dict(collections.Counter(r["kind"] for r in rows)),
                    theorem_closure=dict(collections.Counter(r["closure_axioms"] or "(none)" for r in rows if r["kind"] == "theorem")),
                    flagged=sum(bool(r["extra_axioms"]) for r in rows),
                    export_differences=sum(r["lean_axioms"] != r["closure_axioms"] for r in rows),
                    fresh_differences=sum(r["fresh_axioms"] != r["closure_axioms"] for r in rows))
        save(folder/"summary.json", data)
        print(label, data)
    context = out/"repair-context"
    context.mkdir(exist_ok=True)
    shutil.copyfile(checks/"plan.json", context/"plan.json")
    for f in ["modules.tsv","summary.json","log-summary.json"]:
        shutil.copyfile(report/f, context/f)
    writetable(context/"kernel.tsv", checked)
