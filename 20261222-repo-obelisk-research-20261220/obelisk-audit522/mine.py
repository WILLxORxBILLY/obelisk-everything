from gaps import *
import subprocess
pdf=str(Path.home()/'.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/bin/pdftotext')
def content(p):
 if p.suffix=='.pdf':return subprocess.run([pdf,str(p),'-'],stdout=-1,stderr=-3).stdout.decode(errors='replace')
 if p.suffix=='.docx':return subprocess.run(['textutil','-convert','txt','-stdout',str(p)],stdout=-1).stdout.decode(errors='replace')
 return p.read_text(errors='replace')
def clean(t):
 t=re.sub(r'\[([^\]]+)\]\([^)]*\)',r'\1',t)
 return ' '.join(t.replace('**','').replace(chr(96),'').split())
def extract(t):
 labels=[];pieces=[];limits=[]
 for m in re.finditer(r'(?ms)^\S.*?(?=\n\s*\n|\Z)',t):
  s=clean(m[0]);i=t.count('\n',0,m.start())+1
  if s.startswith('#'):labels.append((i,s[:150]))
  if len(s)<65 or s.startswith(('#','|','%','!','\\','<','http','Run ','python','import ','Page ')) or 'http' in s[:80]:continue
  if re.search('(?i)cannot|open question|does not|counterexample|conditional|remains open|requires|not prove',s):limits.append((i,s[:560]))
  pts=2*bool(re.search(r'(?i)theorem|we prove|exactly|if and only if|minimum|main result|sharp|necessary and sufficient|we show|counterexample|holds iff',s[:250]))+int(110<len(s)<700)-4*bool(re.search('(?i)verification log|replay|lean 4|session id|/Users/|github|file:|command|\\.lean|browser|manifest',s))
  pieces.append((pts,i,s[:800]))
 return labels,sorted(pieces,key=lambda x:-x[0])[:4],limits[:3]
if __name__=='__main__':
 cold={x['sha256']:x['compile_status']for x in map(json.loads,(W/'full-scale-audit-2026-12-19/full_pass_results.jsonl').read_text().splitlines())}
 earlier={x['file']:x['sha256']for x in read(C/'paths.csv')}
 prev={};seen={};rows=[];logs=[];archives=[];cache={}
 for j,x in enumerate(dirs,1):
  root=W/x['folder'];key=f'F{j:03d}'
  for p in sorted(walk(root),key=weight):
   if p.is_symlink():continue
   h=digest(p);before=earlier.get(str(p));dup=seen.setdefault(h,key);flag='same' if h==before else 'changed' if before else 'added'
   if h not in cache:
    t=content(p) if p.stat().st_size<25000000 else ''
    if re.search('(?i)cryptanalys|key.recovery|discrete.logarithm|attack on RSA|malware|credential theft|ml.kem|elliptic.curve.discrete',t):t=''
    lean=p.suffix=='.lean'
    decls=re.findall(r'(?m)^(?:(?:private|protected|noncomputable) )?(?:theorem|lemma)\s+([^\s:(]+)',t)if lean else []
    flags=re.findall(r'(?m)^\s*(?:axiom\s+\w+|sorry\b|admit\b)|:=\s*(?:sorry|by sorry)\b',t) if lean else []
    labels,ps,limits=extract(t[:120000]) if not lean and p.suffix!='.obl' else ([],[],[])
    cites=list(dict.fromkeys(re.findall(r'(?:https?://(?:arxiv.org|doi.org|journals.aps.org|link.springer.com|www.sciencedirect.com)/[^\s)\]}]+)',t)))
    cache[h]=dict(chars=len(t),decls=len(decls),names=' '.join(decls[:3]+decls[3:][-3:]),flags=len(flags),cold=cold.get(h,''),heading=' • '.join(z for i,z in labels[:4]),line=ps[0][1]if ps else 1,excerpt=ps[0][2]if ps else '',limit=next((s for i,s in limits if not ps or i!=ps[0][1]),''),citations=' '.join(cites[:10]))
   rows.append(dict(id=key,source=p,sha256=h,version=flag,first=dup,**cache[h]))
  for d,ds,fs in os.walk(root):
   ds[:]=[q for q in ds if q not in ignore and not q.startswith('.') and scope(q)]
   for f in fs:
    p=Path(d)/f
    if not f.endswith('.log') or not scope(f) or p.is_symlink() or p.stat().st_size>3000000:continue
    t=p.read_text(errors='replace')
    logs.append(dict(id=key,path=p,sha256=digest(p),positive=len(re.findall(r'(?i)\b(?:pass(?:ed)?|success(?:ful)?|verified|no errors)\b|depends on axioms',t)),warnings=len(re.findall('(?i)error:|failed|failure|timeout|unknown identifier|uses .sorry',t))))
 save('Files.csv',rows);save('Logs.csv',logs)
 for x in ar:
  p=Path(x['source']);h=digest(p);line=int(x['line']);t=''
  if x['id']!='MS158':
   if p.suffix=='.jsonl':
    r=json.loads(next(z for i,z in enumerate(p.open(),1) if i==line))['payload']
    t=r.get('last_agent_message','') or (' '.join(z.get('text','')for z in r.get('content',[])if isinstance(z,dict)) if r.get('role')=='assistant' else '')
   else:t=content(p)
  words=lambda q:set(re.findall('[a-z]{4,}',q.lower()))
  ps=[clean(q) for q in t.split('\n\n')if len(q)>50]
  best=max(ps,key=lambda q:len(words(q[:1100])&words(x['statement'])),default='')
  archives.append(dict(**x,sha256=h,chars=len(t),anchor=best[:750],proof_markers=len(re.findall(r'(?i)\bproof\b',t)),citations=' '.join(dict.fromkeys(re.findall(r'https?://[^\s)}\]]+',t[:200000])))[:900]))
 save('ArchiveSource.csv',archives)
 print(len(rows),len(cache),len(logs),[x['id'] for x in archives if not x['chars']])
