import json,collections
from pathlib import Path
m=json.load(open('manifest.json'))
for k,s in m['sessions'].items():
 turns=json.load(open('source/'+k+'.json'))
 seen=collections.Counter((r['role']=='U',r['text'].strip()) for t in turns for r in t)
 tid=collections.Counter(r['turn'] for t in turns for r in t)
 print(k,'first and last',turns[0][0]['time'],turns[-1][-1]['time'],'orphan',[(t,st) for t,st in s['statuses'].items() if t not in tid])
 actual=[];events=[];others=[]
 for fn,n,h in s['sources']:
  for i,l in enumerate(open(fn)):
   if i>=n:break
   r=json.loads(l);p=r['payload'];t=p.get('type')
   if t=='message' and p.get('role') in ['user','assistant']:
    b='\n'.join(a.get('text','[attachment '+a['type']+']') for a in p['content']).strip()
    actual.append((p['role']=='user',b,r['ordinal']))
   if t in ['task_started','task_complete','turn_aborted'] and p.get('turn_id') not in tid: print('missing',r['ordinal'],t,p.get('turn_id'))
   if t=='item_completed' and p['item']['type'] in ['UserMessage','AgentMessage']:
    if p['item']['type']=='UserMessage':others.append([(a['type'],len(a.get('text',''))) for a in p['item']['content'] if a['type']!='text'])
 print('attachments',list(filter(bool,others)))
 for u,b,o in actual:
  if not seen[u,b]:print('extra',u,o,len(b),repr(b[:80]))
  else:seen[u,b]-=1
 for (u,b),n in seen.items():
  if n:print('visible-only',u,len(b),b[:80])
 print('same thread',[(i+1,t[0]['o'],t[0]['turn'][:9]) for i,t in enumerate(turns) if i and t[0]['turn']==turns[i-1][0]['turn']])
