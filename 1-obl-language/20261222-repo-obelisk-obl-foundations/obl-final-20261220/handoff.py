"""Acquire a private continuation label, then reconstruct a full five-slot table.
The receiving circuit receives only the 3 label bits, unit and the fresh request.
Truth columns are introduced after its last output for independent verification."""
from policies import *
from exposure import view,jump,tasks
from itertools import product
import itertools
W=tasks[85];prior=[w>>2&1 for w in W]
P=[jump[2][jump[1][w]]for w in W]
def sense(v,word):
 out=[]
 for j in word:out.append(view[j][v]);v=jump[j][v]
 return tuple(out)
def find():
 for n in range(1,9):
  for w in product(range(4),repeat=n):
   obs=[sense(v,w)for v in P]
   if len(set(zip(prior,obs)))==8:return w,obs
word,observations=find()
assert word==(0,1,1,3,3,2,1,0)
tags=[sum(1 for j in range(i) if prior[j]==z)for i,z in enumerate(prior)]
print('private fixed word',word,'tags',tags)
assert sha(B.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
class Source:
 def __init__(self,name,n):
  self.n=n;self.body=['model '+name+' { case ['+','.join('r'+str(i)for i in range(n))+'] }']
  self.literal('unit',[1]*n);self.let('nilBit','other(unit,unit)')
 def let(self,name,rhs):
  self.body.append('read '+name+' = '+rhs);return name
 def literal(self,name,v):return self.let(name,'['+','.join(map(str,v))+']')
 def op(self,x,y,f='other'):return self.let('t'+str(len(self.body)),f+'('+x+','+y+')')
 def mul(self,x,y):return self.op(x,y,'change')
 def basis(self,inputNames,patterns):
  result=[]
  for p in patterns:
   v='unit'
   for x,b in zip(inputNames,p):v=self.mul(v,x if b else self.op(x,'unit'))
   result.append(v)
  return result
 def emit(self,name,terms,bits):
  v='nilBit'
  for u,b in zip(terms,bits):
   if b:v=self.op(u,v)
  return self.let(name,v)
 def check(self,x,y):self.body.append(f'prove force(unit,1,other({x},{y}),0)')
 def run(self,name):
  p=D/(name+'.obl');p.write_text('\n'.join(self.body)+'\n')
  raw=subprocess.check_output([B,'run',p]);assert json.loads(raw)['payload']['result']['all_satisfied']
  return translate(p,sha(raw))
def acquire():
 s=Source('Acquire',8)
 inp=[s.literal('answer',prior)]+[s.literal('private'+str(k),col)for k,col in enumerate(zip(*observations))]
 terms=s.basis(inp,[(z,)+r for z,r in zip(prior,observations)])
 for j in range(2):s.emit('label'+str(j),terms,[(v>>j)&1 for v in tags])
 s.let('record','[answer,label0,label1]')
 s.literal('post',P);s.literal('distinct',list(range(8)))
 s.body+=['prove covers(record,post)','prove covers(post,record)','prove covers(record,distinct)','refute covers(answer,post)','refute covers([answer,label0],post)','refute covers([answer,label1],post)']
 x,y=s.run('Acquire85')
 records=list(zip(*x['values']['record']))
 assert records==[(q,t&1,t>>1)for q,t in zip(prior,tags)]
 save('handoff85.json',dict(word=word,private=observations,records=records,table=P))
 return x,y
def resume():
 data=get('handoff85.json')
 records=[tuple(r)for r in data['records']]
 code=dict(zip(records,P))
 # compile once for the whole public menu, independent of which row occurs
 order=sorted(code);trials=list(product(order,range(4)))
 s=Source('Resume',len(trials))
 inp=[s.literal(n,[r[j]for r,a in trials]) for j,n in enumerate(['answer','label0','label1'])]
 acts=[s.literal('request'+str(j),[int(a==j)for r,a in trials])for j in range(4)]
 terms=s.basis(inp,order)
 v=[s.emit('edge'+str(j),terms,[code[r]>>j&1 for r in order])for j in range(10)]
 nxt=v[:];reply='nilBit'
 for j,a in enumerate(acts):
  g=s.mul(a,v[k(j,j+1)]);reply=s.op(reply,g)
  for u in sorted(set(range(5))-{j,j+1}):
   l,h=k(j,u),k(j+1,u)
   nxt[l]=s.op(nxt[l],s.mul(g,v[h]))
   nxt[h]=s.op(nxt[h],s.mul(g,s.op(v[l],v[h])))
 s.let('received',reply)
 s.let('current','['+','.join(v)+']');s.let('successor','['+','.join(nxt)+']')
 # Fresh verification targets, with no influence on the computation.
 def ref(w,j):
  a,b=j,j+1
  vectors=[[i]for i in range(5)]
  guard=w>>k(a,b)&1
  if guard:vectors[a],vectors[b]=[a,b],[a]
  def dot(s,t):return sum((w>>k(u,v))&1 for u in vectors[s] for v in vectors[t]if u!=v)%2
  return guard,sum(dot(s,t)<<i for i,(s,t)in enumerate(E))
 checks=[ref(code[r],j)for r,j in trials]
 s.literal('expectedReply',[v0 for v0,v1 in checks]);s.check('received','expectedReply')
 for j in range(10):
  s.literal('before'+str(j),[code[r]>>j&1 for r,a in trials]);s.check(v[j],'before'+str(j))
  s.literal('after'+str(j),[v1>>j&1 for v0,v1 in checks]);s.check(nxt[j],'after'+str(j))
 s.body+=['prove covers([answer,label0,label1],current)','refute covers(answer,current)','prove covers([answer,label0,label1,request0,request1,request2,request3],[received,successor])']
 return s.run('Resume85')
if __name__=='__main__':batch('Handoff',[acquire(),resume()])
