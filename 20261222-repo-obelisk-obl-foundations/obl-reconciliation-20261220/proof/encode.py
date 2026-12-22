"""Minimal named input subsets for the fixed release vectors. Synthesize codecs using only XOR, AND, unit and supplied readings."""
import reader,os,ast,itertools,subprocess,json,math,collections
from pathlib import Path
D=Path(__file__).resolve().parent
L=str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean')
reader.M=D/'encoders';reader.M.mkdir(exist_ok=True)
binary=D.parents[1]/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
assert reader.sha(binary.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def gen(s,v):
 n=s['n'];i=v['study']
 cols=sorted(set(z.id for a,b in v['demands'] for z in ast.walk(ast.parse(a,mode='eval')) if isinstance(z,ast.Name)))+['acquired']
 def rank(k):
  d={};q=[d.setdefault(x,len(d)) for x in zip(*s['values'][k])]
  return q
 readings={k:rank(k) for k in cols}
 def choose(target):
  diff=[(a,b) for a,b in itertools.combinations(range(n),2) if target[a]!=target[b]]
  return next(group for r in range(len(cols)+1) for group in itertools.combinations(cols,r) if all(any(readings[k][a]!=readings[k][b] for k in group) for a,b in diff))
 groups=v['groups']
 small=[choose(g['label']) for g in groups]
 unified=choose(list(zip(*(g['label'] for g in groups))))
 assert bool(v['pooled_gap'])==('acquired' in unified)
 lines=[f'model Encoder{i} {{ case ['+','.join(f'w{j}' for j in range(n))+'] }']
 def read(k,t):
  if not isinstance(t,str):t='['+','.join(map(str,t))+']'
  lines.append('read '+k+' = '+t)
  return k
 read('unit',[1]*n);read('nilBit','other(unit,unit)')
 bits={}
 for k in sorted(set(sum(small,()))):
  for j in range(max(readings[k]).bit_length()):
   name=f'in{cols.index(k)}b{j}'
   bits[name]=(k,[x>>j&1 for x in readings[k]])
   read(name,bits[name][1])
 nodes={};outs={}
 def mux(key,z,o):
  if z==o:return z
  if (z,o)==('nilBit','unit'):return key
  t=(key,z,o)
  if t not in nodes:nodes[t]=read(f'n{len(nodes)}',f'other({z},change({key},other({z},{o})))')
  return nodes[t]
 def tree(rows,bank,y):
  if len({y[r] for r in rows})==1:return 'unit' if y[rows[0]] else 'nilBit'
  key=max(bank,key=lambda k:min(sum(bits[k][1][r]==b for r in rows) for b in (0,1)))
  lo,hi=([r for r in rows if bits[key][1][r]==b] for b in (0,1))
  assert lo and hi
  return mux(key,tree(lo,bank,y),tree(hi,bank,y))
 for j,(g,subset) in enumerate(zip(groups,small)):
  for b in range(g['bits']):
   wanted=[q>>b&1 for q in g['label']]
   expr=tree(list(range(n)),[k for k,(name,v0) in bits.items() if name in subset],wanted)
   outs[read(f'out{j}b{b}',expr)]=wanted
 # expected values occur only after executable output definitions
 for t,vals in outs.items():
  read('diff'+t,'other('+t+',['+','.join(map(str,vals))+'])')
  lines.append(f'prove force(unit,1,diff{t},0)')
 p=reader.M/f'Encode{i:02}.obl'
 p.write_text('\n'.join(lines)+'\n')
 raw=subprocess.check_output([str(binary),'run',str(p)])
 rv=json.loads(raw)['payload']['result']
 assert rv['all_satisfied'] and all(rv['values'][k]==wanted for k,wanted in outs.items())
 meta=dict(sha256=reader.sha(p.read_bytes()),receipt=reader.sha(raw),judgments=len(outs))
 obj,lean=reader.make(p.name,meta)
 return dict(study=i,file=p.name,available=cols,inputs=small,jointMinimum=unified,muxes=len(nodes),**meta),[j['declaration'] for j in obj['judgments']],lean
bank=['import Kernel','open OblStudy','set_option maxRecDepth 8000'];log=[];echo=[]
for s,v in zip(json.loads((D/'cards.json').read_bytes()),json.loads((D/'privacy.json').read_bytes())['studies']):
 info,claims,code=gen(s,v);info['firstLine']=1+len(bank)
 log.append(info);bank.extend(code)
 echo.extend('#print axioms '+q for q in claims)
(D/'Encoders.lean').write_text('\n'.join(bank)+'\n')
p=subprocess.run([L,'-j1','-DwarningAsError=true','--stdin'],input=('\n'.join(bank+echo)+'\n').encode(),capture_output=True,env=dict(os.environ,LEAN_PATH=str(D)),cwd=D)
if p.returncode:raise ValueError(p.stdout[:500],p.stderr[:300])
assert len(p.stdout.splitlines())==len(echo)
(D/'encoders.log').write_bytes(p.stdout)
(D/'encoders.json').write_text(json.dumps(log,indent=1))
print(len(echo),collections.Counter(len(r) for x in log for r in x['inputs']),sum('acquired' in r for x in log for r in x['inputs']),sum(len(x['jointMinimum']) for x in log),sum(x['muxes'] for x in log),log[58])
