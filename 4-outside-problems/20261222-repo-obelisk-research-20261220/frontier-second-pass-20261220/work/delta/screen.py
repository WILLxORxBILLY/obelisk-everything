"""Normalize the delta catalogs and expose candidate research files for review."""
from collections import Counter, defaultdict
import csv
from pathlib import Path
import re

base = Path.cwd()
work = base / "frontier-second-pass-20261220"
out = work / "work/delta"
allow = re.compile(r"/(?:fourth-moment-all-n|obelisk-frontier-lean|\.codex/worktrees|ArkenOS/obelisk-v7-ship/palomar|Documents/Archives)/", re.I)
exclude = re.compile(r"(?:/open-probs(?:-[^/]*)?/|/em-p[0-9]|/B07(?:/|[-_])|dlog|cryptanal|factoring|post.quantum|x25519|elliptic.curve|ecdlp|ffdhe|private-key|lattice-attack|rsa-|shor-|mlkem|aes-recovery|password)",re.I)
irrelevant = re.compile(r"(?:/(?:node_modules|\.git|\.lake|venv|__pycache__|assets|turns|transcripts|vendor|svg|raw|inputs|packages|archive-corpus|recovered_repo)/|\.(?:html?|jsonl?|js|svg|zip|pdf|png|css|ipynb|plist|mjs|mmd)$)",re.I)
signal = re.compile(r"(?:no.go|obstruction|counterexample|refut|disproof|classification|sharp |theory|positive result|proof|\btheorem\b|rigidity|dimension|witness|infeas|numerator|multiplicit|exact|saturat|entropy|hypercontrac|algebra|commutat|bound|lemma|orbit|classification)",re.I)
summary = re.compile(r"(?:FINDINGS|RESULTS?|REPORT|README|SUMMARY|CONCLUSION|THEOREMS?|PROOF(?:S)?|CLOSEOUT|NEXT|CHANGES|AUDIT|NOTES|STATUS|ABSTRACT|MAIN|derivation|analysis|witness)",re.I)
sources = set()
for f,fields in [("Decisions.csv",["file"]),("Expanded.csv",["source","companion"])]:
    for row in csv.DictReader((base/"frontier-audit-20261220"/f).open(encoding="utf-8-sig")):
        for field in fields:
            label=row.get(field,"")
            if label.startswith("file://"):
                label=label[7:].split("#")[0]
            if label.startswith("/"):
                sources.add(label)
selected=defaultdict(list)
c=Counter()
with (work/'NewLeads.csv').open() as f:
    for row in csv.DictReader(f):
        path=row["path"]
        c["rows"]+=1
        if exclude.search(path):
            c["excluded by scope"]+=1
            continue
        c["non-problem scope rows"]+=1
        if path in sources:
            c["first pass exact path"]+=1
        if irrelevant.search(path):
            c['non-authoritative containers']+=1
            continue
        if not signal.search(row["excerpt"]) and not summary.search(Path(path).stem):
            c['lower-signal lines']+=1
            continue
        selected[path].append(row)
c["unique high signal source paths"]=len(selected)
with (out/"candidates.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t")
    w.writerow(["focus","covered","hits","path","line","score","excerpt"])
    for path,rows in sorted(selected.items()):
        row=max(rows,key=lambda x:(bool(signal.search(x["excerpt"])),int(x["score"])))
        w.writerow([bool(allow.search(path)),path in sources,len(rows),path,row["line"],row["score"],row["excerpt"]])
print(c)
