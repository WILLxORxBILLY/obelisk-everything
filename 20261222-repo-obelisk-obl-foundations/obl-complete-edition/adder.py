from pathlib import Path as P
import json,hashlib,re,itertools
def digest(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
r=json.load(open('Adder.json'))['payload'];assert r['input']['source_sha256']==digest('Adder.obl')
v=r['result']['values'];gs=r['result']['judgments']
assert len(gs)==8 and all(g['satisfied'] for g in gs)
assert gs[3]['evidence']['collision']==[0,3] and gs[5]['evidence']['collision']==[1,4]
assert gs[7]['evidence']['gates_used']==1
for i,(a,b,c) in enumerate(itertools.product(range(2),repeat=3)):
 assert [v[k][i] for k in 'abc']==[a,b,c]
 assert v['sum'][i]+2*v['carry'][i]==a+b+c and v['direct'][i]==v['carry'][i]
assert [len(set(zip(*(v[x] for x in k)))) for k in [['sum'],['sum','carry'],['sum','carry','a'],list('abc')]]==[2,4,6,8]
nodes=[];links=[]
def node(k,kind,refs=(),**data):
 assert k not in [a['id'] for a in nodes]
 nodes.append(dict(id=k,kind=kind,**data))
 for i,(role,t) in enumerate(refs):links.append(dict(application=k,position=i,role=role,target=t))
node('source','program',path='Adder.obl',digest=digest('Adder.obl'))
node('contract','formulation',[('origin','source')],inputs=list('abc'),outputs=['sum','carry'],cost='number of distinct product nodes reachable from selected outputs',E='equal bits on all eight rows')
node('record','native',[('source','source')],digest=digest('Adder.json'))
node('theory','formalization',path='Adder.lean',digest=digest('Adder.lean'))
node('check','LeanCheck',[('subject','theory')],log=digest('lean.log'))
def emit(name,expr,line):
 m=re.fullmatch(r'(other|change)\((.+)\)',expr)
 if m:
  d=0
  for i,c in enumerate(m[2]):
   if c==',' and d==0:break
   d+=(c=='(')-(c==')')
  refs=[]
  for role,arg in zip(['left','right'],[m[2][:i],m[2][i+1:]]):
   if '(' in arg:emit(name+'.'+role,arg,line);arg=name+'.'+role
   refs.append((role,arg))
  node(name,m[1],refs,line=line)
 else: node(name,'test column' if name not in 'abc' else 'input',[('declared by','source')],line=line)
j=0
for i,l in enumerate(P('Adder.obl').read_text().splitlines(),1):
 if l.startswith('read '):emit(*l[5:].split(' = '),i)
 if l.startswith(('prove ','refute ')):
  assert l.startswith(gs[j]['mode']+' '+gs[j]['head'])
  refs=[('receipt','record')]+[('reference',s)for s in re.findall(r'\w+',l) if s in v]
  node('j'+str(j),'test',refs,source=l,line=i,result=gs[j]);j+=1
node('rewrite','proposal',[('scope','contract'),('original','direct'),('optimized','carry'),('sum','sum'),('formal support','check'),('budget zero','j6'),('budget one','j7')],ratified=False)
node('later','new obligation',[('prior','contract'),('ask','a'),('obstruction','j5')],status='blocked from output pair alone')
ids={n['id'] for n in nodes};assert all(t['target'] in ids for t in links)
def closure(x):
 r={x}
 for edge in links:
  if edge['application']==x:r.update(closure(edge['target']))
 return r
paid={n['id'] for n in nodes if n['kind']=='change'}
assert [len((closure(k)|closure('sum'))&paid) for k in ('direct','carry')]==[2,1]
P('adder-graph.json').write_text(json.dumps(dict(objects=nodes,slots=links),indent=2)+'\n');print(len(nodes),'objects',len(links),'slots. Values, collisions, widths, and cost cones verified.')
