"""Count the catalogue (j4-lean-ready, agent-written). Also count drafted declarations and sorries.
Run: cd <folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python count_catalogue.py"""
import csv, glob, re, collections
rows = list(csv.DictReader(open("catalogue.tsv"), delimiter="\t"))
c = collections.Counter()
for r in rows:
    d = r["decision"]
    key = ("DRAFTED" if d.startswith("DRAFTED") else
           "ALREADY-IN-LEAN" if d.startswith("ALREADY") else
           d.split()[0])
    c[key] += 1
print("catalogue rows:", len(rows))
for k, v in sorted(c.items()):
    print(f"  {k}: {v}")
print("by package:", dict(collections.Counter(r['pkg'] for r in rows)))
tot_thm = tot_sorry = tot_def = 0
for f in sorted(glob.glob("drafts/*.lean")):
    s = open(f).read()
    th = len(re.findall(r"^(theorem|lemma) ", s, re.M))
    de = len(re.findall(r"^(def|abbrev|structure) ", s, re.M))
    so = len(re.findall(r"\bsorry\b", s))
    tot_thm += th; tot_def += de; tot_sorry += so
    print(f"{f}: theorems {th}, defs {de}, sorry {so}")
print(f"total: theorems {tot_thm}, defs {tot_def}, sorry {tot_sorry}")
