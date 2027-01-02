from pathlib import Path
import concurrent.futures,csv,os,re,subprocess,tempfile
from collections import defaultdict
stage=Path(__file__).resolve().parent
v7=Path.cwd().parent/"obelisk-v7"
missing=defaultdict(set)
for x in csv.DictReader((stage/"bundle-heads.tsv").open(),delimiter="\t"):
 if x["class"]=="mounted v7" and x["object_exists_before_import"]=="False":missing[x["source"]].add(x["sha"])
uncovered=set().union(*missing.values())
task=[]
while uncovered:
 p=max(missing,key=lambda q:len(missing[q]&uncovered))
 subset=missing.pop(p)&uncovered
 task.append((p,subset));uncovered-=subset
env=dict(os.environ,GIT_NO_LAZY_FETCH="1",GIT_OPTIONAL_LOCKS="0",GIT_CONFIG_NOSYSTEM="1",GIT_TERMINAL_PROMPT="0")
risk=re.compile(r'(?:private|credentials|api.key|password|\.env|cryptanalysis|postquantum|post-quantum)',re.I)
use=re.compile(r'\.(?:tex|md|lean|obl|org|json|csv|tsv|typ)$',re.I)
def execute(spec):
 p,refs=spec
 with tempfile.TemporaryDirectory(prefix="checkpoint-bundle-",dir=stage) as q:
  q=Path(q)
  def git(*args): return subprocess.run(["git","-c","maintenance.auto=false","-C",str(q),*map(str,args)],env=env,capture_output=True,timeout=100)
  git("init","--bare","-q")
  (q/"objects/info/alternates").write_text(str(v7/".git/objects")+"\n")
  imported=git("bundle","unbundle",p)
  if imported.returncode:
   return [(p,t,"failed import",0,0) for t in sorted(refs)],[]
  rr=[]; files=[]
  for t in sorted(refs):
   rev=git("rev-list","--objects",t,"--missing=print",f"^{t}^")
   misses=sum(x.startswith(b'?') for x in rev.stdout.splitlines())
   dd=git("diff-tree","--no-commit-id","--name-status","-r",t)
   changed=[v.partition("\t") for v in dd.stdout.decode(errors="replace").splitlines()]
   hits=[(path,flag) for flag,sep,path in changed if use.search(path) and not risk.search(path)]
   for path,flag in hits:
    if flag not in {"A","M"}:continue
    result=git("rev-parse",t+":"+path)
    digest=result.stdout.decode().strip() if result.returncode==0 else ""
    files.append((p,t,flag,path,digest))
   rr.append((p,t,"readable" if rev.returncode==0 and not misses else "partial",len(changed),len(hits)))
  return rr,files
with (stage/"mounted-checkpoint-receipts.tsv").open("w") as f,(stage/"mounted-checkpoint-files.tsv").open("w") as h:
 w=csv.writer(f,delimiter="\t");vw=csv.writer(h,delimiter="\t")
 w.writerow(("archive","commit","status","changed_paths","selected_text_path_count"));f.flush()
 vw.writerow(("archive","commit","delta","path","blob"));h.flush()
 with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
  futs=[pool.submit(execute,t) for t in task]
  for fut in concurrent.futures.as_completed(futs):
   try:
    summary,files=fut.result()
    w.writerows(summary); vw.writerows(files); f.flush(); h.flush()
   except subprocess.TimeoutExpired:continue
print(len(task),"bundle groups staged and discarded")
