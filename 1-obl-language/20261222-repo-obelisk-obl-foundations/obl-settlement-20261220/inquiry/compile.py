"""Generate only fresh Boolean lifts of the delivered policies. No legacy runs."""
import subprocess,sys
from solve import *
base=D.parent
sys.path.insert(0,str(base/'bridge'))
import bind
bind.M=D/'native'
bind.M.mkdir(exist_ok=True)
binary=base.parent/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
bh=bind.sha(binary.read_bytes())
assert bh=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def make(t,task,no):
 ws=task+[w for w in range(1024) if pooled(w)==pooled(task[0]) and w not in task]
 assert len(ws)==64
 lines=['model Policy%d { case ['%no+','.join('w'+str(w) for w in ws)+'] }']
 def rd(name,x):
  if type(x)==list:x=str(x).replace(' ','')
  lines.append('read '+name+' = '+x)
  return name
 zero=rd('zero',[0]*64)
 one=rd('unit',[1]*64)
 e={p:rd('edge%d%d'%p,[bit(w,*p) for w in ws]) for p in pairs}
 def mux(b,x,y):return x if x==y else f'other({x},change({b},other({x},{y})))'
 def run(node,e):
  if type(node)==int:return [one if node else zero]
  i,lo,hi=node;j=i+1;b=e[i,j];u=dict(e)
  for k in range(5):
   if k==i or k==j:continue
   a,c=[tuple(sorted([v,k])) for v in [i,j]]
   x,y=e[a],e[c]
   u[a]=rd('v'+str(len(lines)),f'other({x},change({b},{y}))')
   u[c]=rd('v'+str(len(lines)),mux(b,y,x))
  left=run(lo,e);right=run(hi,u)
  size=max(len(left),len(right))
  left+=[zero]*(size-len(left));right+=[zero]*(size-len(right))
  inner=[rd('v'+str(len(lines)),mux(b,x,y)) if x!=y else x for x,y in zip(left,right)]
  return [inner[0],one,one if i&1 else zero,one if i&2 else zero,b]+inner[1:]
 names=run(t,e)
 outs=[rd('out'+str(i),x) for i,x in enumerate(names)]
 rd('inside',[1]*8+[0]*56)
 rd('errorBit','other(out0,edge03)')
 lines.extend(['prove force(inside,1,errorBit,0)'])
 p=bind.M/('task%02d.obl'%no)
 p.write_text('\n'.join(lines)+'\n')
 raw=subprocess.check_output([str(binary),'run',str(p)])
 result=json.loads(raw)['payload']['result']
 if no==0 or '--test' in sys.argv:print(str(result)[0:350],result.keys())
 assert result['all_satisfied'] and len(result['judgments'])==1
 values=result['values']
 if '--test' in sys.argv:print(str(values['out0'])[:400]);sys.exit()
 for a,w in enumerate(ws):
  tr=t;u=w;expected=[]
  while type(tr)!=int:
   i=tr[0];r,u=contact(u,i)
   expected.extend([1,i&1,i>>1,r])
   tr=tr[1+r]
  bits=[values[k][a] for k in outs]
  assert bits==[tr]+expected+[0]*(len(bits)-len(expected)-1)
 assert sum(values['errorBit'][:8])==0
 d,ll=bind.make(p.name,dict(sha256=bind.sha(p.read_bytes()),receipt=bind.sha(raw),judgments=1))
 return dict(task=no,sha256=d['digest'],rawRun=d['receipt'],declaration=d['judgments'][0]['declaration'],rows=64,correct=64-sum(values['errorBit']),traceBits=len(outs)-1,lines=len(lines)),ll
lean=['import Kernel','open OblStudy','set_option maxRecDepth 8000','set_option maxHeartbeats 5000000']
summary=[]
for no,(task,p) in enumerate(zip(json.load(open(D/'tasks.json')),json.load(open(D/'policies.json')))):
 if p['tree'] is None:continue
 d,l=make(p['tree'],task,no)
 summary.append(d);lean.extend(l)
assert len(summary)==57 and sum(d['correct'] for d in summary)==2880
print('Verified',len(summary),'policies and',sum(d['rows'] for d in summary),'complete traces')
(D/'run.json').write_text(json.dumps(dict(binary=bh,programs=summary),indent=1)+'\n')
(D/'Policies.lean').write_text('\n'.join(lean)+'\n')

