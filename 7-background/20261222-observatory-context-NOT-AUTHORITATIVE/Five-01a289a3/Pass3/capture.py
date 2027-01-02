from pathlib import Path
import json,datetime,hashlib,collections
cut=datetime.datetime.now(datetime.timezone.utc).isoformat(timespec='milliseconds').replace('+00:00','Z')
m=json.load(open('../Foundations/data/manifest.json'));meta={'cut':cut,'threads':{}}
for k,s in m['threads'].items():
 turns=[];sources=[];runs={}
 known={f:(n,h) for f,n,h in s['sources']}
 for extra in (Path.home()/'.codex/sessions/2026/12').glob('*/*'+s['id']+'*.jsonl'):
  if str(extra) not in known:known[str(extra)]=(0,'')
 for f,(length,digest) in known.items():
  h=hashlib.sha256();n=0
  for line in open(f,'rb'):
   r=json.loads(line)
   if r['timestamp']>cut:break
   n+=1;h.update(line)
   if n==length:assert h.hexdigest()==digest
   p=r['payload'];t=p.get('type')
   if r['type']!='event_msg': continue
   if t in ['task_complete','turn_aborted','task_started']:runs[p['turn_id']]=t
   if t!='item_completed' or p['item']['type'] not in ['UserMessage','AgentMessage']:continue
   z=p['item'];rr=dict(o=r['ordinal'],time=r['timestamp'],turn=p['turn_id'],role='U' if z['type']=='UserMessage' else ('C' if z.get('phase')=='commentary' else 'A'),text='\n'.join(c.get('text','[attachment '+c['type']+']') for c in z['content']))
   if rr['role']=='U':turns.append([])
   turns[-1].append(rr)
  assert n>=length
  sources.append([f,n,h.hexdigest()])
 ref=json.load(open('../Foundations/data/'+k+'.json'))
 assert turns[:len(ref)-1]==ref[:-1] and turns[len(ref)-1][:len(ref[-1])]==ref[-1]
 print(k,len(turns),len(runs),sum(map(len,turns)),turns[-1][-1]['time'],runs.get(turns[-1][-1]['turn']),[t[0]['text'][:100] for t in turns[len(ref):]])
 meta['threads'][k]=dict(name=s['name'],id=s['id'],sources=sources,runs=runs,entries=len(turns),messages=sum(map(len,turns)))
 Path('data/'+k+'.json').write_text(json.dumps(turns,ensure_ascii=False))
 with open('data/'+k+'.txt','w') as out:
  for i,t in enumerate(turns,1):
   print(f'\n## {k}{i:03}',runs.get(t[-1]['turn']),file=out)
   for r in t:print(r['role'],r['o'],r['text'],file=out)
Path('data/manifest.json').write_text(json.dumps(meta,indent=2))
