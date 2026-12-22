#!/usr/bin/env python3
"""Freeze complete lines of ReplayCore's streaming transcript and count only passed objects."""
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path
import argparse, csv, hashlib, json, os, re, subprocess

here = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--log", type=Path, default=here/"replay.log")
parser.add_argument("--output", type=Path, default=here/"snapshot")
args = parser.parse_args()
repo = Path(os.environ.get("V6", Path.home()/"Developer/obelisk-v6")).resolve()
out = args.output.resolve()
out.mkdir(parents=True, exist_ok=True)
pin = subprocess.check_output(["git","-C",repo,"rev-parse","HEAD"],text=True).strip()
if pin != "b52ee00427ee9f7ac1e694f1b616ac3aac4450c8":
    raise ValueError("reference checkout changed")
def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()
def table(p,header,rows):
    with p.open("w", newline="") as f:
        writer=csv.writer(f,delimiter="\t",lineterminator="\n")
        writer.writerow(header.split()); writer.writerows(rows)
raw = args.log.read_bytes()
raw = raw[:raw.rfind(b"\n")+1]
ts = datetime.now(timezone.utc).isoformat()
(out/"replay.tsv").write_bytes(raw)
stream = [line.split("\t") for line in raw.decode().splitlines()]
label, object_total, records, theorem_total, external = stream[0]
if label != "scope":
    raise ValueError("no valid replay scope")
root = repo/"core/Obelisk.lean"
imports = re.findall(r"^import (Obelisk(?:V6)?(?:\.[\w.]+)?)\s*$",root.read_text(),re.M)
roots = imports + ["Obelisk"]
if len(roots) != int(object_total) or len(roots)!=len(set(roots)):
    raise ValueError("unexpected root coverage")
passed = {}
prior, skip = Counter(), Counter()
current = None
complete = False
for row in stream[1:]:
    k, mod = row[:2]
    if k=="complete":
        if row[1:4] != stream[0][1:4]:
            raise ValueError("completion mismatch")
        complete = True
        continue
    if mod not in roots:
        raise ValueError("unrecognized object " + mod)
    if k=="start":
        if current is not None or mod in passed:
            raise ValueError("object order problem")
        current = row
    elif k=="pass":
        if current is None or current[1:4] != row[1:4]:
            raise ValueError("unpaired completion")
        data = list(map(int,row[2:]))
        if data[2]!=skip[mod] or data[3]!=prior[mod]:
            raise ValueError("exception count mismatch")
        passed[mod] = data
        current = None
    elif k=="skipped":
        skip[mod]+=1
    elif k=="prior":
        prior[mod]+=1
    else:
        raise ValueError("unknown line " + repr(row))
if complete and set(passed)!=set(roots):
    raise ValueError("premature completion flag")
rows = []
for mod in roots:
    l = Path(mod.replace(".","/")+".lean")
    source = repo/"core"/l
    obj = repo/".lake/build/lib/lean"/l.with_suffix(".olean")
    state = "pass" if mod in passed else "started" if current and current[1]==mod else "unverified"
    rows.append([state,mod,*passed.get(mod,[""]*6),str(source.relative_to(repo)),sha(source),sha(obj),obj.stat().st_size])
table(out/"objects.tsv","result module constant_records theorem_records skipped_unsafe_or_partial prior_names elapsed_ms cumulative_ms source source_sha256 olean_sha256 olean_bytes",rows)
groups = {"Obelisk.*": lambda n:n.startswith("Obelisk."),
          "ObeliskV6.* (core subset)": lambda n:n.startswith("ObeliskV6."),
          "Obelisk (root)": lambda n:n=="Obelisk"}
by_namespace = []
for group, predicate in groups.items():
    names = [n for n in roots if predicate(n)]
    values = [passed[n] for n in names if n in passed]
    totals = [sum(r[i] for r in values) for i in range(4)]
    by_namespace.append([group,len(names),len(values),*totals,totals[0]-totals[2]-totals[3],
                         max((r[-1] for r in values),default=0)])
table(out/"coverage.tsv","scope objects_total objects_passed constant_records theorem_records skipped prior_names fresh_eligible last_pass_ms",by_namespace)
slowest = sorted(passed.items(), key=lambda kv:-kv[1][4])
table(out/"slowest.tsv","module constant_records theorem_records elapsed_ms",[(n,r[0],r[1],r[4]) for n,r in slowest[:15]])
def col(i):
    return sum(r[i] for r in passed.values())
if complete and (col(0)!=int(records) or col(1)!=int(theorem_total)):
    raise ValueError("record count mismatch")
report = dict(captured_utc=ts, reference=pin, complete=complete, modules_total=int(object_total), modules_passed=len(passed),
              constant_records_total=int(records), constant_records_passed_modules=col(0),
              theorem_records_total=int(theorem_total), theorem_records_passed_modules=col(1),
              skipped_in_passed_modules=col(2), prior_names_in_passed_modules=col(3),
              fresh_eligible_names_in_passed_modules=col(0)-col(2)-col(3),
              last_pass_ms=max((r[-1] for r in passed.values()),default=0),
              timed_objects_sum_ms=col(4), slowest_five_ms=sum(r[4] for _,r in slowest[:5]),
              current_object=current[1] if current else None, external_roots=external.split(","),
              replay_sha256=sha(out/"replay.tsv"), object_index_sha256=sha(out/"objects.tsv"),
              driver_sha256=sha(here/"ReplayCore.lean"), runner_sha256=sha(here/"run.sh"))
(out/"status.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n")
print(json.dumps(report)[:650])
