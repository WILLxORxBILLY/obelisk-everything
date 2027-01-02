"""Ask native force for the contact graph. Use native derive for charge."""
import ast, hashlib, itertools as it, json, os, subprocess
from pathlib import Path
from operator import xor
from functools import reduce
data=Path('data')
data.mkdir(exist_ok=True)
S=[24,205,242,132,96,144,72,88,152,219]
V=range(256)
E=[1<<i for i in range(8)]
p=lambda x:x.bit_count()%2
M=[sum(p(v&x)<<i for i,x in enumerate(S)) for v in V]
assert all(not p(m) for m in M)
form=[sum(p(M[a]&M[x])*x for x in E) for a in E]
def vec(items):return '['+','.join(map(str,items))+']'
def run(tag,lines,exit_code):
 path=data/(tag+'.obl')
 path.write_text('\n'.join(lines)+'\n')
 r=subprocess.run([os.environ['OBL'],'run',str(path)],capture_output=True)
 assert r.returncode==exit_code,r.stderr[:400]
 path.with_suffix('.json').write_bytes(r.stdout)
 obj=json.loads(r.stdout)['payload']
 assert obj['input']['source_sha256']==hashlib.sha256(path.read_bytes()).hexdigest()
 return obj['result']['judgments']
def checks(tag,lines,queries):
 for reverse in (False,True):
  rows=run(tag+'Reverse'*reverse,lines+[('prove ' if ok^reverse else 'refute ')+s for ok,s in queries],2*reverse)
  assert len(rows)==len(queries) and all(j['satisfied']!=reverse for j in rows)
  if not reverse:result=rows
 return result
def contacts():
 ports=['p'+str(i) for i in range(8)]
 h=['model Source { port '+vec(ports),'compare = '+vec(form)+' }','read zero = [0]']
 h+=['case s%d = [p%d]'%(i,i) for i in range(8)]
 queries=[f'force(zero,0,compare({a},s{i}),1)' for a in ports for i in range(8)]
 ans=run('Ask',h+['prove '+q for q in queries],2)
 bits=[int(j['satisfied']) for j in ans]
 assert len(bits)==64
 checks('Contact',h,list(zip(bits,queries)))
 return [sum(x*bits[8*i+j] for j,x in enumerate(E)) for i in range(8)]
def charge(rows):
 cols=[[p(r&x) for x in V] for r in rows]
 ports=[f'r{i}' for i in range(8)]
 h=['model Polar { case 256 }']+['read '+k+' = '+vec(v) for k,v in zip(ports,cols)]
 q=[m.bit_count()//2%2 for m in M]
 h+=['read ch = '+vec(q)]
 jd=checks('Polar',h,[(True,'derive('+vec(ports)+',ch)')]+[(False,'covers('+vec(y for y in ports if y!=a)+',ch)') for a in ports])
 def ev(n):
  if isinstance(n,ast.Constant):return n.value
  return {'other':xor,'change':int.__and__,'bit':lambda k:k*((1<<256)-1),
   'read':lambda k:sum(b<<i for i,b in enumerate(cols[k]))}[n.func.id](*(ev(z) for z in n.args))
 mask=ev(ast.parse(jd[0]['evidence']['formula'],mode='eval').body)
 result=[mask>>x&1 for x in V]
 assert result==q
 return result
if __name__=='__main__':
 rows=contacts()
 assert rows==form
 q=charge(rows)
 (data/'input.json').write_text(json.dumps(dict(rows=rows,q=q))+'\n')
 print(rows,sum(q))
