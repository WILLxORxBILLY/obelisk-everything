"""Fresh, finite specifications for the historical .obl reader. No prior fixtures."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,subprocess,hashlib,sys
D=Path(__file__).resolve().parent
binpath=D.parents[1]/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
sha=lambda b:hashlib.sha256(b).hexdigest()
assert sha(binpath.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def run(p):
 a=subprocess.run([str(binpath),'run',str(p)],capture_output=True)
 if a.returncode:raise RuntimeError(a.stderr[:320])
 r=json.loads(a.stdout)['payload']['result']
 assert r['all_satisfied']
 return r['values'],sha(a.stdout)
class Circuit:
 def __init__(self,m):
  self.lines=[];self.m=m;self.cache={}
 def name(self,key,expr):
  self.lines.append(f'read {key} = {expr}')
  return key
 def op(self,f,x,y):
  if f=='other':
   if x==y:return 'nilBit'
   if 'nilBit' in (x,y):return x if y=='nilBit' else y
  if f=='change':
   if 'nilBit' in (x,y):return 'nilBit'
   if x==y or y=='unit':return x
   if x=='unit':return y
  key=(f,*sorted([x,y]))
  if key not in self.cache:
   self.cache[key]=self.name('node'+str(len(self.lines)),f+'('+x+','+y+')')
  return self.cache[key]
 def xor(self,x,y):return self.op('other',x,y)
 def inv(self,x):return self.xor('unit',x)
 def mul(self,*xs):
  r='unit'
  for x in xs:r=self.op('change',r,x)
  return r
 def plus(self,*xs):
  r='nilBit'
  for x in xs:r=self.xor(r,self.mul(self.inv(r),x))
  return r
 def mux(self,x,l,r):return self.xor(l,self.mul(x,self.xor(l,r)))
 def count(self,v):
  # kth resulting wire is true iff at least k+1 inputs are one.
  a=[]
  for x in v:
   b=[]
   for z in a:
    b.append(self.plus(z,x));x=self.mul(x,z)
   a=b+[x]
  return a
 def bit(self,k,i):
  return self.mux(k,'unit' if i&1 else 'nilBit','unit' if i&2 else 'nilBit')
 def split(self,worlds,k):
  return [[self.mul(w,(self.bit(k,i) if b else self.inv(self.bit(k,i)))) for i,w in enumerate(worlds)] for b in [0,1]]
 def choose(self,A,B,T,k,p,credit,rights):
  c=[];answer=[];good=[];cost=[]
  for i,S in enumerate([A,B]):
   x,y=[self.plus(*q) for q in self.split(S,k[i])]
   answer.append(y)
   c.append(self.name('offer'+str(i),self.mul(*rights[i],self.plus(self.inv(p[i]),credit),self.xor(x,y))))
   u,v=[self.count(q) for q in self.split(T,k[i])]
   good.append(self.name('useful'+str(i),self.mul(c[i],u[0],v[0])))
   cost.append([self.plus(a,b) for a,b in zip(u,v)])
  def less(i,j):
   return self.plus(*[self.mul(self.inv(a),b) for a,b in zip(cost[i],cost[j])])
  lt=[less(0,1),less(1,0)]
  eq=self.inv(self.plus(*lt))
  chosen=[]
  for i in range(2):
   j=1-i;better=self.plus(lt[i],self.mul(eq,self.inv(p[i]),p[j]))
   chosen.append(self.name('select'+str(i),self.mul(good[i],self.plus(self.inv(good[j]),better))))
  self.name('tieBit',self.mul(*good,self.inv(self.plus(*chosen))))
  self.name('knownBit',self.mul(self.plus(*c),self.inv(self.plus(*good))))
  self.name('emptyBit',self.inv(self.plus(*c)))
  self.name('debit',self.plus(*(self.mul(x,y) for x,y in zip(p,chosen))))
  for h,w in enumerate(T):
   drop=self.plus(*(self.mul(chosen[j],self.xor(answer[j],self.bit(k[j],h))) for j in range(2)))
   self.name('next'+str(h),self.mul(w,self.inv(drop)))
  self.name('overlap',self.mul(*chosen));self.lines.append('prove force(unit,1,overlap,0)')
def specification(row,m):
 a,b,t,credit,k0,k1,p0,p1,perm=row
 mask=lambda s:{i for i in range(m) if s>>i&1}
 keys=k0,k1;prices=p0,p1;offers={};scores={};R=mask(t)
 for i,s in enumerate((a,b)):
  vals={x>>keys[i]&1 for x in mask(s)}
  if perm>>(i*4)&15!=15 or len(vals)!=1 or prices[i]>credit:continue
  offers[i]=next(iter(vals))
  z=sum(x>>keys[i]&1 for x in R)
  if 0<z<len(R):scores[i]=(max(z,len(R)-z),prices[i])
 opts=[i for i in scores if scores[i]==min(scores.values())]
 status=('selected' if len(opts)==1 else 'tie') if opts else ('no-progress' if offers else 'no-offer')
 selected=opts[0] if status=='selected' else None
 nextset=R if selected is None else {w for w in R if w>>keys[selected]&1==offers[selected]}
 out=[int(i in offers) for i in range(2)]+[int(i==selected) for i in range(2)]
 out+=[int(status==s) for s in ('tie','no-progress','no-offer')]+[prices[selected] if selected is not None else 0]+[int(i in nextset) for i in range(m)]
 return status,out,len(scores)==2 and scores[0][0]!=scores[1][0],len(scores)==2 and scores[0][0]!=scores[1][0] and prices[selected]>prices[1-selected]
def raw(row,m):
 a,b,t,credit,k0,k1,p0,p1,perm=row
 return [1,0]+[s>>i&1 for s in [a,b,t] for i in range(m)]+[credit,k0,k1,p0,p1]+[perm>>i&1 for i in range(8)]
def emit(rows,m,path):
 c=Circuit(m)
 A,B,T=[[x+str(i) for i in range(m)] for x in ['left','right','local']]
 rights=[[s+str(j) for s in ('grant','listen','portOk','live')] for j in range(2)]
 names=['unit','nilBit']+A+B+T+['credit','keyA','keyB','priceA','priceB']+sum(rights,[])
 inputs='model Exchange { case ['+','.join('w'+str(i) for i in range(len(rows)))+'] }\n'
 inputs+=''.join('read '+n+' = ['+','.join(map(str,v))+']\n' for n,v in zip(names,zip(*(raw(x,m) for x in rows))))
 c.choose(A,B,T,['keyA','keyB'],['priceA','priceB'],'credit',rights)
 path.write_text(inputs+'\n'.join(c.lines)+'\n')
 return len(c.lines)
outputs=['offer0','offer1','select0','select1','tieBit','knownBit','emptyBit','debit']
def suite(name,m,rows):
 stats=Counter();book=[];first=None
 for i in range(0,len(rows),1000):
  pack=rows[i:i+1000];p=D/('batch'+name+'.obl')
  gates=emit(pack,m,p);values,h=run(p)
  book.append([i,len(pack),sha(p.read_bytes()),h])
  for j,row in enumerate(pack):
   label,expected,diff,trade=specification(row,m)
   assert expected==[values[k][j] for k in outputs+['next'+str(z) for z in range(m)]],row
   stats[label]+=1;stats['different_size']+=int(diff);stats['overrides_cheaper']+=int(trade)
   if trade and first is None:first=[row,expected]
 print(name,stats,first,flush=True)
 return dict(count=len(rows),summary=stats,batches=book,body_lines=gates,first_trade=first)
def cases():
 yield 'Two',4,[x+(255,) for x in product(range(1,16),range(1,16),range(1,16),*([range(2)]*5))]
 yield 'Three',8,[(a,b,t,c,0,1,p,q,255) for a,b,t,c,p,q in product((1,2,255),(1,4,255),range(1,256),range(2),range(2),range(2))]
 yield 'Rights',8,[(a,b,23,1,0,1,1,0,x) for a,b,x in product((1,2),(1,4),range(256))]
if __name__=='__main__':
 assert __debug__
 witness=[(1,4,23,1,0,1,1,0,255),(1,4,27,1,0,1,1,0,255),(2,1,27,1,0,1,1,0,254),(1,1,255,1,0,1,1,1,255)]
 emit(witness,8,D/'Choice.obl')
 data,_=run(D/'Choice.obl')
 print({k:data[k] for k in outputs},flush=True)
 r={k:suite(k,m,x) for k,m,x in cases()}
 (D/'decision.json').write_text(json.dumps(r,indent=1)+'\n')
