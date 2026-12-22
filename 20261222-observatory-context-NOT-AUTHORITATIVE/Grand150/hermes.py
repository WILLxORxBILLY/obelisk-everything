import sqlite3,json,sys,re,hashlib,datetime
from pathlib import Path
db=sqlite3.connect(f'file:{Path.home()}/.hermes/state.db?mode=ro',uri=True)
db.execute('begin')
records=[]
for i,key in enumerate(['d22b3b','0f42e3','e7c34c','75389c'],1):
 k='H'+str(i)
 sid,title,last,end,why=db.execute("select id,title,last_activity_at,ended_at,end_reason from sessions where id like ?",('local-'+key+'%',)).fetchone()
 rows=[];seen={};events=[]
 for j,role,s,t,summary,active,kind in db.execute("select id,role,content,timestamp,_compressed_summary,active,display_kind from messages where session_id=? and role in ('user','assistant') order by id",(sid,)):
  if not s or not s.strip():continue
  sha=hashlib.sha256(s.encode()).hexdigest()
  typ='summary' if summary else kind or role
  if re.search(r'cryptograph|cryptanaly|P vs NP|ML-KEM|ECDLP|ECDH|RSA\b|sk-[\w-]{20}',s,re.I):s='[withheld]'
  elif sha in seen:s='[same body as '+str(seen[sha])+']'
  elif summary or kind or (s.startswith('@file:') and len(s)>20000):s=f'[{typ} attachment or derived report {len(s)} characters, see row {j}]'
  seen.setdefault(sha,j)
  rows.append(f'{len(rows)+1} {k}.{j} {role} {s}\n')
  events.append([j,t,typ,active,sha])
 text=''.join(rows);path=Path('src/'+k)
 if not path.exists():path.write_text(text)
 else:
  old=path.read_text()
  if text.startswith(old):Path('delta-'+k).write_text(text[len(old):])
  else:Path('changed-'+k).write_text(text)
 records.append(dict(n=k,id=sid,title=title,last=last,ended=end,reason=why,events=events))
 print(k,len(rows),len(text),datetime.datetime.fromtimestamp(last,datetime.timezone.utc),why)
Path('hermes.json').write_text(json.dumps(records,indent=1))
