from pathlib import Path
from collections import Counter
import csv
import hashlib
import os
import re
import subprocess

out = Path(__file__).resolve().parent
project = Path.cwd()
prior = project / "obelisk-paper-discovery-20261220"
root_rows = list(csv.DictReader((prior / "git-roots.csv").open()))
previous = {row["sha256"] for row in csv.DictReader((prior / "git-text.csv").open())}
for path in (prior / "works.csv", project / "obelisk-results-20261220/sources.csv"):
    for rec in csv.DictReader(path.open()):
        for key, value in rec.items():
            if key in ("sha256", "digest", "hash") and value:
                previous.add(value)
seen = set()
env = dict(os.environ, GIT_NO_LAZY_FETCH="1", GIT_OPTIONAL_LOCKS="0", GIT_CONFIG_NOSYSTEM="1", GIT_TERMINAL_PROMPT="0")
def git(args, cwd=None, data=None):
    return subprocess.run(["git","-c","core.fsmonitor=false","-c","maintenance.auto=false",*args],cwd=cwd,env=env,input=data,capture_output=True,timeout=90)
def scrub(text):
    return text.replace("\t"," ").replace("\n"," ").strip()
skip = re.compile(r'^(?:\.git|\.lake|node_modules|build|vendor|\.venv|\.cache|\.arkenos|[^/]*(?:credential|secret|password|keychain|cryptanalysis)[^/]*)$',re.I)
secret = re.compile(r'cryptanaly|discrete.log|\b(?:RSA|AES|ML.KEM|ECDLP|FFDHE)\b|api[_ -]?key|password|private key|BEGIN [A-Z]* PRIVATE',re.I)
paper = re.compile(r'(?im)^(?:#{1,5}\s*|\\begin\{)(?:theorem|proposition|corollary|proof|conjecture|lemma|main result|sharp|exact|abstract|findings)\b')
title = re.compile(r'(?m)^(?:#\s+|\\title\s*\{)([^\n]{2,180})')
target = re.compile(r'(^|/)(?:open-items\.md|remaining-scope\.(?:md|json))$|reconciliation-(?:handoff-)?20261013T(?:201000|203747)Z',re.I)
extensions = {".md",".tex",".lean",".org",".typ",".rst"}
with (out/"git-dispositions.tsv").open("w") as f, (out/"worktree-unique.tsv").open("w") as v:
    w=csv.writer(f,delimiter="\t"); details=csv.writer(v,delimiter="\t")
    w.writerow(("path","git_pointer","head","git_status","refs","tracked_target_paths","loose_text","novel_bytes","new_result_texts"))
    details.writerow(("root","path","sha256","bytes","result_markers","title"))
    for r in root_rows:
        if r["status"] not in ("unavailable","empty or incomplete"):
            continue
        p = Path(r["source"])
        if p.is_file() or not p.is_dir():
            w.writerow((p,"","","archive or unavailable",0,0,0,0,0)); continue
        marker = p/".git"
        pointer = marker.read_text(errors="replace").strip() if marker.is_file() else ""
        suspect = p if p.suffix == ".git" else marker
        check = git(["-C",str(p),"rev-parse","--verify","HEAD"])
        head = check.stdout.decode().strip() if check.returncode == 0 else ""
        refs = git(["-C",str(p),"for-each-ref","--format=%(objectname)"])
        lines = git(["-C",str(p),"rev-list","--objects","--all","--reflog"]) if refs.returncode == 0 else refs
        targets = [line for line in lines.stdout.decode(errors="replace").splitlines() if target.search(line.partition(" ")[2])]
        status = "HEAD resolved" if head else "refs or Git directory fail validation" if check.returncode else "no HEAD"
        if pointer and not Path(pointer.partition(":")[2].strip()).exists(): status = "broken gitdir link"
        if not head and not pointer and suspect.is_dir():
            object_files = sum(1 for a in (suspect/"objects").glob("*/*") if a.is_file())
            status += f", {object_files} object files"
        files=0; new=0; count=0
        if "/.codex/worktrees/" in str(p) or p.name=="obelisk-v5-pr70":
            for folder,dirs,fn in os.walk(p, followlinks=False):
                dirs[:] = [d for d in dirs if not skip.search(d)]
                for name in fn:
                    q = Path(folder)/name
                    if skip.search(name) or q.suffix.lower() not in extensions or q.is_symlink():
                        continue
                    try:
                        if q.stat().st_size > 3_000_000:
                            continue
                        b=q.read_bytes()
                    except OSError:
                        continue
                    files += 1
                    h=hashlib.sha256(b).hexdigest()
                    if h in previous or h in seen:
                        continue
                    seen.add(h)
                    s=b.decode(errors="replace")
                    if secret.search(s):
                        continue
                    new += 1
                    n=len(paper.findall(s))
                    if n:
                        count += 1
                        t=title.search(s)
                        details.writerow((p,q,h,len(b),n,scrub(t[1]) if t else ""))
            v.flush()
        w.writerow((p,pointer,head,status,len(refs.stdout.splitlines()),len(targets),files,new,count)); f.flush()
