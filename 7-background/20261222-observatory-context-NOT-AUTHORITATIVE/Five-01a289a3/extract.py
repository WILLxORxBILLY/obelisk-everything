import json,sqlite3,hashlib,collections,datetime
from pathlib import Path
home=Path.home()/'.codex'
db=sqlite3.connect(f'file:{home}/state_5.sqlite?mode=ro',uri=True)
ids=db.execute("select id,name from threads where thread_section_id like '01a2898c-%' and section_position>=62500 order by section_position").fetchall()
print(ids)
assert len(ids)==5
cut=datetime.datetime.now(datetime.timezone.utc).isoformat(timespec='milliseconds').replace('+00:00','Z')
manifest={'cut':cut,'sessions':{}}
for k,(id,name) in zip('JOCBP',ids):
 files=sorted((home/'sessions/2026/12').glob('*/*'+id+'*.jsonl'))
 rows=[]; sources=[]; turns=[]; statuses={}; types=collections.Counter(); actual=[]; ords=[]
 for f in files:
  h=hashlib.sha256(); n=0
  for l in f.open('rb'):
   r=json.loads(l); o=r['ordinal']
   if r['timestamp']>cut:break
   ords.append(o);h.update(l);n+=1
   p=r['payload']; t=p.get('type')
   if r['type']=='session_meta': assert p['id']==id and not p.get('forked_from_id')
   if r['type']=='event_msg':
    types[t]+=1
    if t in ['task_complete','turn_aborted','task_started']:statuses[p.get('turn_id')]=t
    if t=='item_completed' and p['item']['type'] in ['UserMessage','AgentMessage']:
     i=p['item']; rows.append(dict(o=o,time=r['timestamp'],turn=p['turn_id'],role='U' if i['type']=='UserMessage' else ('C' if i.get('phase')=='commentary' else 'A'),text='\n'.join(c.get('text','[attachment '+c['type']+']') for c in i['content'])))
   if t=='message' and p.get('role') in ['user','assistant']:actual.append((o,p['role']))
  sources.append([str(f),n,h.hexdigest()])
 for r in rows:
  if r['role']=='U' or not turns:turns.append([])
  turns[-1].append(r)
 gaps=[[i,j] for i,j in zip(ords,ords[1:]) if j!=i+1]
 print(k,name,len(turns),collections.Counter(r['role'] for r in rows),sum(len(r['text']) for r in rows),len(set(r['turn'] for r in rows)),rows[0]['text'][:60],rows[-1]['text'][:80],types['task_started'],types['user_message'],types['agent_message'],collections.Counter(b for a,b in actual),gaps[:8],flush=True)
 manifest['sessions'][k]=dict(id=id,name=name,sources=sources,count=len(turns),last=rows[-1]['time'],gaps=gaps,types=types,statuses=statuses)
 Path(f'source/{k}.json').write_text(json.dumps(turns,ensure_ascii=False))
 with open(f'source/{k}.txt','w') as out:
  for j,t in enumerate(turns,1):
   print(f'\n## {k}{j:03} {statuses.get(t[-1]["turn"])}',file=out)
   for r in t:print(r['role'],r['o'],r['text'],file=out)
Path('manifest.json').write_text(json.dumps(manifest,indent=2))
