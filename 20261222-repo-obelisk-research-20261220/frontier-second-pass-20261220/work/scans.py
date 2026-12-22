from pathlib import Path as P
from collections import Counter
import hashlib,sys,re,csv,json,os,time,subprocess,itertools,zipfile
h=P.home();base=P.cwd();old=base.parent/'obelisk-paper-discovery-20261220'
ignore={'.git','.lake','venv','.venv','node_modules','__pycache__','dist','build','target','vendor','cache','Caches','.npm','site-packages','.cargo','Library','Applications','System','Secrets','.ssh','.gnupg','.env','secrets','.Trash','Pods','.swiftpm','.build','.next','frontier-audit-20261220',base.name,old.name,'obelisk-results-20261220'}
skip=re.compile(r'password|credential|\.pem|\.token|keychain|oauth|[._-]secrets?|[._-]privkey|b07[-_]|/rsa[-_/]|/cryptanaly|factorization-of-rsa',re.I)
def walk(d):
 if not d.is_dir():return
 for a,b,c in os.walk(d,onerror=lambda x:print('ERROR',x,flush=True)):
  b[:]=[x for x in b if x not in ignore and not skip.search(x)]
  for x in c:
   if not skip.search(x):yield P(a)/x
def digest(z):return hashlib.sha256(z).hexdigest()
def table(f):return csv.DictReader(open(f,encoding='utf-8-sig'))
def rows(n,label):
 f=open(n+'.csv','w');w=csv.writer(f);w.writerow(label.split());return f,w
pat=re.compile(r'(?i)\bobelisk\w*|\boblsk\b|obelisk-v\d|qntm-obl|canonicle|palomar[/. -]|Wyner|Clifford (?:heat|entropy|hypercontractivity)|shadow.kernel|spin.convolution|Sibson|conditional Rényi|FourteenAND|two.point landing|return16\.obl|shared.cut|Hamming shell')
claims=re.compile(r'(?i)\b(?:theorem|theor[eè]me|conjecture|sharp|counterexample|impossibility|breakthrough|proof|refutation|lower bound|upper bound|optimal|certifi(?:ed|cate)|no.go|resolved|superseded|iff|frontier|preprint|unconditional|retract\w*)\b')
strong=re.compile(r'(?i)(?:theorem [0-9A-G]|counterexample|open question|open problem|arxiv:|doi\.org/|\\begin\{theorem\}|exact minimum|sharp threshold|proof gap|refut(?:ed|es)|disprov(?:es|ed)|tight bound|necessary and sufficient|first known|verified in Lean|matching lower|sharp constant|we prove|resolves? (?:the|a)|not valid|\\title\{)')
excluded=re.compile(r'(?i)cryptanaly|RSA[- ]?2048|elliptic.curve discrete|credential[s:]|private key|password.|(?:bearer|token|cookie)[ =:]+.{8}')
def chat():
 f,w=rows('Messages','channel path_sha256 bytes records decoded_messages user assistant malformed obelisk_messages claim_signals linked_thread compressed')
 g,v=rows('ConversationLeads','channel path_sha256 line role time message_sha256 score published_id_or_filename')
 counts=Counter()
 for name,root in [('Codex',h/'.codex/sessions'),('Codex archive',h/'.codex/archived_sessions'),('Claude',h/'.claude/projects'),('ArkenOS',h/'Library/Application Support/arkenOS/agent/sessions'),('Cursor',h/'.cursor/projects')]:
  for p in walk(root):
   if not p.name.endswith(('.jsonl','.jsonl.zst')) or p.is_symlink():continue
   compressed=p.suffix=='.zst'
   loc=digest(str(p).encode());total=users=assist=miss=related=tags=0;found=bool(pat.search(str(p)))
   proc=None;new=[];uniq=set()
   if compressed:proc=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE);stream=proc.stdout
   else:stream=p.open('rb')
   for i,line in enumerate(stream,1):
    total+=1
    if name.startswith('Codex') and b'"type":"message"' not in line and b'"type": "message"' not in line and b'"session_meta"' not in line and b'"user_message"' not in line and b'"agent_message"' not in line:continue
    try:y=json.loads(line)
    except:miss+=1;continue
    if not isinstance(y,dict):continue
    if name.startswith('Codex'):
     if y.get('type')=='session_meta':
      found=found or bool(pat.search(str(y.get('payload',{}).get('cwd',''))));continue
     if y.get('type')=='event_msg' and y.get('payload',{}).get('type') in ('user_message','agent_message'):
      a=y['payload']
      y['type']='response_item'
      y['payload']={'role':'user' if a['type']=='user_message' else 'assistant','content':a.get('message',''),'type':'message'}
     if y.get('type')!='response_item' or y.get('payload',{}).get('type')!='message':continue
     d=y.get('payload',{})
    else:
     d=y.get('message') or y
     if not isinstance(d,dict):d=y
    role=d.get('role',y.get('role',y.get('type')))
    if role not in ['assistant','user']:continue
    txt=d.get('content',d.get('text',''))
    if isinstance(txt,list):txt=' '.join(str(z.get('text','')) for z in txt if isinstance(z,dict) and z.get('type') in ['input_text','output_text','text',None])
    if not isinstance(txt,str) or not txt:continue
    k=(role,digest(txt.encode()))
    if k in uniq:continue
    uniq.add(k)
    users+=role=='user';assist+=role=='assistant'
    direct=bool(pat.search(txt));related+=direct
    if direct:found=True
    if excluded.search(txt) or not claims.search(txt):continue
    tags+=1
    matches=strong.findall(txt)
    if matches or (role=='assistant' and len(txt)>450 and direct):
     refs=re.findall(r'\b(?:2[0-6]\d\d\.\d{4,5}|[a-zA-Z0-9_-]{5,80}\.(?:lean|md|tex|obl))\b',txt)
     new.append([name,loc,i,role,str(y.get('timestamp',''))[:24],digest(txt.encode()),len(matches),' '.join(dict.fromkeys(refs))[:350]])
   stream.close()
   if proc and proc.wait()!=0:miss+=1
   w.writerow([name,loc,p.stat().st_size,total,users+assist,users,assist,miss,related,tags,int(found),int(compressed)])
   if found:
    v.writerows(new)
    with open('work/locations.tsv','a') as cp:print(loc,str(p),sep='\t',file=cp)
   counts[name]+=1
   if counts[name]%100==0:print(name,counts[name],flush=True);f.flush();g.flush()
 print(counts,flush=True)
def files():
 known={x['sha256'] for x in table(old/'study-paths.csv')};known.update(x['sha256'] for x in table(old/'Locations.csv'));known.update(x['sha256'] for x in table(base.parent/'obelisk-results-20261220/sources.csv'));known.discard('')
 paths=set();hits=set()
 f,w=rows('SourceDelta','root path bytes mtime sha256 in_prior_hash_sets first_copy claim_terms strong_signals')
 g,v=rows('NewLeads','sha256 path line score excerpt')
 locs=[base.parent]+[p for d in [h/'Developer',h/'ArkenOS',h/'Downloads',h/'Documents',h/'Desktop',h] for p in d.glob('*') if p.is_dir() and re.search('obelisk|oblsk|palomar|open-probs',p.name,re.I)]
 locs += [h/'.codex/worktrees',h/'.codex/visualizations',h/'.codex/attachments',h/'Downloads',h/'Documents',h/'Desktop',P('/private/tmp')]
 for root in dict.fromkeys(locs):
  wide=root in locs[-7:]
  print(root,flush=True)
  for p in walk(root):
   if p.suffix.lower() not in ['.tex','.md','.lean','.obl','.typ','.rst','.txt','.org','.html','.mdx','.pdf','.docx','.ipynb','.bib','.rs','.py','.wl','.jl','.sage'] or p in paths or p.is_symlink():continue
   if wide and p.suffix.lower() in ['.pdf','.docx','.py','.rs','.html','.ipynb'] and not pat.search(str(p)):continue
   try:
    sta=p.stat()
    if sta.st_size<30 or sta.st_size>8_000_000:continue
    blob=p.read_bytes()
   except Exception as e:print('ERROR',e);continue
   paths.add(p);k=digest(blob);new=k not in hits
   if wide and not pat.search(str(p)) and not pat.search(blob.decode(errors='ignore')):continue
   hits.add(k);a=b=0
   if new and k not in known and p.suffix.lower() not in ['.pdf','.docx']:
    s=blob.decode(errors='ignore');a=len(claims.findall(s));b=len(strong.findall(s))
    if b or (a and p.suffix in ['.tex','.lean']):
     for j,l in enumerate(s.splitlines(),1):
      if len(l)>2200 or excluded.search(l):continue
      if strong.search(l) or re.search(r'^\s*(?:theorem |# .*([Ss]harp|[Pp]roof|[Ee]xact))',l):
       v.writerow([k,p,j,b,' '.join(l.split())[:210]]);break
   w.writerow([root,p,sta.st_size,int(sta.st_mtime),k,int(k in known),int(new),a,b])
  f.flush();g.flush()
 print('paths',len(paths),'hashes',len(hits))
if __name__=='__main__':globals()[sys.argv[1]]()
