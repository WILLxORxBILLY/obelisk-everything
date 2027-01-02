from remote import *
from collections import Counter
import hashlib,io
os.environ.update(GIT_NO_LAZY_FETCH='1',GIT_OPTIONAL_LOCKS='0',GIT_TERMINAL_PROMPT='0',GIT_CONFIG_NOSYSTEM='1')
def git(d,*args,data=None):
 r=subprocess.run(['git','-c','core.fsmonitor=false','-c','maintenance.auto=false','-C',str(d),*args],input=data,capture_output=True,timeout=120)
 return r.stdout if r.returncode==0 or len(r.stdout)>75 else b''
def getbatch(d,hashes):
 for j in range(0,len(hashes),70):
  reader=io.BytesIO(git(d,'cat-file','--batch',data=('\n'.join(hashes[j:j+70])+'\n').encode()))
  for _ in hashes[j:j+70]:
   x=reader.readline().split()
   if len(x)!=3:continue
   v=reader.read(int(x[2]));reader.read(1)
   yield x[0].decode(),v
def label(b):
 if b'%PDF-' in b[:32]:return 'PDF','',0
 if b'\0' in b[:1000]:return 'binary','',0
 t=b.decode(errors='replace')
 if re.search(r'(?i)cryptanaly|cryptograph|discrete.log|\bRSA\b|\bAES\b|api[_ -]?key|password|private key|@gmail|BEGIN [A-Z]* PRIVATE',t):return 'excluded','',0
 hh=re.search(r'(?im)^(?:# |\\title\s*\{|title:\s*|= |<title>)([^\n]{3,220})',t)
 ns=len(re.findall(r'(?im)^(?:#{1,5}\s*|(?:private |protected )?)(?:theorem|lemma|proof|proposition|corollary|conjecture|hypothesis|counterexample|main result)\b|\\begin\{(?:theorem|lemma|proof|conjecture|proposition|corollary)',t))
 tags=[]
 for k,p in [('typeset',r'\\(?:documentclass|begin\{abstract|title\{)'),('abstract',r'(?im)^#{0,3} *abstract\b'),('paper',r'(?i)\b(?:manuscript|paper|preprint|publishable|submission|monograph)\b'),('result',r'(?i)\b(?:theorem|proof|claim|conjecture|counterexample|hypothesis|novelty|prior art|refuted|no-go|sharp|optimality|impossible|separation|result)\b')]:
  if re.search(p,t):tags.append(k)
 return '+'.join(tags),hh[1][:180] if hh else '',ns
if __name__=='__main__':
 bundles=Path('packs');bundles.mkdir(exist_ok=True)
 sources=[];dups=set()
 for l in Path('bundlelist.txt').read_text().splitlines()+[str(p) for p in Path('/Volumes/Mini-Dump/OBELISK-OUTSIDE-GIT-20261216').glob('*.bundle')]:
  p=Path(l)
  if not p.is_file() or b'git bundle' not in p.open('rb').read(24):continue
  h=hashlib.sha256(p.read_bytes()).hexdigest()
  if h in dups:continue
  dups.add(h);d=(bundles/h[:13]).resolve()
  if not d.exists():
   subprocess.run(['git','clone','-q','--bare','--mirror',str(p),str(d)],capture_output=True,timeout=75)
  sources.append((d,str(p)))
 for l in open('roots.txt'):
  d=Path(l.strip())
  if not re.search(r'(?i)obelisk|oblsk|palomar|canonicle|turn-master|lean-push|/history\.git$',str(d)) or d.name in ['memory','source','destination'] or 'uv-cache' in str(d):continue
  sources.append((d,str(d)))
 common=set();seen=set();scanned=set()
 with open('git-roots.csv','w') as rr,open('git-files.csv','w') as gg,open('git-text.csv','w') as hh,open('git-heads.tsv','w') as bb:
  rw=csv.writer(rr);gw=csv.writer(gg);hw=csv.writer(hh)
  rw.writerow(['source','location','status','refs','objects','paths','new_text']);gw.writerow(['source','sha','path']);hw.writerow(['sha','sha256','size','tags','title','markers'])
  for d,origin in sources:
   try:
    com=git(d,'rev-parse','--path-format=absolute','--git-common-dir').decode().strip()
    if not com or com in common:
     rw.writerow([origin,d,'shared' if com else 'unavailable',0,0,0,0]);continue
    common.add(com)
    refs=git(d,'for-each-ref','--format=%(objectname)').splitlines()
    for x in refs:print(x.decode(),origin,sep='\t',file=bb)
    objs=git(d,'rev-list','--objects','--all','--reflog').decode(errors='replace').splitlines()
    which={};cnt=0
    for l in objs:
     h,_,p=l.partition(' ')
     if not p or not valid(d.name,p) or re.search('(?i)(?:transcript|messages|session-log|user.input|rollout-|conversation|tool.results|credentials|/prompts/|/\.git|/archives/claude|chat_export)',p):continue
     cnt+=1
     if (h,p) not in seen:gw.writerow([origin,h,p]);seen.add((h,p))
     if h not in scanned:which[h]=p
    raw=git(d,'cat-file','--batch-check=%(objectname) %(objecttype) %(objectsize)',data=('\n'.join(which)+'\n').encode()) if which else b''
    ids=[l.split()[0].decode() for l in raw.splitlines() if len(l.split())==3 and l.split()[1]==b'blob' and int(l.split()[2])<3000000]
    before=len(scanned)
    for k,b in getbatch(d,ids):
     scanned.add(k);tags,t,n=label(b)
     if tags=='excluded':continue
     hw.writerow([k,hashlib.sha256(b).hexdigest(),len(b),tags,t,n])
    rw.writerow([origin,d,'walked' if objs else 'empty or incomplete',len(refs),len(objs),cnt,len(scanned)-before]);print(d.name,len(refs),len(objs),cnt,len(scanned)-before,flush=True)
    for f in (rr,gg,hh,bb):f.flush()
   except Exception as err:rw.writerow([origin,d,type(err).__name__,0,0,0,0])
