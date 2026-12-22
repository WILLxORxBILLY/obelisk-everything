from pathlib import Path
from datetime import datetime as dt,timezone
from collections import Counter
import hashlib,os,csv,json,subprocess,zipfile
os.chdir(Path(__file__).resolve().parent)
home=Path.home(); wt=Path.cwd().parent
start,end=[dt.fromisoformat('2026-12-12T'+s+'-06:00').timestamp() for s in ['20:36:09','21:00:00']]
sha=lambda b:hashlib.sha256(b).hexdigest()
old={x.split()[0] for d in ('Otherness-Discoveries-2006','Obeliskal-Theory') for x in (wt/d/'SHA256SUMS').read_text().splitlines()}
old.update(r['lean_sha256'] for r in csv.DictReader(open(wt/'Otherness-Discoveries-2006/archive-lean.tsv'),delimiter='\t'))
old.update(x["sha256"] for x in csv.DictReader(open("records/addendum/baseline.tsv"),delimiter="\t"))
work=[Path(l[9:]) for l in subprocess.check_output(['git','-C',str(home/'Developer/obelisk-v6'),'worktree','list','--porcelain'],text=True).splitlines() if l.startswith('worktree ')]
with open('records/addendum/worktrees.txt','w') as f:
 for w in work:
  def git(*args):return subprocess.check_output(['git','-C',w,*args],text=True)
  f.write(str(w)+' '+git('rev-parse','HEAD')+git('status','--short'))
skip={'.git','.lake','build','.venv','venv','target','node_modules','.DS_Store','__pycache__','Obeliskal-Theory','Otherness-Discoveries-2006',Path.cwd().name,'tmp','01a26cea-c1bf-74f0-aa1f-66031af16abf'}
paths=set()
for d in [wt,*work,home/'.codex/visualizations/2026/12',home/'.codex/research',*sorted((home/'Developer').glob('obelisk*'))]:
 if d.is_dir():
  for here,ds,files in os.walk(d):
   ds[:]=[x for x in ds if x not in skip]
   for x in files:
    if x in skip or x.endswith(('.o','.olean','.ilean','.pyc','.bc','.dylib','.ir','.trace','.c','.olean.server','.olean.private')):continue
    p=Path(here)/x
    if not p.is_symlink() and p.is_file() and start<p.stat().st_mtime<=end:paths.add(p)
for d in ('Downloads','Desktop','Documents'):
 for p in (home/d).glob('*'):
  if 'obelisk' in p.name.lower() and p.is_file() and not p.is_symlink() and start<p.stat().st_mtime<=end:paths.add(p)
lean={};zips=set();seen=set()
with open('records/addendum/files.tsv','w') as f,open('records/addendum/members.tsv','w') as m:
 a,b=csv.writer(f,delimiter='\t'),csv.writer(m,delimiter='\t')
 a.writerow(['path','sha256','bytes','time_utc','prior_hash']);b.writerow(['zip_sha256','member','sha256','bytes','prior_hash']);n=0
 for p in sorted(paths):
  h=sha(p.read_bytes());seen.add(h)
  a.writerow([p,h,p.stat().st_size,dt.fromtimestamp(p.stat().st_mtime,timezone.utc).isoformat(),h in old])
  if p.suffix=='.lean':lean.setdefault(h,str(p))
  if p.suffix.lower()!='.zip' or h in zips:continue
  zips.add(h)
  with zipfile.ZipFile(p) as z:
   for member in z.infolist():
    if member.is_dir():continue
    v=sha(z.read(member));n+=1;b.writerow([h,member.filename,v,member.file_size,v in old])
    if member.filename.endswith('.lean'):lean.setdefault(v,member.filename)
print(len(paths),'file locations',len(seen),'distinct hashes',len(zips),'distinct zip archives',n,'entries read and CRC checked')
print(len(lean),'distinct Lean files,',len(set(lean)-old),'outside previous two collections or archived dependency list')
for h in set(lean)-old:print(h,lean[h])
