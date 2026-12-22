"""Snapshot moving local evidence. A source hit indicates a candidate, never a proof."""
from pathlib import Path
from collections import Counter, defaultdict
import csv, os, datetime, subprocess as sp, re, hashlib, zipfile
out=Path(__file__).resolve().parent; ws=out.parent; dev=ws.parent
lo,hi=[datetime.datetime.fromisoformat(s+'+00:00') for s in ['2026-12-12T04:07:37.002','2026-12-13T04:07:37.002']]
def git(repo,*args):
 return sp.check_output(['git','-C',str(repo),*args],text=True).strip()
def save(name,head,rows):
 with (out/name).open('w') as f:
  w=csv.writer(f,delimiter='\t');w.writerow(head.split());w.writerows(rows)
def sha(b):return hashlib.sha256(b).hexdigest()
def stamp(t):return datetime.datetime.fromtimestamp(t,datetime.timezone.utc).isoformat(timespec='milliseconds')
roots=set();repos=[];commits=[];paths=[];missing=[];sources=[];decl=[];members=[]
for repo in sorted([dev/'obelisk']+list(dev.glob('obelisk-v[2-6]'))):
 log=git(repo,'log','--all','--since-as-filter='+lo.isoformat(),'--until='+hi.isoformat(),'--format=%H%x09%cI%x09%s')
 for l in log.splitlines():
  c,t,summary=l.split('\t',2);commits.append([repo.name,c,t,summary])
 for line in git(repo,'worktree','list','--porcelain').splitlines():
  if line.startswith('worktree '):
   path=Path(line[9:]);roots.add(path)
  if line.startswith('HEAD '): repos.append([path,line[5:],int(path.is_dir())])
roots.update([p for p in dev.glob('obelisk*') if p.is_dir()])
sessions=list(csv.DictReader(open(out/'answers.tsv'),delimiter='\t'))
ids={x['thread'] for x in sessions}|{x['parent'] for x in sessions}
vis=Path.home()/'.codex/visualizations'
for d in (vis/'2026').glob('*/*/*'):
 if d.name in ids:roots.add(d)
seen=set()
def scan(b,src,path,when):
 h=sha(b);sources.append([src,path,when,len(b),h])
 if h in seen:return
 seen.add(h)
 ext=path.split('.')[-1].lower()
 if ext not in {'lean','md','tex','rst'}:return
 s=b.decode('utf-8','replace')
 pattern = r'^(?:(?:@\[[^\]]*\]|private|protected|noncomputable|local|unsafe)\s+)*(theorem|lemma|axiom)\s+(\S+)' if ext=='lean' else r'^\s*(?:#+\s+|\*\*|\\begin\{)([^\n]{0,85}?(?:theorem|lemma|corollary|proposition|conjecture|counterexample|obstruction|falsification|claim\b))([^\n]{0,75})'
 for m in re.finditer(pattern,s,re.M|re.I):
  decl.append([h,src,path,1+s.count('\n',0,m.start()),m[1],m[2]])
def readfile(p):
 if p in files:return
 files.add(p)
 try:
  t=p.stat().st_mtime
  if not(lo.timestamp()<=t<hi.timestamp()):return
  ext=p.suffix.lower()
  if ext=='.zip':
   with zipfile.ZipFile(p) as z:
    for a in z.infolist():
     if a.is_dir():continue
     members.append([str(p),a.filename,a.file_size,a.CRC])
     if Path(a.filename).suffix.lower() in {'.lean','.md','.tex','.rst'} and a.file_size<20e6:
      scan(z.read(a),str(p),a.filename,stamp(t))
  elif ext in {'.md','.lean','.tex','.rst','.pdf','.html','.py'}:
   scan(p.read_bytes(),'disk',str(p),stamp(t))
 except (OSError,zipfile.BadZipFile) as e:missing.append([str(p),str(e)])
files=set()
for root in sorted(roots,key=str):
 if not root.is_dir():missing.append([str(root),'missing']);continue
 if root!=ws and ws in root.parents:continue
 for parent,dirs,fs in os.walk(root,onerror=lambda x:missing.append([root,str(x)])):
  dirs[:]=[d for d in dirs if d not in ['.lake','.git','node_modules','.venv','__pycache__','.cache','venv','site-packages','.elan','.tox',out.name] and Path(parent)/d not in roots-{root,ws/'chatgpt-intake',ws/'operational-transgression'}]
  for f in fs:
   if f.lower().endswith(('.md','.lean','.tex','.rst','.pdf','.py','.zip','.html')):readfile(Path(parent)/f)
for repo,c,t,summary in commits:
 for name in git(dev/repo,'diff-tree','--no-commit-id','--name-only','-r','--diff-filter=AM',c+'^1',c).splitlines():
  if name.endswith('.lean') and not name.startswith('Guardrails/'):scan(git(dev/repo,'show',c+':'+name).encode(),repo+'@'+c,name,t)
save('commits.tsv','repo sha committed subject',commits);save('worktrees.tsv','path head present',repos)
save('sources.tsv','origin path utc bytes sha256',sources);save('declarations.tsv','sha256 origin path line kind_or_heading name_or_tail',decl)
save('archives.tsv','archive member bytes crc32',members);save('scan-errors.tsv','path problem',missing)
print('worktrees',len(repos),'commits',len(commits),'paths visited',len(files),'zips',len(set(r[0] for r in members)),len(members),'source rows',len(sources),'distinct hashes',len(seen),'errors',len(missing))
print('distinct file hashes by suffix',Counter(k.split('.')[-1] for k in {r[4]:r[1] for r in sources}.values()))
print('Lean',Counter(x[4] for x in decl if x[2].endswith('.lean')),'written',sum(not x[2].endswith('.lean') for x in decl))
print('roots with hits',Counter(x[1].split('/')[4] for x in sources if x[0]=='disk'))
print(missing[:6])
