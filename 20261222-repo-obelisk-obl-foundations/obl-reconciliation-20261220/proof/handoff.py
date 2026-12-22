"""Independent partition certificates, fresh .obl and translated finite propositions."""
import json,subprocess,re,os,ast,collections,math,itertools
from pathlib import Path
import reader
D=Path(__file__).resolve().parent
L=str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean')
reader.M=D/'offers';reader.M.mkdir(exist_ok=True)
binary=D.parents[1]/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
assert reader.sha(binary.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def partitions(s):
 if not s:yield [];return
 for z in partitions(s[1:]):
  yield [[s[0]]]+z
  for k in range(len(z)):yield z[:k]+[[s[0]]+z[k]]+z[k+1:]
def ranks(v):
 u={};return [u.setdefault(k,len(u)) for k in v]
def derive(d,x):
 def col(c):
  if isinstance(c,ast.Name):return x['values'][c.id]
  return sum((col(y) for y in c.elts),[])
 def labels(a):return ranks(zip(*col(ast.parse(a,mode='eval').body)))
 demands=[(labels(a),labels(b)) for a,b in d['demands']]
 n=x['n'];pairs=list(itertools.combinations(range(n),2))
 def feasible(group):
  # Transitive closure by iteratively coarsening a partition of rows.
  cls=list(range(n));different=set()
  for i in group:
   r,q=demands[i]
   for a,b in pairs:
    if r[a]!=r[b]:continue
    if q[a]!=q[b]:different.add((a,b))
    else:
     lo,hi=cls[a],cls[b];cls=[lo if z==hi else z for z in cls]
  return all(cls[a]!=cls[b] for a,b in different)
 menu=list(range(len(demands)))
 valid=[p for p in partitions(menu) if all(feasible(g) for g in p)]
 lower=min(map(len,valid))
 assert lower==d['channels'] and sorted(sum((v['readers'] for v in d['groups']),[]))==menu
 if lower>1:
  z=d['common'];a,b,h=z['conflict'];u=a
  for v,w,k in z['chain']:
   r,q=demands[k]
   assert u==v and r[v]==r[w] and q[v]==q[w]
   u=w
  r,q=demands[h];assert u==b and r[a]==r[b] and q[a]!=q[b]
 def decl(name,col):return 'read '+name+' = ['+','.join(map(str,col))+']'
 lines=['model Release'+str(d['study'])+' { case ['+','.join('w'+str(i) for i in range(n))+'] }']
 for g,v in enumerate(d['groups']):lines.append(decl('label'+str(g),v['label']))
 for j,(r,q) in enumerate(demands):
  g=next(i for i,v in enumerate(d['groups']) if j in v['readers'])
  code=d['groups'][g]['label']
  assert all((q[a]==q[b])==(code[a]==code[b]) for a,b in pairs if r[a]==r[b])
  lines.extend([decl('view'+str(j),r),decl('answer'+str(j),q),f'prove covers([view{j},label{g}],answer{j})',f'prove covers([view{j},answer{j}],label{g})'])
 file=reader.M/('Release%02d.obl'%d['study'])
 file.write_text('\n'.join(lines)+'\n')
 raw=subprocess.check_output([binary,'run',file])
 result=json.loads(raw)['payload']['result']
 assert result['all_satisfied'] and len(result['judgments'])==len(demands)*2
 meta=dict(sha256=reader.sha(file.read_bytes()),receipt=reader.sha(raw),judgments=len(demands)*2)
 obj,lean=reader.make(file.name,meta)
 return dict(study=d['study'],program=file.name,**meta,minimum=lower,legalPartitions=len(valid),first=obj['judgments'][0]['declaration'],last=obj['judgments'][-1]['declaration']),lean
t=json.loads((D/'privacy.json').read_bytes())['studies'];s=json.loads((D/'cards.json').read_bytes())
bank=['import Kernel','open OblStudy','set_option maxRecDepth 8000'];log=[];echo=[]
for d,x in zip(t,s):
 a,lines=derive(d,x);a['firstLine']=1+len(bank);log.append(a);bank.extend(lines)
 echo+=['#print axioms '+a['first'][:-1]+str(i) for i in range(a['judgments'])]
(D/'Handoffs.lean').write_text('\n'.join(bank)+'\n')
p=subprocess.run([L,'-j1','-DwarningAsError=true','--stdin'],input=('\n'.join(bank+echo)+'\n').encode(),capture_output=True,env=dict(os.environ,LEAN_PATH=str(D)),cwd=D)
if p.returncode:raise ValueError(p.stdout[:300],p.stderr[:300])
assert len(p.stdout.splitlines())==350
(D/'handoff.log').write_bytes(p.stdout)
(D/'handoff.json').write_text(json.dumps(log,indent=1))
print(len(log),sum(q['minimum'] for q in log),len(echo))
