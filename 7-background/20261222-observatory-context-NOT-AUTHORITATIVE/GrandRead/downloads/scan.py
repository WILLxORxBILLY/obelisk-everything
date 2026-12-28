from pathlib import Path
from collections import Counter,defaultdict
import hashlib,io,json,os,re,stat,tarfile,zipfile
H=Path.home()/'Downloads'; O=Path(__file__).parent
tag=re.compile(r'causal.boundary.rigidity|quantum.cone|non.invertible.symmetr|viz.v6|3d.geometric.math|certificate.revision|certified.reduction|session.export|formalgen|handoff.search|session.map|codex.session|session.e506|obelisk|dualbond|phantom.codes|column.recovery|rulio|causal.net|wall.tome|majorana|one.bit|otherness|eta3|pijul|shannon_archive|symtft|s2-conjecture|steering_(?:session|investigation)|pairing.mirrors|boundary.cone.dynamics|forced.or.chosen|native.extension|missing.observation|operational.reconstruction|mind.meld',re.I)
neutral=re.compile(r'^(?:(?:complete.chat.founding|continuation|investigator|thread|session)[-_ ](?:archive|export|transcript)|(?:research.thread|archive(?: \d+)?|session[_-]\d+|codex_shares|formalgen-main|handoff_search_and_checks))',re.I)
deny=re.compile(r'cryptanaly|hash.attack|nist.recovery|\bECDLP\b|\bML-KEM\b|\bRSA\b|credential|password|recovery.codes|private.key|id_rsa|\.env(?:\.|$)|virus|bioweapon|exploit',re.I)
prune={'.git','.lake','node_modules','.venv','venv','site-packages','new-western-main','__MACOSX','__pycache__'}
entries=[]; seen_archive={}; restricted=0; skipped_links=0; offscope=0
A=('.zip','.tar','.tar.gz','.tar.bz2','.tar.xz','.tgz')
T={'.obl','.js','.ts','.ipynb','.cpp','.rst','.md','.lean','.py','.rs','.json','.jsonl','.txt','.tex','.pdf','.docx','.html','.tsv','.csv','.swift','.toml','.yaml','.yml','.out','.log'}
sha=lambda b:hashlib.sha256(b).hexdigest()
def fromzip(z):
 return [(i.filename,i.file_size,i.flag_bits,lambda i=i:z.read(i)) for i in z.infolist() if not i.is_dir()]
def fromtar(t):
 return [(i.name,i.size,0,lambda i=i:t.extractfile(i).read()) for i in t.getmembers() if i.isfile()]
def visit(p,source,size,depth=0,context=False):
 row=dict(path=p,status='archive_screened',bytes=size,depth=depth); entries.append(row)
 if depth>7 or size>4*1024**3:
  row['status']='archive_limits';return
 def consume(reader):
  members=fromzip(reader) if isinstance(reader,zipfile.ZipFile) else fromtar(reader)
  row.update(members=len(members),named_project_members=sum(bool(tag.search(n)) for n,_,_,_ in members))
  hasroot=bool(tag.search(Path(p.split('::')[-1]).name)) or p in {'COMPLETE_CHAT_FOUNDING_ARCHIVE.zip','CONTINUATION_ARCHIVE_TURNS_33_48.zip','CONTINUATION_ARCHIVE_TURNS_49_62.zip','session_1324.zip','session_1606.zip','SESSION_2048.zip','THREAD_ARCHIVE.zip'}
  relevant=context or hasroot or row['named_project_members']>0
  if not relevant and neutral.search(Path(p.split('::')[-1]).name):
   for n,b,flags,read in members:
    if not deny.search(n) and flags&1==0 and 0<b<300_000 and re.search(r'(readme|manifest|index|summary|handoff).*\.(md|txt|json)$',n,re.I):
     if re.search(rb'\bobelisk\b|\botherness\b',read()[:80000],re.I):relevant=True;break
  if p.split('::')[0] in {'conversations-000.zip','memories-000.zip','memories-0001.zip'}:
   row['status']='mixed_export_metadata_only';return
  if not relevant:
   row['status']='archive_no_scope_signal';return
  for n,b,flags,read in members:
   if any(x in prune for x in Path(n).parts) or deny.search(n):continue
   path=p+'::'+n
   if flags&1:
    entries.append(dict(path=path,status='encrypted_member',bytes=b));continue
   if n.lower().endswith(A):
    if b>256*1024**2:
     entries.append(dict(path=path,status='nested_archive_limits',bytes=b));continue
    visit(path,io.BytesIO(read()),b,depth+1,True)
   elif Path(n).suffix.lower() in T:
    record=dict(path=path,status='archive_member_listed',bytes=b)
    if b<=160*1024**2:
     record['sha256']=sha(read())
     record['status']='archive_member_fingerprinted'
    entries.append(record)
 try:
  if p.lower().endswith('.zip'):
   with zipfile.ZipFile(source) as r:consume(r)
  else:
   with tarfile.open(fileobj=source if isinstance(source,io.BytesIO) else None,name=None if isinstance(source,io.BytesIO) else source,mode='r:*') as r:consume(r)
 except Exception as e:
  row['status']='archive_unreadable';row['error_type']=type(e).__name__
for parent,ds,fs in os.walk(H,followlinks=False):
 ds[:]=sorted(x for x in ds if x not in prune and not x.startswith('.') and not deny.search(x) and not (Path(parent)/x).is_symlink())
 for f in sorted(fs):
  p=Path(parent)/f; rel=str(p.relative_to(H))
  if f.startswith('.') or deny.search(rel):restricted+=1;continue
  if p.is_symlink():skipped_links+=1;continue
  if not p.is_file():continue
  b=p.stat().st_size
  if f.lower().endswith(A):
   if not (tag.search(rel) or neutral.search(f) or p.parent==H):offscope+=1;continue
   visit(rel,p,b);continue
  named=bool(tag.search(rel) or neutral.search(f))
  if p.suffix.lower() not in T:continue
  direct_mentions=False
  if not named and 0<b<32_000_000 and p.suffix.lower() in {'.md','.lean','.py','.tex','.rs','.txt','.json','.csv','.html','.obl'} and (p.parent==H or re.search(r'(readme|handoff|summary|report|index|manifest)',f,re.I)):
   direct_mentions=bool(re.search(rb'\bobelisk\b|\brecursive otherness\b',p.read_bytes(),re.I))
  if named or direct_mentions:
   r=dict(path=rel,bytes=b,status='file_candidate',signal='name' if named else 'project word in plain-text file')
   if b<=160*1024**2:r['sha256']=sha(p.read_bytes())
   entries.append(r)
  else:offscope+=1
digests=defaultdict(list)
for d in entries:
 if 'sha256' in d:digests[d['sha256']].append(d['path'])
summary=dict(entries=len(entries),statuses=dict(Counter(x['status'] for x in entries)),fingerprinted=sum(map(len,digests.values())),unique_fingerprints=len(digests),exact_mirror_occurrences=sum(len(i)-1 for i in digests.values()),excluded_name_or_dotfile_count=restricted,skipped_file_links=skipped_links,other_scanned_candidates=offscope)
(O/'coverage.json').write_text(json.dumps(dict(base=str(H),summary=summary,entries=entries),indent=2)+'\n')
print(summary)
