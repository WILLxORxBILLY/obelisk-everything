from pathlib import Path
import os,collections,csv,hashlib,zipfile,json,datetime as dt,subprocess
home=Path.home();base=Path(__file__).resolve().parent;wt=base.parent;os.chdir(base)
start='2026-12-12T19:04:17.319-06:00';end='2026-12-12T20:06:38.000-06:00'
def utc(t):return dt.datetime.fromtimestamp(t,dt.timezone.utc).isoformat()
def stamp(s):return dt.datetime.fromisoformat(s).timestamp()
old={r['sha256'] for r in csv.DictReader(open('../Obeliskal-Theory/sources/artifacts.tsv'),delimiter='\t')}
edition={x.split('  ')[0] for x in Path('../Obeliskal-Theory/SHA256SUMS').read_text().splitlines()};plan={r['sha256'] for m in json.load(open('plan.json')).values() for r in m.values()}
git=lambda *a:subprocess.check_output(['git','-C',home/'Developer/obelisk-v6',*a],text=True)
work=[Path(x.split(' ',1)[1]) for x in git('worktree','list','--porcelain').splitlines() if x.startswith('worktree ')]
roots=[wt,*work,home/'.codex/visualizations/2026/12',home/'.codex/research',*sorted((home/'Developer').glob('obelisk*'))]
with open('worktrees.txt','w') as f:
 for w in work:
  f.write(str(w)+' '+git('-C',str(w),'rev-parse','HEAD')+git('-C',str(w),'status','--short'))
sha=lambda b:hashlib.sha256(b).hexdigest()
skip={'.git','.lake','build','.venv','venv','target','node_modules','.DS_Store','__pycache__','Obeliskal-Theory',base.name,'tmp','01a26cea-c1bf-74f0-aa1f-66031af16abf'}
paths=set()
for d in roots:
 if not d.is_dir():continue
 for here,ds,fs in os.walk(d):
  ds[:]=[x for x in ds if x not in skip]
  for x in fs:
   if x in skip or x.endswith(('.o','.olean','.ilean','.pyc','.bc','.dylib','.ir','.trace','.c','.olean.server','.olean.private')):continue
   p=Path(here)/x
   if not p.is_symlink() and p.is_file() and stamp(start)<=p.stat().st_mtime:paths.add(p)
for d in ('Downloads','Desktop','Documents'):
 for p in (home/d).glob('*'):
  if 'obelisk' in p.name.lower() and p.is_file() and not p.is_symlink() and p.stat().st_mtime>=stamp(start):paths.add(p)
seen=set();zs=set();members=set();hits=collections.Counter()
with open('paths.tsv','w') as f,open('members.tsv','w') as z:
 wf=csv.writer(f,delimiter='\t');wz=csv.writer(z,delimiter='\t')
 wf.writerow('path sha256 bytes time_utc window prior_index prior_edition replay'.split());wz.writerow('archive_hash member sha256 size prior_index prior_edition replay'.split())
 for p in sorted(paths):
  t=p.stat().st_mtime
  if t>stamp('2026-12-12T20:14:00-06:00'):continue
  if p.stat().st_size>256*1024**2:print('size exclusion',p);continue
  b=p.read_bytes();h=sha(b);era='window' if t<=stamp(end) else 'later'
  wf.writerow([p,h,len(b),utc(t),era,h in old,h in edition,h in plan]);seen.add(h);hits[era]+=1
  if p.suffix.lower()!='.zip':continue
  hits['zip_'+era]+=1
  if h in zs:continue
  zs.add(h)
  with zipfile.ZipFile(p) as zip:
   for fi in zip.infolist():
    if fi.is_dir():continue
    c=sha(zip.read(fi));wz.writerow([h,fi.filename,c,fi.file_size,c in old,c in edition,c in plan]);hits['members']+=1
    if fi.filename.endswith('.lean'):members.add(c)
print(hits,len(seen),'distinct file hashes',len(zs),'distinct archives',len(members),'distinct Lean members',len(members-edition-plan),'outside previous and current Lean replays')
for r in csv.DictReader(open('members.tsv'),delimiter='\t'):
 if r['sha256'] in members-edition-plan:print('Outside',r['member'])
