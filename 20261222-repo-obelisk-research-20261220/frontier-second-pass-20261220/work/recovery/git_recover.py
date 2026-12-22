from pathlib import Path
from collections import defaultdict
import csv
import hashlib
import os
import re
import subprocess

here = Path(__file__).resolve().parent
root = Path.cwd()
developer = root.parent
home = Path.home()
env = dict(os.environ, GIT_NO_LAZY_FETCH="1", GIT_OPTIONAL_LOCKS="0", GIT_CONFIG_NOSYSTEM="1", GIT_TERMINAL_PROMPT="0")
def git(args, data=None, limit=120):
    try:
        q=subprocess.run(["git","-c","core.fsmonitor=false","-c","maintenance.auto=false",*map(str,args)],env=env,input=data,capture_output=True,timeout=limit)
        return q.returncode,q.stdout.decode(errors="replace"),q.stderr.decode(errors="replace")
    except subprocess.TimeoutExpired:
        return 124,"","timeout"
def from_repo(repo,*cmd,data=None,limit=120):return git(["-C",repo,*cmd],data,limit)
def init(name, alternates):
    d=here/name
    d.mkdir(exist_ok=True)
    from_repo(d,"init","--bare","-q")
    (d/"objects/info/alternates").write_text("".join(str(p.resolve())+"\n" for p in sorted(set(alternates)) if p.is_dir()))
    return d

local_repos = [
 developer/"obelisk-v7",developer/"obelisk-v6",developer/"obelisk-v4",
 home/"ArkenOS/obelisk-v7-ship",home/"ArkenOS/qntm-oblsk/obelisk",
 home/"Documents/Archives/Obelisk/recovery-collection/recovered-developer-obelisk",
]
alt=[p/".git/objects" for p in local_repos]
alt.extend(p/"objects" for p in (root/"obelisk-paper-discovery-20261220/packs").glob("*") if p.is_dir())
roots=list(csv.DictReader((root/"obelisk-paper-discovery-20261220/git-roots.csv").open()))
sourced={}
relevant=re.compile(r'(?:^|/)(?:open-items\.md|remaining-scope\.(?:md|json))$|reconciliation-(?:handoff-)?20261013T(?:201000|203747)Z',re.I)
for r in roots:
 if r["status"] in ("unavailable","empty or incomplete"):
  path=Path(r["source"])
  raw=path if path.suffix==".git" else path/".git"
  if (raw/"objects").is_dir() and any(obj.is_file() for obj in (raw/"objects").glob("*/*")):
   sourced[path]=raw
stage=init("git-object-view",alt+[raw/"objects" for raw in sourced.values()])
hash_re=re.compile(r'^[0-9a-f]{40}$')
with (here/"git-rehydrated.tsv").open("w") as f, (here/"historical-target-paths.tsv").open("w") as h, (here/"bundle-heads.tsv").open("w") as b:
 gw=csv.writer(f,delimiter="\t"); tw=csv.writer(h,delimiter="\t"); bw=csv.writer(b,delimiter="\t")
 gw.writerow(("source","pack_indexes","raw_refs","local_commits","resolvable_candidates","complete_tip_trees","path_entries"))
 tw.writerow(("source","tip","blob","path"))
 bw.writerow(("class","source","bytes","ref","sha","object_exists_before_import","closure_status","distinct_commits_from_base"))
 for path,raw in sourced.items():
  refs=set()
  for ref in [raw/"HEAD",raw/"packed-refs",*list((raw/"refs").glob("**/*"))]:
   if ref.is_file():
    for l in ref.read_text(errors="replace").splitlines():
     parts=l.split()
     if parts and hash_re.fullmatch(parts[0]):
      refs.add(parts[0])
  indexes=list((raw/"objects/pack").glob("*.idx"))
  commits=set()
  for idx in indexes:
   code, listing, err=git(["verify-pack","-v",idx],limit=80)
   commits.update(l.split()[0] for l in listing.splitlines() if " commit " in l and hash_re.fullmatch(l.split()[0]))
  all_tips=refs or commits
  positive=complete=entries=0
  if all_tips:
   names=sorted(all_tips)
   _, availability, _ = from_repo(stage,"cat-file","--batch-check",data=("\n".join(names)+"\n").encode())
   valid=[l.split()[0] for l in availability.splitlines() if len(l.split())==3 and l.split()[1]=="commit"]
   positive=len(valid)
   for tip in valid[:120]:
    code, tree, err=from_repo(stage,"ls-tree","-r",tip)
    if code==0:
     complete+=1; entries+=len(tree.splitlines())
     for item in tree.splitlines():
      meta, _, name=item.partition("\t")
      if relevant.search(name):tw.writerow((path,tip,meta.split()[-1],name))
  gw.writerow((path,len(indexes),len(refs),len(commits),positive,complete,entries)); f.flush(); h.flush()
 v7=developer/"obelisk-v7"
 for archive in sorted(Path("/Volumes/Mini-Dump/OBELISK-V7-BUNDLES").glob("*.bundle")):
  code, listing, err=git(["bundle","list-heads",archive],limit=15)
  for l in listing.splitlines():
   head, name=l.split(maxsplit=1)
   exists=from_repo(v7,"cat-file","-e",head+"^{commit}")[0]==0
   if exists: check=from_repo(v7,"ls-tree",head,limit=15)[0]
   else: check=None
   bw.writerow(("mounted v7",archive,archive.stat().st_size,name,head,exists,"top-level tree readable" if check==0 else "missing locally","")); b.flush()
 thin=[Path(r["source"]) for r in roots if r["status"]=="unavailable" and r["source"].endswith(".bundle")]
 thin_stage=init("thin-bundle-view",alt)
 for archive in thin:
  _, listing, _ = git(["bundle","list-heads",archive])
  source_refs=[line.split(maxsplit=1) for line in listing.splitlines()]
  seen={head:from_repo(thin_stage,"cat-file","-e",head+"^{commit}")[0]==0 for head,name in source_refs}
  code, saved, diagnostic=from_repo(thin_stage,"bundle","unbundle",archive)
  for head,name in source_refs:
   rev,lst,err=from_repo(thin_stage,"rev-list","--objects",head,"--missing=print")
   missing=sum(v.startswith("?") for v in lst.splitlines())
   d,x,e=from_repo(thin_stage,"rev-list","--count",head,"--not","--alternate-refs")
   bw.writerow(("thin",archive,archive.stat().st_size,name,head,seen[head],f"import {code}, walk {rev}, missing {missing}",x.strip())); b.flush()
