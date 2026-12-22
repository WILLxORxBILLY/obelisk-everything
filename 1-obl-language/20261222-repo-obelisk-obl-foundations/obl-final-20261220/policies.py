"""Build finite policies, run only the new studies. Verify by direct path equivalence and kernel translation."""
from independent import *
import reader
B=D.parent/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
L=Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean'
def compile_policy(m,d,p):
 i=m['i'];data=['model Query'+str(i)+' { case ['+','.join('r'+str(j)for j in range(8))+'] }']
 def let(name,expr):
  data.append('read '+name+' = '+expr);return name
 def lit(name,v):return let(name,'['+','.join(map(str,v))+']')
 one=lit('unit',[1]*8);zero=let('nilBit','other(unit,unit)')
 W=[lit('e'+str(a)+str(b),[(w>>j)&1 for w in m['menu']]) for j,(a,b) in enumerate(E)]
 def calc(a,b,op='other'):return let('v'+str(len(data)),op+'('+a+','+b+')')
 def gate(a,b):return calc(a,b,'change')
 trace=[]
 def visit(tree,active):
  if type(tree)==int:return one if tree else zero
  word,l,r=tree;v=W[:]
  for t,j in enumerate(word):
   g=v[k(j,j+1)]
   if t+1==len(word):break
   y=v[:]
   for u in sorted(set(range(5))-{j,j+1}):
    a,b=k(j,u),k(j+1,u)
    y[a]=calc(v[a],gate(g,v[b]))
    y[b]=calc(v[b],gate(g,calc(v[a],v[b])))
   v=y
  hit=gate(active,g);trace.extend([active,hit])
  if r is None:return calc(one,g) if l else g
  left=visit(l,calc(active,hit));right=visit(r,hit)
  return calc(left,gate(g,calc(left,right)))
 answer=let('resultBit',visit(d['chosen'],one))
 let('recorded','['+','.join(trace)+']')
 data+=['prove force(unit,1,other(resultBit,e03),0)','prove covers(recorded,e03)',('prove' if d['minimum']==2 else 'refute')+' covers(e03,recorded)']
 f=D/'policies'/f'Policy{i:02}.obl';f.write_text('\n'.join(data)+'\n')
 raw=subprocess.check_output([B,'run',f]);result=json.loads(raw)['payload']['result']
 assert result['all_satisfied'] and len(result['judgments'])==3
 x,lean=translate(f,sha(raw))
 codes=list(zip(*x['values']['recorded']))
 for a,b in combinations(range(8),2):
  assert (codes[a]==codes[b])==(p['paths'][a]['path']==p['paths'][b]['path'])
 assert len(set(codes))==d['minimum']
 return x,lean
def translate(f,receipt):
 reader.M=f.parent
 meta=dict(receipt=receipt,sha256=sha(f.read_bytes()),judgments=len(re.findall(r'(?m)^\s*(?:prove|refute) ',f.read_text())))
 return reader.make(f.name,meta)
def batch(tag,itr):
 bank=['import Kernel','open OblStudy','set_option maxRecDepth 12000','set_option maxHeartbeats 2000000'];records=[];echo=[]
 if tag=='ReturnCheck':bank=(D/'Local.lean').read_text().splitlines()
 for x,lean in itr:
  r={k:x[k]for k in ['path','digest','receipt','n']}
  r.update(firstLine=len(bank)+1,claims=[{k:c[k]for k in ['line','source','projection','declaration','witness']}for c in x['judgments']])
  records.append(r);bank.extend(lean)
  echo+=['#print axioms '+c['declaration'] for c in x['judgments']]
 save(tag+'.json',records)
 (D/(tag+'.lean')).write_text('\n'.join(bank)+'\n')
 p=subprocess.run([L,'-j1','-DwarningAsError=true','--stdin'],input=('\n'.join(bank+echo)+'\n').encode(),capture_output=True,env=dict(os.environ,LEAN_PATH=str(D)),cwd=D)
 (D/(tag+'.log')).write_bytes(p.stdout+p.stderr)
 if p.returncode:raise ValueError(p.stdout[:400],p.stderr[:400])
 assert len(p.stdout.splitlines())==len(echo) and b'sorryAx' not in p.stdout
 print(tag,len(records),len(echo),flush=True)
def archive(folder,f):
 for j in get(G/(f+'.json')):
  path=G/j['path'] if 'path'in j else G/folder/(str(j['i'])+'.obl')
  if 'source'in j:assert sha(path.read_bytes())==j['source']
  x,l=translate(path,j['receipt'])
  if 'checks'in j:assert len(x['judgments'])==j['checks']
  yield x,l
if __name__=='__main__':
 if len(sys.argv)==1:
  assert sha(B.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
  (D/'policies').mkdir(exist_ok=True)
  batch('Policies',(compile_policy(m,d,p) for m,d,p in zip(*[get(D/(n+'.json'))for n in ['public','exposure','paths']]) if d['chosen']))
 else:
  for f,h in zip(['cases','groups','compiled','return'],['casechecks','groups','compiled','return']):
   if sys.argv[1] != "archive" and f not in sys.argv:continue
   batch(f.title()+'Check',archive(f,h))

