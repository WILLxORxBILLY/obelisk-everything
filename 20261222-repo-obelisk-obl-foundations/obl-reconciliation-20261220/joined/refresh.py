from inventory import *
import itertools
def ro(p):return contextlib.closing(sqlite3.connect(p.as_uri()+'?mode=ro',uri=True,timeout=4))
out=[];errors=[]
def capture(k,p,unit,rs):
 h=hashlib.sha256();rows=collections.Counter();flags=collections.Counter();start=stop=None
 for j,role,raw in rs:
  raw=raw or b''
  if isinstance(raw,str):raw=raw.encode()
  h.update(repr((j,role,len(raw))).encode());h.update(raw)
  rows[role]+=1
  if start is None:start=j
  stop=j
  if role in ('user','assistant',14):
   t=raw.decode('utf8','replace')
   flags.update([name for name,v in tags.items() if v.search(t)])
 out.append([k,str(p.relative_to(H)),unit,start,stop,sum(rows.values()),rows['user']+rows[14],h.hexdigest(),*[flags[k] for k in tags]])
for p in [H/'.hermes/state.db',*sorted((H/'.hermes/profiles').glob('*/state.db'))]:
 try:
  with ro(p) as c:
   c.execute('begin')
   for u, in c.execute('select id from sessions union select session_id from messages'):
    capture('hermes',p,u,c.execute('select id,role,content from messages where session_id is ? order by id',(u,)))
 except Exception as e:errors.append((str(p),str(e)))
for loc in ('antigravity','antigravity-backup','antigravity-ide'):
 for p in sorted((H/'.gemini'/loc/'conversations').glob('*.db')):
  try:
   with ro(p) as c:
    capture(loc,p,p.stem,c.execute('select idx,step_type,step_payload from steps order by idx'))
  except Exception as e:errors.append((str(p),str(e)))
with open(D/'refresh.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['provider','path','id','start','stop','records','user_or_type14','digest',*tags]);w.writerows(out)
t=list(csv.DictReader(open(D/'inventory.tsv'),delimiter='\t'))
rows={str(H/r['path']):r for r in t}
proof=[]
for i,r in enumerate(plan):
 for path,n,h in r['segments']:
  a=rows.get(path)
  good=a['prefix']=='match' if a else digest(b''.join(itertools.islice(read(Path(path)),n)))==h
  proof.append(dict(slot=i+1,name=r['name'],thread=r['id'],path=path,lines=n,prefix=h,equal=good,inventory=a['n'] if a else 'this thread, prefix only'))
summary={'databases':{k:{'units':sum(y[0]==k for y in out),'records':sum(y[5] for y in out if y[0]==k),'users':sum(y[6] for y in out if y[0]==k)} for k in sorted(set(y[0] for y in out))},'files':{},'errors':errors,'prefixes':len(proof),'agreed':sum(r['equal'] for r in proof),'prefixLines':sum(r['lines'] for r in proof)}
for k in ('codex','arken'):
 xs=[r for r in t if r['store']==k]
 summary['files'][k]=dict(files=len(xs),**{key:sum(int(r[key]) for r in xs) for key in ('user','assistant','commentary','context','errors','records')})
(D/'roster.json').write_text(json.dumps(proof,indent=1))
(D/'summary.json').write_text(json.dumps(summary,indent=1))
print(summary)
