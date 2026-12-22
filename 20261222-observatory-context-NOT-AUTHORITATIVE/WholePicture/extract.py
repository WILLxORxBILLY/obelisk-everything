import re,json,glob,base64,hashlib,collections
from pathlib import Path as P
sha=lambda b:hashlib.sha256(b if isinstance(b,bytes)else b.encode()).hexdigest()
ids={'R':'01a29078-4de7-7ac1-9ff7-fd22dec5a9f6','P':'01a29203-e7d8-72b0-a291-3d4eaa6bb09e'}
D={};paths={};extra={}
for k,id in ids.items():
 path=glob.glob('/Users/will/.codex/sessions/2026/12/19/*'+id+'.jsonl')[0]
 paths[k]=[path,sha(P(path).read_bytes())];out=[];seen=[];pending=[];ev=[];agents=[];inps=[]
 for j,l in enumerate(open(path),1):
  x=json.loads(l);p=x['payload'];t=x['type'];a=p.get('type')
  if t=='response_item' and a=='message' and p['role']in ('user','assistant'):
   s='\n'.join(q.get('text','[attachment]')for q in p['content'])
   for v in p['content']:
    if v['type']=='input_image':
     b=base64.b64decode(v['image_url'].split(',')[-1])
     fn='Notebook.jpg' if k=='R'and j==5646 else k+str(j)+'-'+str(len(pending))+('.jpg'if b[:2]==b'\xff\xd8'else'.png')
     P(fn).write_bytes(b);pending.append(fn)
   inps.append((j,p['role'],s))
  if t=='response_item' and a=='agent_message':agents.append((j,p))
  if t!='event_msg' or a!='item_completed':continue
  q=p['item']
  if q['type'] not in ('UserMessage','AgentMessage'):continue
  r='U' if q['type']=='UserMessage'else 'C' if q.get('phase')=='commentary'else'A'
  s='\n'.join(y.get('text','[attachment]')for y in q['content'])
  out.append(dict(loc=k+str(len(out)+1),line=j,ord=x.get('ordinal'),role=r,tid=p.get('turn_id'),ts=x['timestamp'],s=s,imgs=pending if r=='U'else[]))
  if r=='U':pending=[]
 D[k]=out
 print(k,len(out),collections.Counter(b['role']for b in out),len(agents),list(agents[0][1].keys()))
 deficit=collections.Counter(sha(q['s'])for q in out)
 for j,r,t in inps:
  if deficit[sha(t)]>0:deficit[sha(t)]-=1
  elif not t.startswith(('<skill>','# AGENTS.md','<environment_context>')):print('extra',j,r,t[:45])
 print('different',sum(deficit.values()))
 extra[k]=dict(path=path,comm=[x[0]for x in agents])
print('parent',D['R'][161]['ord'],D['R'][162]['ord'])
D['P']=D['R'][:162]+D['P']
old=json.load(open('../GrandRead/corpus.json'))
for k,ix in [('R','6'),('P','5')]:
 prev=old[ix]['rows'];assert len(prev)==len(D[k])
 for m,(n,l,r,h,le,st) in zip(D[k],prev):
  assert sha(m['s'])==h and m['role']==r
  if m['role']=='U' and (k=='R' or n>=163):print(k+str(n),len(m['s']),(m['s'].split('## My request:')[-1]).strip().replace('\n',' ')[:114])
P('sources.json').write_text(json.dumps(dict(paths=paths,D=D,extra=extra),ensure_ascii=False))
