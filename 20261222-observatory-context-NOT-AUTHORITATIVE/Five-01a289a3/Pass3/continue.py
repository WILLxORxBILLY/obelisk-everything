import json,hashlib,sys
from pathlib import Path
m=json.load(open('data/manifest.json'))
for k in 'OCB':
 s=m['threads'][k];f,n,h=s['sources'][-1];ts=json.load(open('data/'+k+'.json'));turn=ts[-1][-1]['turn'];a=hashlib.sha256();extra=[]
 if s['runs'][turn]!='task_started':continue
 for j,line in enumerate(open(f,'rb'),1):
  a.update(line)
  if j<=n:continue
  r=json.loads(line);p=r['payload']
  if p.get('turn_id')!=turn:continue
  if p.get('type')=='item_completed' and p['item']['type'] in ['UserMessage','AgentMessage']:
   z=p['item'];rr=dict(o=r['ordinal'],time=r['timestamp'],turn=p['turn_id'],role='U' if z['type']=='UserMessage' else ('C' if z.get('phase')=='commentary' else 'A'),text='\n'.join(c.get('text','[attachment '+c['type']+']') for c in z['content']))
   if rr['role']=='U':break
   extra.append(rr)
  if p.get('type') in ['task_complete','turn_aborted']:
   s['runs'][turn]=p['type'];s['extension']=[n,h,r['timestamp']];s['sources'][-1]=[f,j,a.hexdigest()];s['messages']+=len(extra);ts[-1].extend(extra)
   Path('data/'+k+'.json').write_text(json.dumps(ts,ensure_ascii=False))
   with open('data/'+k+'.txt','a') as out:
    for r1 in extra:print(r1['role'],r1['o'],r1['text'],file=out)
   Path('data/manifest.json').write_text(json.dumps(m,indent=2));break
 print(k,s['runs'][turn],len(extra),extra[-1]['text'][:185] if extra else '')
