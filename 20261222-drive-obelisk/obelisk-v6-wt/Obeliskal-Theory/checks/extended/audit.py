#!/usr/bin/env python3
"""Read the frozen replay plan and passed artifacts, never modifying their tree."""
import argparse, collections, csv, hashlib, json, os, subprocess, sys, tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
PIN = "b52ee00427ee9f7ac1e694f1b616ac3aac4450c8"
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--checks", type=Path, default=HERE.parent,
                    help="directory containing input/, plan.json, replay.tsv and lean-toolchain")
parser.add_argument("--objects", type=Path, default=os.environ.get("CACHE"), required="CACHE" not in os.environ,
                    help="object directory passed as CACHE to replay.py")
parser.add_argument("--output", type=Path, default=HERE)
parser.add_argument("--fresh", action="store_true", help="ignore this auditor's local cache")
parser.add_argument("--batch", type=int, default=48, help="max roots per process; use 1 for independent imports")
args = parser.parse_args()
checks, objects, output = (p.resolve() for p in [args.checks, args.objects, args.output])
repo = Path(os.environ.get("V6", Path.home() / "Developer/obelisk-v6")).resolve()
output.mkdir(parents=True, exist_ok=True)
cache = output / ".audit-cache"
cache.mkdir(exist_ok=True)
def require(test, reason):
    if not test:
        raise ValueError(reason)
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def call(*cmd):
    return subprocess.check_output(cmd, cwd=checks, text=True).strip()
def stem(key):
    return Path(key).stem
def olean(key):
    return objects / Path(key).with_suffix(".olean")
def save(path, contents):
    tmp = path.with_suffix(path.suffix + ".part")
    tmp.write_text(contents)
    tmp.replace(path)
def tsv(name, header, rows):
    dest = output / name
    with dest.with_suffix(".part").open("w", newline="") as f:
        writer = csv.writer(f, delimiter="\t", lineterminator="\n")
        writer.writerow(header.split()); writer.writerows(rows)
    dest.with_suffix(".part").replace(dest)
require(args.batch > 0, "batch must be positive")
binary = Path(call("lean", "--print-prefix")) / "bin/lean"
version = call(binary, "--version")
require("version 4.36.0" in version, version)
require(call("git", "-C", repo, "rev-parse", "HEAD") == PIN, "v6 HEAD does not match replay.py")
base = [repo / ".lake/build/lib/lean", *sorted(repo.glob(".lake/packages/*/.lake/build/lib/lean"))]
template = (HERE / "collect.lean.in").read_text()
helper = HERE / "ObeliskAuditEntries.lean"
auditor = [version, PIN, sha(HERE / "collect.lean.in"), sha(Path(__file__)), sha(helper)]
call(binary, "-j1", "-DwarningAsError=true", "--root=" + str(HERE), "-o", cache / helper.with_suffix(".olean").name, helper)
plan = json.loads((checks / "plan.json").read_text())
stems = {stem(k) for k in plan}
with (checks / "replay.tsv").open() as f:
    replay = {(r["sha256"], r["file"]): r["result"] for r in csv.DictReader(f, delimiter="\t")}
states, closure, hashes, fingerprints, audits, errors, pending = {}, {}, {}, {}, {}, {}, []
for k, row in plan.items():
    require(sha(checks / "input" / k) == row["sha256"], "source digest mismatch for " + k)
    require(stem(k).isidentifier() and len(Path(k).parts) == 2, "bad key " + k)
    deps = row["deps"]
    closure[k] = list(dict.fromkeys([k] + [dep for d in deps for dep in closure[d]]))
    status = replay.get((row["sha256"], row["original"]), "pending")
    if status != "pass":
        states[k] = "replay_" + status
        continue
    if not (olean(k).parent / "ok").is_file() or not olean(k).is_file():
        states[k] = "missing_artifact"
        continue
    hashes[k] = sha(olean(k))
    if any(dep not in fingerprints for dep in deps):
        states[k] = "blocked_dependency"
        continue
    if len({stem(x) for x in closure[k]}) != len(closure[k]):
        states[k] = "ambiguous_closure"
        continue
    payload = [auditor, k, row["sha256"], hashes[k], [fingerprints[d] for d in deps]]
    fingerprints[k] = hashlib.sha256(json.dumps(payload).encode()).hexdigest()
    p = cache / (fingerprints[k] + ".json")
    if not args.fresh and p.exists():
        audits[k] = json.loads(p.read_text())
    else:
        pending.append(k)
print("Plan", len(plan), "cached", len(audits), "new", len(pending), "unavailable", len(states), flush=True)

# Every local name points to exactly one plan key throughout a batch, including imports.
groups = []
for k in sorted(pending, key=lambda x: -len(closure[x])):
    imports = {stem(d): d for d in closure[k]}
    for names, roots in groups:
        if len(roots) < args.batch and all(names.get(n, d) == d for n, d in imports.items()):
            roots.append(k); names.update(imports); break
    else:
        groups.append((imports, [k]))

def inspect(roots):
    paths = list(dict.fromkeys(x for k in roots for x in closure[k]))
    byname = {stem(k): k for k in paths}
    require(len(paths) == len(byname), "conflicting names in batch")
    imports = "\n".join("import «" + stem(k) + "»" for k in roots)
    probe = template.replace("-- INSERT_IMPORTS", imports)
    probe = probe.replace("-- INSERT_MODULES", ", ".join(map(json.dumps, byname)))
    probe = probe.replace("-- INSERT_TARGETS", ", ".join(json.dumps(stem(k)) for k in roots))
    env = os.environ.copy()
    env["LEAN_PATH"] = os.pathsep.join(str(p) for p in [cache, *(olean(k).parent for k in paths), *base])
    with tempfile.TemporaryDirectory(prefix="probe-", dir=cache) as tmp:
        path = Path(tmp) / "ObeliskAxiomInspection.lean"
        path.write_text(probe)
        run = subprocess.run([binary, "-j1", "-DwarningAsError=true", path], cwd=checks, env=env,
                             text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=100)
    if run.returncode:
        raise ValueError("\n".join(l for l in run.stdout.splitlines()
                                   if not l.startswith(("OBS!", "AXS!")))[:3000])
    headers, result = {}, {k: [] for k in roots}
    for line in run.stdout.splitlines():
        if line.startswith("OBS!"):
            name, file, n, modular, direct = json.loads(line[4:])
            key = byname[name]
            require(key not in headers, "duplicate header " + key)
            require(Path(file).resolve() == olean(key).resolve(), "object path mismatch " + key)
            require(modular == "false", "module-system exports require additional checks " + key)
            actual = set(direct.split(",")) & stems
            expected = {stem(x) for x in plan[key]["deps"]}
            require(actual == expected, "import mismatch " + key + ": " + str(actual ^ expected))
            headers[key] = int(n)
        elif line.startswith("AXS!"):
            (name, *attrs), axs, fresh, external, refs = json.loads(line[4:])
            result[byname[name]].append([*attrs, sorted(axs), sorted(fresh), sorted(external), sorted(refs)])
        elif line.strip():
            raise ValueError("Unexpected Lean output " + line[:500])
    require(set(headers) == set(paths), "incomplete module headers")
    for k in paths:
        require(sha(olean(k)) == hashes[k], "object changed during audit " + k)
    for k, rows in result.items():
        require(headers[k] == len(rows) == len({r[0] for r in rows}), "constant count mismatch " + k)
        rows.sort()
    return result

def attempt(roots):
    try:
        batch = inspect(roots)
    except (ValueError, KeyError, subprocess.TimeoutExpired) as exc:
        if len(roots) > 1:
            m = len(roots) // 2
            print("Bisect", len(roots), str(exc)[:160], flush=True)
            attempt(roots[:m]); attempt(roots[m:])
        else:
            key = roots[0]
            errors[key] = str(exc)
            states[key] = "inspection_error"
            print("ERROR", key, str(exc)[:240], flush=True)
        return
    for key, rows in batch.items():
        save(cache / (fingerprints[key] + ".json"), json.dumps(rows, ensure_ascii=False))
        audits[key] = rows
    print("Audited", len(audits), "of", len(fingerprints), flush=True)
for _, roots in groups:
    attempt(roots)

# The compiler's exported set is the exact result seen by #print axioms. In addition,
# close the direct study graph over external imported axioms to a least fixed point.
# In particular this propagates through mutually dependent inductives and constructors.
by_module = {k: {r[0] for r in rs} for k, rs in audits.items()}
solved, users = {}, collections.defaultdict(set)
ambiguous, total_edges = 0, 0
for key, rs in audits.items():
    for n, kind, private, internal, unsafe, axs, fresh, external, refs in rs:
        solved[key, n] = set(external)
        for ref in refs:
            sources = [dep for dep in closure[key] if ref in by_module.get(dep, set())]
            if not sources:
                errors[key] = "missing study dependency " + ref
                continue
            if len(sources) > 1:
                ambiguous += 1
            for source in sources:
                users[source, ref].add((key, n))
                total_edges += 1
queue = collections.deque(p for p, axs in solved.items() if axs)
while queue:
    p = queue.popleft()
    for q in users.get(p, ()):
        if not solved[p] <= solved[q]:
            solved[q].update(solved[p])
            queue.append(q)
for key in plan:
    if key in audits and any(dep in errors for dep in plan[key]["deps"]):
        errors[key] = "inspection error in imported study"
modules, entries, rejected, diffs = [], [], [], []
counts, profiles, fixed_profiles = collections.Counter(), collections.Counter(), collections.Counter()
for key, row in plan.items():
    local = collections.Counter()
    for n, kind, private, internal, unsafe, axs, fresh, external, refs in audits.get(key, []):
        fixed = solved[key, n]
        if fixed != set(fresh):
            errors[key] = "fresh and closure differ on " + n + " " + repr((fresh, sorted(fixed)))
        extra = sorted((set(axs) | set(fresh) | fixed) - STANDARD)
        entries.append([key, n, kind, private, internal, unsafe, ",".join(axs), ",".join(fresh), ",".join(sorted(fixed)), ",".join(extra)])
        counts[kind] += 1; local["constants"] += 1
        if fixed != set(axs):
            diffs.append([key, n, kind, ",".join(axs), ",".join(sorted(fixed))])
            local["differences"] += 1
        if kind == "theorem":
            profiles[",".join(axs) or "(none)"] += 1
            fixed_profiles[",".join(sorted(fixed)) or "(none)"] += 1
            local["theorems"] += 1
            for name, value in [("private", private), ("internal", internal), ("unsafe", unsafe)]:
                if value == "true":
                    local[name] += 1
        if extra or kind == "axiom" or (kind == "theorem" and unsafe == "true"):
            rejected.append([key, n, kind, unsafe, ",".join(extra)])
            local["flagged"] += 1
    if key in audits:
        states[key] = "inspection_error" if key in errors else "flagged" if local["flagged"] else "pass"
    numbers = [local[x] if key in audits else "" for x in ("constants","theorems","private","internal","unsafe","flagged","differences")]
    modules.append([states[key], key, *numbers, row["sha256"], hashes.get(key, ""), row["original"]])
tsv("modules.tsv", "result key constants theorems private_theorems internal_theorems unsafe_theorems flagged differences source_sha256 olean_sha256 original", modules)
tsv("constants.tsv", "key name kind private internal unsafe lean_axioms fresh_axioms closure_axioms extra_axioms", entries)
tsv("differences.tsv", "key name kind lean_axioms closure_axioms", diffs)
tsv("flagged.tsv", "key name kind unsafe extra_axioms", rejected)
overview = dict(lean=version, git=PIN, collector_sha256=auditor[2], script_sha256=auditor[3], helper_sha256=auditor[4],
                plan_sha256=sha(checks / "plan.json"), planned=len(plan), audited=len(audits),
                statuses=dict(collections.Counter(states.values())), constants=len(entries),
                kinds=dict(counts), theorem_axioms=dict(profiles), theorem_closure=dict(fixed_profiles),
                differences_by_kind=dict(collections.Counter(d[2] for d in diffs)),
                study_edges=total_edges, multiorigin_references=ambiguous, flagged=len(rejected), errors=errors)
save(output / "summary.json", json.dumps(overview, indent=2, sort_keys=True, ensure_ascii=False) + "\n")
print(json.dumps(overview, ensure_ascii=False)[:1600])
if rejected or errors: sys.exit(1)
if len(audits) != len(plan): sys.exit(2)
