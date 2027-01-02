from order import *
from collections import Counter
import re,base64
source=json.load(open('sources.json'))
audit={}
for k in ['R','P']:
 file,claim=source['paths'][k]
 assert hashlib.sha256(F(file).read_bytes()).hexdigest()==claim
 logs=[]
 images=[]
 starts=[]
 completions=[]
 for j,l in enumerate(open(file),1):
  obj=json.loads(l);p=obj['payload'];a=p.get('type')
  if j==1:
   assert p['session_id'] in file
   if k=='P':
    assert p['forked_from_id'] in source['paths']['R'][0]
    assert D['R'][161]['ord']<p['forked_from_ordinal_exclusive']<=D['R'][162]['ord']
  if obj['type']=='response_item' and a=='message' and p['role']=='user':
   for v in p['content']:
    if v['type']=='input_image': images.append(hashlib.sha256(base64.b64decode(v['image_url'].split(',')[-1])).hexdigest())
  if obj['type']!='event_msg': continue
  if a=='task_started': starts.append(p['turn_id'])
  if a=='task_complete': completions.append(p['turn_id'])
  if a!='item_completed':continue
  q=p['item']
  if q['type'] not in ('UserMessage','AgentMessage'):continue
  role='U'if q['type']=='UserMessage' else 'C' if q.get('phase')=='commentary' else'A'
  logs.append((j,p['turn_id'],role,'\n'.join(y.get('text','[attachment]')for y in q['content'])))
 start=162 if k=='P'else 0
 assert D['P'][:162]==D['R'][:162]
 assert logs==[(m['line'],m['tid'],m['role'],m['s'])for m in D[k][start:]]
 assert images==[hashlib.sha256(F(f).read_bytes()).hexdigest() for m in D[k][start:] for f in m['imgs']]
 turns,order=waves(k)
 assert starts==completions==[t[0][1]['tid']for t in turns if t[0][0]>start]
 b,a,h=pages(k)
 observed=[(int(i),s)for i,s in re.findall(r'(\d+) ([a-f0-9]{10})\s*$',F(k+'-codes.txt').read_text(),re.M)]
 expected=[(i+1,sha(s)[:10]) for i,s in enumerate(b)]
 print(k,'page codes',len(observed),len(b),'mismatches',[(x,y)for x,y in zip(observed,expected)if x!=y])
 notes=F(k+'-path.md').read_text().splitlines()
 ranges=[((i+1),turns[i][0][0],turns[i][-1][0])for i in order]
 if k=='R':seen=[tuple(map(int,r.groups()))for v in notes if (r:=re.match(r'^(\d+)\. \*\*R(\d+)–R?(\d+)',v))]
 else:seen=[tuple(map(int,r.groups()))for v in notes if (r:=re.search(r'Native turn (\d+) \(P(\d+)–P?(\d+)',v))]
 print('turns represented',len(seen),len(order),'unmatched',set(ranges)-set(seen))
 audit[k]=dict(file=file,hash=claim,nMessages=len(D[k]),nTurns=len(turns),newTurns=len(starts),nNew=len(logs),roles=dict(Counter(m['role']for m in D[k])),turns=[dict(t=i+1,lo=t[0][0],hi=t[-1][0],id=t[0][1]['tid'])for i,t in enumerate(turns)],order=[i+1 for i in order],pages=[dict(page=i,code=s,anchors=i<=h,messages=a[i-1])for i,s in expected],images=images)
 if '--partial'not in sys.argv:
  assert expected==observed and ranges==seen
if '--partial'not in sys.argv:
 F('coverage.json').write_text(json.dumps(audit,ensure_ascii=False,indent=1))
