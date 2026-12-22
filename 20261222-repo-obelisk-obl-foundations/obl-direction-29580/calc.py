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
from itertools import product
wire=run('Wire.obl')
order=run('Order.obl')['values']
assert order['test']==[1,0]
assert [[a['coord']for a in order[k]]for k in ['once','twice','third']]==[[3,1],[2,3],[1,2]]
ps=['z','a','x','c']
def word(i,j,t):return f'turn({ps[i]},turn({ps[j]},{ps[t]}))'
grid='\n'.join(P('Order.obl').read_text().replace('model Order','model Factors').splitlines()[:6])+'\n'
for i,j,t in product(range(4),repeat=3):grid+=f'w{i}{j}{t} = '+word(i,j,t)+'\n'
P('Factors.obl').write_text(grid)
f=run('Factors.obl')['values']
def W(i,j):return [f[f'w{i}{j}{t}']['coord']for t in range(4)]
matches=[(i,j)for i,j in product(range(4),repeat=2)if W(i,j)==W(1,2)]
assert matches==[(1,2),(2,3),(3,1)]
print('Matches',matches,W(1,2),W(2,1))
finite('effect',[[1,2]+W(i,j)for i,j in matches[1:]],[list(t)for t in matches[1:]],[0,1])
def col(n,l):return f'read {n} = ['+','.join(str(int(x))for x in l)+']\n'
def bank(name,n):return 'model '+name+' { case ['+','.join('c'+str(i)for i in range(n))+'] }\n'
data=load('run.json')
requests=[(r,e) for r,e in data['trials'] if e['status']=='committed']
assert len(requests)==4
# All common file bytes, including SQLite, replicated before each branch in live.py.
# A single constant identifies the one exact snapshot, by equality, without hash projection.
def compile_case(name,L,claims):
 code=bank(name,len(L))+''.join(col(k,[v[i] for v in L]) for i,k in enumerate(['prior','key','sender','message']))+claims
 P(name+'.obl').write_text(code)
 return run(name+'.obl')
L=[[1,r['key'],r['i'],e['transfers'][0][3]] for r,e in requests]
out=compile_case('Requests',L,'''prove force(prior,1,sender,"free")
refute covers(prior,sender)
refute covers([prior,key],sender)
refute covers([prior,key,message],sender)
prove force(key,0,sender,0)
prove force(key,1,sender,1)
prove force(key,2,sender,"free")
prove force(key,3,sender,"infeasible")
''')
finite('samekey',[[1,k,b]for _,k,i,b in L if k==2],[[i]for _,k,i,b in L if k==2],[0,1])
L2=[t for t in L if t[1]<2]
out=compile_case('NewReading',L2,'''prove force(prior,1,sender,"free")
refute covers(prior,sender)
prove covers(key,sender)
prove derive([key],sender)
''')
finite('newreading',[[1],[1]],[[i]for _,k,i,b in L2],[k for _,k,i,b in L2])
# Scan all local support pairs from the native state census, including transitions.
states=load('states.json')
def possible(f,k):return set((i>>k)&1 for i,b in enumerate(f)if b)
samples={}
for _,a,_ in states:
 for _,b,_ in states:
  for k in range(4):
   p,q=possible(a,k),possible(b,k)
   k1,k2=(len(p)==1),(len(q)==1)
   s1=k1 and p<=q
   s2=k2 and q<=p
   samples[tuple(sorted(p)),tuple(sorted(q))]=[k1,k2,s1,s2,s1 and not s2,s2 and not s1]
assert len(samples)==9
src=bank('Local',9)+''.join(col(k,[l[i]for l in samples.values()]) for i,k in enumerate(['knownA','knownB','canA','canB','freshA','freshB']))+'''read unequal = other(knownA,knownB)
read onlyA = change(knownA,unequal)
read onlyB = change(knownB,unequal)
read unit = [1,1,1,1,1,1,1,1,1]
prove force(unit,1,other(onlyA,freshA),0)
prove force(unit,1,other(onlyB,freshB),0)
prove force(unit,1,other(other(canA,canB),unequal),0)
prove force(unequal,1,other(canA,knownA),0)
prove covers([knownA,knownB],[freshA,freshB])
refute covers(knownA,freshA)
refute covers(knownB,freshA)
refute covers([knownA,knownB],canA)
'''
P('Local.obl').write_text(src)
run('Local.obl')
for name in ['Order','Wire','Requests','NewReading','Factors','Local']:
 report=load(name+'.json')
 print(name,len(report['payload']['result']['judgments']),report['sha256'])
# Two single-request targets. Test each owner's answer against each possible partner and each key.
for name,fresh,n,abstract in [('new',True,4,False),('accept',False,8,False),('packed',False,7,True)]:
 signatures=[]
 probes=[]
 for row,s,_ in states:
  sig=[]
  for _,t,_ in states:
   for k in range(4):
    a,b=possible(s,k),possible(t,k)
    sig.append(int(len(a)==1 and (a<b if fresh else a<=b)))
  signatures.append(tuple(sig))
  if fresh:pr=[int(x!=None)for x in row]
  elif not abstract:pr=[int(x==v) for x in row for v in (0,1)]
  else:
   idx=sum(3**i*([None,0,1].index(x)) for i,x in enumerate(row))
   pr=[(idx>>j)&1 for j in range(n)]
  probes.append(pr)
 unique=list(dict.fromkeys(signatures))
 assert len(unique)==(16 if fresh else 81)
 assert len(set(map(tuple,probes)))==len(unique)
 ids=[unique.index(sig)for sig in signatures]
 save(name+'.signatures.json',dict(ids=ids,answers=unique))
 inp=dict(records=[[0] for _ in states], targets=[[v] for v in ids],probes=list(map(list,zip(*probes))))
 req=dict(steps=[dict(op='finite',input=inp)])
 result=call([core,'run'],req)
 req['expected']=result['sha256']
 assert call([core,'run'],req)==result
 l=dict(tool='core_compile',input=inp)
 loc=call([suite,'run'],l)
 for x in [loc,result['results'][0]['value']]:
  assert x['repair']['minimum']==n and x['repair']['sufficient']
 save(name+'.core.in.json',req);save(name+'.core.out.json',result);save(name+'.local.in.json',l);save(name+'.local.out.json',loc)
 print(name,len(unique),'classes',n,'probes',result['sha256'])
