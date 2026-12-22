from pathlib import Path
import hashlib,json,subprocess,collections
m=json.load(open('data/manifest.json'));totals=collections.Counter()
for k,x in m['threads'].items():
 actual=[];runs={}
 for path,n,digest in x['sources']:
  h=hashlib.sha256()
  with open(path,'rb') as f:
   for i in range(n):
    l=f.readline();h.update(l);r=json.loads(l);p=r['payload']
    if r['type']!='event_msg':continue
    if p.get('type') in ['task_started','task_complete','turn_aborted']:runs[p['turn_id']]=p['type']
    if p.get('type')!='item_completed' or p['item']['type'] not in ['UserMessage','AgentMessage']:continue
    z=p['item'];role='U' if z['type']=='UserMessage' else ('C' if z.get('phase')=='commentary' else 'A')
    actual.append(dict(o=r['ordinal'],time=r['timestamp'],turn=p['turn_id'],role=role,text='\n'.join(c.get('text','[attachment '+c['type']+']') for c in z['content'])))
  assert h.hexdigest()==digest
  totals['lines']+=n
 ts=json.load(open('data/'+k+'.json'))
 assert runs==x['runs'] and actual==sum(ts,[]) and all(t[0]['role']=='U' and all(a['role']!='U' for a in t[1:]) for t in ts)
 assert len(ts)==x['entries'] and len(actual)==x['messages']
 totals.update(z['role'] for z in actual)
 totals['runs']+=len(runs);print(k,len(ts),len(actual),len(runs))
print(totals)
for f in sorted(Path('receipts').glob('*.json')):
 x=json.load(open(f))
 actual=json.loads(subprocess.check_output(['../../obelisk-core/obelisk','run'],input=json.dumps(x['request']).encode()))
 assert actual==x['result']
 print(f.name,actual['sha256'])
for f,v in json.load(open('data/files.json')).items():
 b=Path(v['stored']).read_bytes();assert hashlib.sha256(b).hexdigest()==v['sha']
print('verified')
