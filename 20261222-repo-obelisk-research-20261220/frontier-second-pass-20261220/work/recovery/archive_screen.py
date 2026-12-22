from pathlib import Path
import concurrent.futures
import csv
import os
import re
import subprocess
import time

home = Path.home()
out = Path(__file__).resolve().parent
project = Path.cwd()
roots = (
    Path("/Volumes/Canonicle-Eval-Backup/exports"),
    Path("/Volumes/Mini-Dump/Exports-Offload-20261103T202422Z"),
    Path("/Volumes/Mini-Dump/Exports-Offload-20261103T202625Z"),
    Path("/Volumes/Mini-Dump/HERMES-CONTINUITY-OFFBOX-20261103"),
    Path("/Volumes/Mini-Dump/OBELISK-ARCHIVE-2026-12-18"),
    Path("/Volumes/Mini-Dump/clean-break-staging"),
    Path("/Volumes/Mini-Dump/OBELISK-OUTSIDE-GIT-20261216/files/Users/will/Developer"),
    home / "Documents/Archives/Obelisk/recovery-collection",
)
want = re.compile(r'(^|/)(?:open-items\.md|remaining-scope\.(?:md|json))$|reconciliation-(?:handoff-)?20261013T(?:201000|203747)Z',re.I)
tar = re.compile(r'\.(?:tar(?:\.(?:gz|zst|lz4|xz|bz2))?|tgz|tbz2|txz|zip|rar|7z)$',re.I)
private = re.compile(r'(?:(^|/)(?:job-hunt|private-evals|team-private|personal|\.git|\.lake|node_modules|__MACOSX|credentials)(?:/|$)|keychain|secret|password|\.(?:age|gpg)$)',re.I)
lead = re.compile(r'(?:^|/)(?:report|paper|preprint|results?|findings|theorems?|proof|readme|synthesis|breakthrough|final-synthesis)\.(?:md|tex|pdf)$',re.I)
archive_match = re.compile(r'^(?:[A-Za-z0-9_./ -]*)(?:obelisk|exports|handoff|october|turn-master|proof|reconcil|history)',re.I)
candidates = {}
for index, root in enumerate(roots):
    for folder, dirs, files in os.walk(root, followlinks=False):
        dirs[:] = [d for d in dirs if not private.search(d)]
        for name in files:
            path = Path(folder) / name
            if private.search(str(path)) or not tar.search(name):
                continue
            try:
                size = path.stat().st_size
            except OSError:
                continue
            if want.search(str(path)) or (size >= 200_000_000 and (archive_match.search(name) or index in (4,5))) or (index < 4 and archive_match.search(name)):
                candidates[str(path)] = size
prior=project / "obelisk-paper-discovery-20261220/archives/research-container-inventory.csv"
for d in csv.DictReader(prior.open()):
    if "deferred" in d["decision"] and Path(d["container"]).is_file():
        candidates[d["container"]]=int(d["bytes"])
def scan(pair):
    path, size = pair
    start = time.monotonic()
    try:
        p = subprocess.run(["/usr/bin/bsdtar","-tf",path],capture_output=True,timeout=180)
        lines = p.stdout.decode("utf-8",errors="replace").splitlines()
        status = "complete" if p.returncode == 0 else "error " + str(p.returncode) + " " + p.stderr.decode("utf-8",errors="replace").splitlines()[-1][:150]
    except subprocess.TimeoutExpired as e:
        lines=(e.stdout or b"").decode("utf-8",errors="replace").splitlines()
        status="partial timeout"
    exact=[q for q in lines if want.search(q) and not private.search(q)]
    studies=[q for q in lines if lead.search(q) and not private.search(q)]
    nest=[q for q in lines if tar.search(q) and not private.search(q) and re.search('obelisk|reconcil|hand.?off|archive|turn.master',q,re.I)]
    return path,size,status,len(lines),exact,studies,nest,round(time.monotonic()-start,2)
with (out/"container-recovery.tsv").open("w") as f, (out/"archive-members.tsv").open("w") as h:
    w=csv.writer(f,delimiter="\t"); v=csv.writer(h,delimiter="\t")
    w.writerow(("archive","bytes","status","members","target_hits","research_named","nested_research","seconds"))
    v.writerow(("archive","class","member"))
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        jobs=[pool.submit(scan,p) for p in sorted(candidates.items(),key=lambda pair:(not want.search(pair[0]),pair[1]))]
        for job in concurrent.futures.as_completed(jobs):
            path,size,status,n,exact,studies,nest,elapsed=job.result()
            w.writerow((path,size,status,n,len(exact),len(studies),len(nest),elapsed)); f.flush()
            for t, matches in (("target",exact),("research",studies),("nested",nest)):
                v.writerows((path,t,q) for q in matches)
            h.flush()
            if exact: print("target hit:",path,exact,flush=True)
print(len(candidates), "chosen archives examined")
