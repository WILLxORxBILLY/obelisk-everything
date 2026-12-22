from pathlib import Path
import csv
import glob
import json
import os
import re
import sys

here = Path(__file__).resolve().parent
prior = here.parent.parent / "obelisk-results-20261220"
backup = Path("/Volumes/Mini-Dump/OBELISK-OUTSIDE-GIT-20261216")
secret = re.compile(r"(^|/)(?:\.env(?:[./]|$)|\.ssh(?:/|$)|credentials?(?:[./]|$)|\.git/|node_modules/|\.lake/|\.venv/|\.cache/|\.Trash(?:/|$))|(?:token|secret|password|credential|recovery.codes|preservation.agekey)", re.I)
project = re.compile(r"obelisk|oblsk|canonicle|canon-exp|otherness|exchange-and-reconstruction|palomar|chalkida|arkenos|researchpass|turn-master|lean-push|oneness|\.codex/visualizations|\.gemini/antigravity/brain", re.I)
paper = re.compile(r"paper|manuscript|preprint|article|monograph|memoir|dossier|write.?up|formula.atlas|white.?paper|working.note|submitted|arxiv|publication|proof.note", re.I)
archive = re.compile(r"\.(zip|7z|rar|tar|tgz|tbz2|txz|gz|zst|bz2|xz|lz4|cab|xar|wacz|epub|bundle|warc|age|zpaq|pack|cpio|iso)$", re.I)
semantic = re.compile(r"\b(?:READ(?:ME|OUT)|REPORT|RESULTS?|FINDINGS|RESEARCH|WORKING|DRAFT|SYNTHESIS|THEOREM|PROOF|HANDOFF|BRIEF|FRONTIER|DERIVATION|ANNOTATED)\b", re.I)
doc_ext = {".md", ".mdx", ".rst", ".org", ".adoc", ".txt", ".tex", ".ltx", ".typ", ".qmd", ".rmd", ".pdf", ".doc", ".docx", ".docm", ".odt", ".rtf", ".pages", ".wri", ".text", ".html", ".htm"}
pub_ext = doc_ext - {".md", ".mdx", ".rst", ".org", ".adoc", ".txt", ".text", ".html", ".htm"}
fix = re.compile(r"203747|201000|REMAINING-SCOPE|OPEN-ITEMS", re.I)

def load_prior():
    known_source = set()
    basenames = set()
    shas = {}
    with (prior / "register.csv").open(encoding="utf-8-sig") as f:
        for row in csv.DictReader(f):
            for key in ["source", "companion"]:
                if row[key]:
                    known_source.add(row[key])
                    basenames.add(Path(row[key]).name.casefold())
    for ext, size, digest, path in csv.reader((prior / "typeset.tsv").open(), delimiter="\t"):
        shas[digest] = path
    with (prior / "sources.csv").open(encoding="utf-8-sig") as f:
        for row in csv.DictReader(f):
            if row["sha256"]:
                shas[row["sha256"]] = row["source"]
    return known_source, basenames, shas

def manifest_inputs():
    for manifest in sorted(backup.glob("manifests*/*.tsv")):
        stem = manifest.name.removesuffix(".tsv")
        if stem.endswith(".old"):
            continue
        origin = "/" + stem.replace("__", "/")
        if secret.search(origin):
            continue
        with manifest.open() as f:
            for line in f:
                cols = line.rstrip("\n").split("\t", 3)
                if len(cols) != 4 or cols[0] != "F":
                    continue
                _, digest, size, label = cols
                try:
                    relative = json.loads(label)
                except ValueError:
                    continue
                source = origin.rstrip("/") + "/" + relative if relative else origin
                yield str(backup / "files" / source[1:]), source, size, digest

def tree_inputs():
    for name in ["volume-tree.txt", "seagate-tree.txt", "internal-containers.txt"]:
        if not (here / name).exists():
            continue
        with (here / name).open(errors="replace") as f:
            for line in f:
                p = line.rstrip("\n")
                if p.startswith("/"):
                    yield p, p, "", ""

def main():
    known, basenames, shas = load_prior()
    counts = {}
    candidates = {"containers": [], "docs": [], "open-items": []}
    for inputs in [manifest_inputs(), tree_inputs()]:
        for path, origin, size, digest in inputs:
            scope = "Mini-Dump manifest" if path != origin else (path.split("/")[2] if path.startswith("/Volumes/") else "internal")
            counts[scope] = counts.get(scope, 0) + 1
            if secret.search(origin):
                continue
            file = Path(origin)
            ext = file.suffix.casefold()
            duplicate = shas.get(digest, "") or (origin if origin in known else "")
            row = [scope, path, origin, size, digest, duplicate, "known basename" if file.name.casefold() in basenames else ""]
            if fix.search(file.name):
                candidates["open-items"].append(row)
            if archive.search(file.name) and (path.startswith("/Volumes/") or project.search(path) or paper.search(file.name)):
                candidates["containers"].append(row)
            elif project.search(origin) and (ext in pub_ext or (ext in doc_ext and (paper.search(origin) or semantic.search(file.stem))) or (not ext and (paper.search(file.name) or semantic.search(file.name)))):
                candidates["docs"].append(row)
    for key, values in candidates.items():
        with (here / f"{key}.csv").open("w", newline="") as f:
            w = csv.writer(f)
            w.writerow(["scope", "path", "origin", "size", "digest", "prior_exact_or_origin", "basename_status"])
            w.writerows(sorted(values, key=lambda row: row[1]))
        counts[key] = len(values)
    print(json.dumps(counts, indent=2, sort_keys=True))
    (here / "screen-counts.json").write_text(json.dumps(counts, indent=2, sort_keys=True) + "\n")

if __name__ == "__main__":
    main()
