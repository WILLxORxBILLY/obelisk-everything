from pathlib import Path as P
from itertools import combinations
import subprocess as sp, json, hashlib
F=P('../fundamental-9d56c052')
D=P('../participation-trace/selector')
E=F/'.local/target/debug/obelisk-lang'
core='../obelisk-core/obelisk'
suite='../obelisk-local/obelisk'
def sha(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
assert sha(E)=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
assert sha('../obelisk-core/bin/obelisk-core')=='257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e'
def save(p,o): P(p).write_text(json.dumps(o,indent=1)+'\n')
def load(p):return json.loads(P(p).read_bytes())
def call(argv,i):return json.loads(sp.check_output(argv,input=json.dumps(i).encode()))
def run(path):
 data=sp.check_output([E,'run',path])
 assert data==sp.check_output([E,'run',path])
 out=json.loads(data)['payload']
 assert out['input']['source_sha256']==sha(path)
 assert out['result']['all_satisfied']
 P(path).with_suffix('.json').write_bytes(data)
 return out['result']
def finite(name,rows,targets,probe):
 x=dict(records=rows,targets=targets,probes=[probe])
 req=dict(steps=[dict(op='finite',input=x)])
 cmd=[core,'run']
 a=call(cmd,req)
 req['expected']=a['sha256']
 b=call(cmd,req)
 assert b==a
 save(name+'.core.in.json',req); save(name+'.core.out.json',b)
 l=dict(tool='core_compile',input=x)
 u=call([suite,'run'],l)
 save(name+'.local.in.json',l);save(name+'.local.out.json',u)
 v=a['results'][0]['value']
 assert v['current']==u['current'] and v['repair']['minimum']==u['repair']['minimum']==1
 assert v['repair']['sufficient'] and u['repair']['sufficient']
 print(name,v['current'],v['repair']['minimum'],a['sha256'])
for p in D.glob('*checked.json'):
 c=load('controls/'+p.name.replace('.checked.json','.out').replace('.json','.out'))
 assert c==load(p.with_suffix('.out')) and c['sha256']==load(p)['expected']
print('replayed',len(list(D.glob('*checked.json'))),'checked cases')
P('dict.json').write_bytes(sp.check_output([E,'dict']))
x=run('Both.obl')['values']
g,y,z=[x[k]['adjacency']for k in ('g','b_to_c','c_to_b')]
def at(g,i,j):return (g[i]>>j)&1
def turn(g,i,j):
 r=g.copy()
 assert at(g,i,j)
 for k in range(len(r)):
  if k not in (i,j) and at(g,i,k):
   r[j]^=1<<k
   r[k]^=1<<j
 return r
assert turn(g,1,2)==y and turn(g,2,1)==z
print('path',g,y,z)
finite('path',[g,g],[y,z],[0,1])
L=['model Direction { case [bc,cb] }']
def col(s,v): L.append(f'read {s} = '+json.dumps(v,separators=(',',':')))
edges=list(combinations(range(4),2))
for i,j in edges:col('r'+str(i)+str(j),[at(g,i,j)]*2)
col('direction',[0,1])
col('ac',[at(h,0,2) for h in (y,z)])
col('bd',[at(h,1,3) for h in (y,z)])
rs=','.join('r'+str(i)+str(j)for i,j in edges)
L+=['prove force(r12,1,ac,"free")','refute force(r12,1,ac)','refute covers(['+rs+'],ac)','refute derive(['+rs+'],ac)','prove covers(['+rs+',direction],ac)','prove derive(['+rs+',direction],ac)','prove force(direction,0,ac,1)','prove force(direction,1,ac,0)','prove force(direction,0,bd,0)','prove force(direction,1,bd,1)','prove force(r12,1,other(ac,bd),1)','prove force(r12,1,change(ac,bd),0)']
P('Direction.obl').write_text('\n'.join(L)+'\n')
js=run('Direction.obl')['judgments']
print('direct',len(js),js[0],js[2])
def program(name,rows,commands):
 names='ABCDEFG'[:len(rows)]
 pairs=[f'[{names[a]},{names[b]}]'for a,b in combinations(range(len(names)),2) if at(rows,a,b)]
 lines=['model GraphTest {',' port ['+','.join(names)+']',' compare(['+','.join(pairs)+'])','}','g = compare']
 for i,j in commands: lines.append(f't{i}{j} = turn({names[i]},{names[j]},compare)')
 p=P(name+'.obl')
 p.write_text('\n'.join(lines)+'\n')
 v=run(p)['values']
 assert v['g']['adjacency']==rows
 results={}
 for i,j in commands:
  a=v[f't{i}{j}']['adjacency']
  assert a==turn(rows,i,j)
  results[i,j]=a
 return results
P('banks').mkdir(exist_ok=True)
checks=matches=0
for mask in range(1,64):
 rows=[0]*4
 for k,(i,j) in enumerate(edges):
  if mask>>k&1:rows[i]|=1<<j;rows[j]|=1<<i
 moves=[(i,j) for i in range(4) for j in range(4) if at(rows,i,j)]
 vals=program('banks/m'+str(mask),rows,moves)
 for i,j in moves:
  if i<j:
   eq=vals[i,j]==vals[j,i]
   assert eq==(rows[i]==1<<j and rows[j]==1<<i)
   checks+=1;matches+=eq
 assert (len({tuple(v)for v in vals.values()})==1)==all(r&(r-1)==0 for r in rows)
print('4 ports',checks,'positive pairs',matches,'equal',checks-matches,'different')
phases=load(D/'states7.json')
rows=[p['rows']for p in phases]
s=[];t=[];u=[]
for i,p in enumerate(phases):
 a,b=p['send'];c,d=phases[(i-1)%3]['send']
 ns=[{y for y in range(7) if at(rows[i],x,y)} for x in range(7)]
 chosen=[(x,y)for x in range(7)for y in ns[x] if any(len(ns[z])==1 for z in ns[y]) and sum(len(ns[z])<len(ns[x]) for z in ns[x]&ns[y])==1]
 assert chosen==[(a,b)]
 v=program('banks/seven'+str(i),rows[i],[(a,b),(c,d)])
 assert v[a,b]==rows[(i+1)%3] and v[c,d]==rows[(i-1)%3]
 print('seven',i,'forward',a,b,'reverse',c,d)
 s+=[rows[i],rows[i]];t+=[v[a,b],v[c,d]];u+=[0,1]
finite('seven',s,t,u)
pf=run('Profiles.obl')
assert pf['values']['first']==pf['values']['second']==pf['values']['q_both']
assert pf['values']['x']==[1,1] and pf['values']['y']==[1,0]
assert pf['values']['u']==pf['values']['v']==[1,1]
# The parity-on-two-ports realization in port-contact-29580/check.py.
def matrix(wires):
 return [sum((len(w & h)%2)<<k for k,h in enumerate(wires)) for w in wires]
w=[{i,i+1} for i in range(4)]
assert matrix(w)==g
for i,j,a in [(1,2,y),(2,1,z)]:
 e=w.copy()
 e[j]=e[j]^e[i]
 assert matrix(e)==a
 print('wire realization',i,j,e,a)
# Existing Selector.ready. Input columns are comparisons or degree tests only.
cases=[(p,i,j)for p in range(3) for i in range(7) for j in range(7)]
L=['model Seven { case ['+','.join('x%d%d%d'%c for c in cases)+'] }']
col('one',[1]*147)
col('contact',[at(rows[p],i,j)for p,i,j in cases])
def size(p,i):return sum(at(rows[p],i,k)for k in range(7))
for k in range(7):
 for n,f in [('a',lambda p,i,j:at(rows[p],i,k)),('b',lambda p,i,j:at(rows[p],j,k)),('small',lambda p,i,j:int(size(p,k)<size(p,i))),('leaf',lambda p,i,j:int(size(p,k)==1))]:
  col(n+str(k),[f(*c) for c in cases])
L+=['read none0 = one','read quiet0 = other(one,one)','read single0 = other(one,one)']
for k in range(7):
 m=k+1
 L.extend([f'read w{k} = change(change(a{k},b{k}),small{k})',
 f'read no{k} = other(one,w{k})',
 f'read none{m} = change(none{k},no{k})',
 f'read single{m} = other(change(single{k},no{k}),change(none{k},w{k}))',
 f'read quiet{m} = other(quiet{k},change(other(one,quiet{k}),change(b{k},leaf{k})))'])
L+=['read ready = change(contact,change(quiet7,single7))']
col('expected',[int([i,j]==phases[p]['send'])for p,i,j in cases])
L+=['prove force(one,1,other(ready,expected),0)','prove force(ready,1,contact,1)','prove force(ready,1,quiet7,1)','prove force(ready,1,single7,1)']
P('Seven.obl').write_text('\n'.join(L)+'\n')
sv=run('Seven.obl')['values']
print('ready', [c for c,b in zip(cases,sv['ready']) if b])
assert sum(sv['ready'])==3 and sv['ready']==sv['expected']
assert len(cases)==len(sv['ready'])
print('four programs',sum(len(load(name+'.json')['payload']['result']['judgments']) for name in ['Both','Direction','Profiles','Seven']),'judgments')
