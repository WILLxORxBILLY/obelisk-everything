"""Finite native kernel. Values before the boundary stay in the occurrence process."""
import hashlib,json,subprocess,tempfile,itertools
from pathlib import Path
D=Path(__file__).resolve().parent
EXE=D.parents[2]/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
PIN='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def sha(b):return hashlib.sha256(b).hexdigest()
def stable(obj):return json.dumps(obj,sort_keys=True,separators=(',',':'),allow_nan=False).encode()
def digest(obj):return sha(stable(obj))
def require(ok,msg):
 if not ok:raise ValueError(msg)
def run(code,folder=None):
 require(sha(EXE.read_bytes())==PIN,'Unrecognized native build')
 with tempfile.TemporaryDirectory(dir=folder) as tmp:
  p=Path(tmp)/'Query.obl';p.write_text(code)
  proc=subprocess.run([EXE,'run',p],timeout=12,capture_output=True)
  require(proc.returncode==0,'Native execution failed')
  result=json.loads(proc.stdout);a=result['payload']
  require(a['input']['source_sha256']==sha(code.encode()) and a['result']['all_satisfied'] and all(j['satisfied'] for j in a['result']['judgments']),'Native judgment failed')
  return a['result']['values'],result['sha256']
def col(k,items):return 'read '+k+' = ['+','.join(map(str,items))+']'
def support(facts,folder=None):
 # Enumerate every Boolean function of two arguments. Require each supplied observation.
 a=['model Possibilities {',' case ['+','.join('f'+str(i) for i in range(16))+']','}',col('unit',[1]*16)]
 q='unit'
 for i in range(4):
  a.append(col('p'+str(i),[(m>>i)&1 for m in range(16)]))
  if str(i) in facts:
   leaf='p'+str(i) if facts[str(i)] else 'other(unit,p'+str(i)+')'
   q='change('+q+','+leaf+')'
 a.append('read fits = '+q)
 a += [f'status{i} = force(fits,1,p{i})' for i in range(4)]
 values,r=run('\n'.join(a)+'\n',folder)
 candidates=[m for m in range(16) if all(((m>>int(i))&1)==b for i,b in facts.items())]
 require([m for m,k in enumerate(values['fits'])if k]==candidates,'Support disagrees')
 return [values[f'status{i}'] for i in range(4)],r
def synth(bits):
 a,b,c,d=bits
 terms=[s for s,k in [('unit',a),('x',a^c),('y',a^b),('change(x,y)',a^b^c^d)]if k]
 f=terms[0] if terms else 'other(x,x)'
 for t in terms[1:]:f='other('+f+','+t+')'
 price=a^b^c^d
 lines=['model Discovered {',' case [zz,zo,oz,oo]','}',col('x',[0,0,1,1]),col('y',[0,1,0,1]),col('unit',[1]*4),col('target',bits),'read result = '+f,'read error = other(result,target)','prove force(unit,1,error,0)','prove covers([x,y],target)',f'prove build([x,y],[target],{price})']
 if price:lines+=['refute build([x,y],[target],0)']
 code='\n'.join(lines)+'\n'
 v,r=run(code)
 require(v['result']==bits,'Synthesis mismatch')
 return dict(source=code,formula=f,paid=price,receipt=r)

