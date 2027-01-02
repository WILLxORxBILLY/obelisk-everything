"""Minimal named input subsets for the fixed release vectors. Synthesize codecs using only XOR, AND, unit and supplied readings."""
import reader,os,ast,itertools,subprocess,json,math,collections
from pathlib import Path
D=Path(__file__).resolve().parent
L=str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean')
reader.M=D/'stores';reader.M.mkdir(exist_ok=True)
binary=D.parents[1]/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
assert reader.sha(binary.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def gen(s,v,w):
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
 for k in unified:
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
 for b in range(max(w).bit_length()):
  wanted=[q>>b&1 for q in w]
  expr=tree(list(range(n)),list(bits),wanted)
  outs[read(f'store{b}',expr)]=wanted
 bits={name:('index',vals) for name,vals in outs.items()}

 for j,g in enumerate(groups):
  subset=['index']
  for b in range(g['bits']):
   wanted=[q>>b&1 for q in g['label']]
   expr=tree(list(range(n)),[k for k,(name,v0) in bits.items() if name in subset],wanted)
   outs[read(f'out{j}b{b}',expr)]=wanted
 # For each audience, test the derived release against its own permitted outputs.
 def unpack(q):
  return list(zip(*(c for z in ast.walk(ast.parse(q,mode='eval')) if isinstance(z,ast.Name) for c in s['values'][z.id])))
 for j,(r,q) in enumerate(v['demands']):
  for word,expr in [('view',r),('ans',q)]:
   vals={};read(word+str(j),[vals.setdefault(a,len(vals)) for a in unpack(expr)])
  target=next(h for h,g in enumerate(groups) if j in g['readers'])
  labels=','.join('out'+str(target)+'b'+str(b) for b in range(groups[target]['bits']))
  lines.extend([f'prove covers([view{j},{labels}],ans{j})',f'prove covers([view{j},ans{j}],[{labels}])'])
 # expected values occur only after executable output definitions
 for t,vals in outs.items():
  read('diff'+t,'other('+t+',['+','.join(map(str,vals))+'])')
  lines.append(f'prove force(unit,1,diff{t},0)')
 p=reader.M/f'Store{i:02}.obl'
 p.write_text('\n'.join(lines)+'\n')
 raw=subprocess.check_output([str(binary),'run',str(p)])
 rv=json.loads(raw)['payload']['result']
 assert rv['all_satisfied'] and all(rv['values'][k]==wanted for k,wanted in outs.items())
 meta=dict(sha256=reader.sha(p.read_bytes()),receipt=reader.sha(raw),judgments=len(outs)+2*len(v['demands']))
 obj,lean=reader.make(p.name,meta)
 return dict(study=i,file=p.name,available=cols,inputs=small,jointMinimum=unified,muxes=len(nodes),**meta),[j['declaration'] for j in obj['judgments']],lean
bank=['import Kernel','open OblStudy','set_option maxRecDepth 8000'];log=[];echo=[]
