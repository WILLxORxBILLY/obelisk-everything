from proof import *
from diagnose import *
def verifyrow(row,k):
 W=row['received'];Y=row['worlds']
 code=['model Custody { case [w0,w1,w2,w3] }',kernel.col('unit',[1]*4),'read zero = other(unit,unit)']
 base=['e%d%d'%(a,b)for a,b in edges]
 for name,(a,b)in zip(base,edges):code.append(kernel.col(name,[bit(w,a,b)for w in W]))
 def add(expr):
  name='v'+str(len(code));code.append('read '+name+' = '+expr);return name
 def xor(a,b):return add('other('+a+','+b+')')
 def mul(a,b):return add('change('+a+','+b+')')
 def advance(v,a):
  res=v[:];b=a+1;s=v[idx(a,b)]
  for k in range(5):
   if k in [a,b]:continue
   u,j=idx(k,a),idx(k,b)
   res[u]=xor(v[u],mul(s,v[j]))
   res[j]=xor(v[j],mul(s,xor(v[u],v[j])))
  return res,s
 v=base;cue=[]
 for a in row['word']:
  v,r=advance(v,a);cue.append(r)
 for x,(a,b) in zip(v,edges):
  expected=array([str(bit(w,a,b))for w in Y])
  code.append('prove force(unit,1,other('+x+','+expected+'),0)')
 def formula(values):
  full=[]
  for ix,t in enumerate(row['rows']):
   if not values[ix]:continue
   term='unit'
   for m,b in enumerate(t):
    term=mul(term,cue[m]if b else xor(cue[m],'unit'))
   full.append(term)
  z='zero'
  for term in full:z=xor(z,term)
  return z
 low=formula([0,1,0,1]);high=formula([0,0,1,1])
 code+=['read notes = '+array(cue),'read store = '+array([low,high]),'read received = '+array(base),'read oldTable = '+array(v),'prove covers(notes,oldTable)','prove covers(store,received)','prove covers(store,oldTable)','refute covers('+low+',oldTable)','refute covers('+high+',oldTable)']
 return run(code,'Diagnose'+str(k))
if __name__=='__main__':
 out=[verifyrow(r,i)for i,r in enumerate(json.load(open('diagnostics.json')))]
 Path('diagnostic-runs.json').write_text(json.dumps(out,indent=1));print(len(out),sum(r['tests']for r in out))
