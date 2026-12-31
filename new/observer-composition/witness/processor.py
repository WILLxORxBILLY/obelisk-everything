"""Compiled rank-eight local packet, live slot acquisition and independent inverse map."""
import os,sys,json,struct,hashlib,tempfile,subprocess
from pathlib import Path
sys.path.insert(0,'peer')
import machine as m
from experiment import J,tag,H,sig,address,packet,encode,rec,rows,trials,data,M,I,R
# slot 0 nil, 1..8 axes, 9..28 data and pilots, 29..92 installed sites + shadow
SITE=28; REL=93; OK=203; COEF=204; NEXT=234; FREE=237
def bits(n,k):return [(n>>i)&1 for i in range(k)]
def check(x):return (x&1)^((x>>4)&1)
def boot(trial):
 x=[0]+[1<<k for k in range(8)]
 for a in trial['acts']:x.extend([2*a[6],a[7]+8*a[8]])
 assert len(x)==29
 return x
class Circuit(m.Circuit):
 def __init__(self):
  super().__init__(FREE)
  self.stages=[];self.samples=[]
 def conj(self,v):
  x=v[0]
  for y in v[1:]:x=self.prod(x,y)
  return x
 def match(self,b,val):
  return self.conj([x if (val>>i)&1 else self.add(1,x) for i,x in enumerate(b)])
 def encode(self,k,pos):
  # Encode exactly which row was observed, independent of requested identity.
  a=9+2*k;b=a+1
  z=[self.probe(b,i) for i in range(6)]
  f=[[self.match(z[i:i+3],v) for v in range(7)] for i in (0,3)]
  pick=[self.prod(f[0][u],f[1][v]) for u,v in map(sig,J)]
  self.op(pos,a);self.op(pos,1)
  for j in range(4):
   t=self.add(*([1] if (10>>j)&1 else []),*(x for i,x in enumerate(pick) if ((10^i)>>j)&1))
   self.op(pos,self.to_axis(t,j+4))
   if not j:self.op(pos,t)
 def scan(self,k,fault='normal'):
  # Apertures are physical wire choices, never an input to the decoder.
  j=J[k];x=address(j);base=REL+11*k;real=x
  if fault=='shadow':real=64
  if fault=='wrong-site':real=27
  mark=self.mark()
  self.encode(k,SITE+real)
  prepared=len(self.cmd)
  for i in range(1,64):
   pos=SITE+(64 if fault=='shadow' and i==x else i)
   count={'double':2,'triple':3,'omission':0}.get(fault,1)
   gate=self.ef if pos==SITE+real else 0
   w=self.mark()
   old=self.add(pos)
   for _ in range(count if gate else 1):
    self.op(pos,gate,1)
    if gate:self.samples.append([k,len(self.cmd),pos-SITE])
   # An omitted sampler carries no successful delta. A rerouted sampler sees a shadow.
   new=(SITE+64 if fault=='moved-tap' and i==x else pos)
   if new!=pos:old=self.add(new)
   reply=self.turn(old,new);self.op(reply,new)
   delta=self.add(new,old);pulse=self.turn(1,delta);self.op(pulse,delta)
   stop=len(self.cmd)
   if fault!='missing-tap' or i!=x:
    self.op(base+10,reply)
    for ix,v in enumerate(bits(1+16*i,10)):
     if v:self.op(base+ix,pulse)
   self.clear(w,stop)
  self.clear(mark,prepared)
  self.group('acquire-'+str(k+1))
 # Addition mod seven with end-around carry. 000 and 111 denote zero internally.
 def plus(self,x,y):
  carry=0;out=[]
  for a,b in zip(x,y):
   d=self.add(a,b);out.append(self.add(d,carry))
   carry=self.add(self.prod(a,b),self.prod(d,carry))
  z=[]
  for j,a in enumerate(out):
   z.append(self.add(a,carry))
   if j<2:carry=self.prod(a,carry)
  return z
 def lin(self,values,weights):
  out=None
  for x,c in zip(values,weights):
   c=int(c)%7
   if not c:continue
   y=x if c in (1,2,4) else [self.add(a,1) for a in x]
   k={1:0,2:1,4:2}.get(c,{6:0,5:1,3:2}.get(c))
   v=y[-k:]+y[:-k]
   out=v if out is None else self.plus(out,v)
  zero=self.conj(out)
  return [self.add(a,zero) for a in out]
 def consume(self):
  start=self.mark();ok=1;obs=[]
  for k,j in enumerate(J):
   base=REL+11*k
   w=self.match(list(range(base,base+10)),1+16*address(j))
   r=[self.probe(base+10,i) for i in range(8)]
   good=self.match(r[4:],k)
   obs.append(r[1:4])
   ok=self.conj([ok,w,good,self.add(r[0],r[4]),self.add(1,self.conj(r[1:4]))])
  out=[self.prod(ok,b) for row in data(I) for b in self.lin(obs,row)]
  stop=len(self.cmd)
  self.op(OK,ok)
  for i,b in enumerate(out):self.op(COEF+i,b)
  self.clear(start,stop)
  self.group('reconstruct')
  # A different program gets only the 30 coordinate rails. Predict tick 5 cut 2.
  start=self.mark()
  h=[list(range(COEF+3*i,COEF+3*i+3)) for i in range(10)]
  y=self.lin(h,list(R[21,:]))
  end=len(self.cmd)
  for i,q in enumerate(y):self.op(NEXT+i,q)
  self.clear(start,end)
  self.group('reuse')
 def full(self,mode='normal'):
  for k in range(10):self.scan(k,mode if k==0 else 'normal')
  self.consume()
  self.final()
  return self

def execute(c,tr):
 u=boot(tr);x=u+[0]*(c.high-len(u));init=x[:];taps={};event={t:(k,i) for k,t,i in c.samples}
 cuts={end:n for n,end,_,_ in c.groups}
 active=[];changes=0
 flat=[a for r,p in tr['obs'] for a in bits(r,10)+[p]]
 h=tr['decoded'] or [0]*10
 result=[int(tr['accepted'])]+[b for v in h for b in bits(v%7,3)]
 y=rows(h)[0][21]%7
 for i,(t,a,b) in enumerate(c.cmd,1):
  old=x[t];x[t]^=x[a] if not b or m.hit(x[a],old) else 0
  changes+=x[t]!=old
  if b and SITE<t<=SITE+64 and x[t]!=old:active.append([i,t-SITE,old,x[t]])
  if i in event:
   k,p=event[i]
   assert t==SITE+p and x[t]==old^17
   taps[i]=[(t,x[t]),(SITE+address(J[k]),x[SITE+address(J[k])])]
  if i in cuts:
   name=cuts[i]
   if name.startswith('acquire'):
    n=int(name.split('-')[1])
    assert x[REL:OK]==flat[:11*n]+[0]*(110-11*n)
    assert not any(x[SITE+1:REL])
    taps[i]=list(enumerate(flat[11*n-11:11*n],REL+11*n-11))
   if name in ('reconstruct','reuse'):
    assert x[REL:OK]==flat and x[OK:NEXT]==result
    taps[i]=list(enumerate(result,OK))
    if name=='reuse':
     assert x[NEXT:FREE]==bits(y,3)
     taps[i]+=list(enumerate(bits(y,3),NEXT))
   if name!='undo':assert not any(x[c.startwork:])
 assert x==init
 taps[len(c.cmd)]=list(enumerate(init))
 return dict(name=tr['name'],changes=changes,active=active,accepted=tr['accepted'],prediction=y),taps
def render(c,tr,taps):
 slots=boot(tr);ns=['axis'+str(j) for j in range(8)]+['raw'+str(j) for j in range(20)]
 chart=[[m.hit(x,y) for y in slots[1:]] for x in slots[1:]]
 src=['model Fold {',' port ['+','.join(ns)+']',' compare = '+json.dumps(chart),' }','nilp = other(axis0,axis0)']
 v=['nilp']+ns+['nilp']*(c.high-len(slots));i=0;obs=[];expect=[]
 while i<len(c.cmd):
  a=c.cmd[i][0];w=v[a]
  for _ in range(12):
   if i==len(c.cmd):break
   t,s,g=c.cmd[i]
   if t!=a:break
   w=('turn' if g else 'other')+'('+v[s]+','+w+')'
   i+=1
   if i in taps:break
  v[a]='w'+str(i)
  src.append(v[a]+' = '+w)
  for t,z in taps.get(i,[]):obs.append(v[t]);expect.append(z)
 def vec(l):return '['+','.join(map(str,l))+']'
 src+=['case sampled = '+vec(obs),'read zeroes = '+vec([0]*len(obs))]
 answers={}
 for k in range(8):
  key='bit'+str(k);answers[key]=[(v>>k)&1 for v in expect]
  src+=['read '+key+' = compare(axis'+str(k^4)+',sampled)']
 src.append('prove force(zeroes,0,other(bit0,'+vec(answers['bit0'])+'),0)')
 return ('\n'.join(src)+'\n').encode(),answers
def native(raw,answers):
 with tempfile.TemporaryDirectory() as d:
  f=Path(d)/'Check.obl'
  for i in range(2):
   body=raw.replace(b'prove force',b'refute force') if i else raw
   f.write_bytes(body)
   p=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
   assert p.returncode==2*i,(p.stderr[:300],p.stdout[:280])
   r=json.loads(p.stdout)['payload']
   assert r['input']['source_sha256']==hashlib.sha256(body).hexdigest()
   assert r['result']['all_satisfied']==(not i)
   for q,val in answers.items():assert r['result']['values'][q]==val
def main():
 report=[];D=trials();base=Circuit().full()
 for tr in D:
  n=tr['name']
  if n in ('no-start','fabricated','preloaded'):continue
  c=base if n in ('normal','shift','wrong-cut','permuted','split','silent-wait','lost','equal-wrong-cut') else Circuit().full(n)
  stat,taps=execute(c,tr)
  if n=='normal':
   tape=m.tape(c.cmd);Path('fold.bin').write_bytes(tape)
   ledger=c.ledger()
   for field in ['trace','writes']:ledger.pop(field)
   ledger.update(constants=c.startwork-FREE,samples=c.samples,firstWork=c.startwork)
   print(ledger,flush=True)
  if n in ('normal','wrong-cut','split','shadow','missing-tap','wrong-site'):
   raw,answers=render(c,tr,taps)
   if n=='normal':Path('Fold.obl').write_bytes(raw)
   if not os.getenv('DRY'):native(raw,answers)
   stat.update(sha=hashlib.sha256(raw).hexdigest(),checks=sum(map(len,answers.values())))
   print(n,stat['accepted'],stat['prediction'],len(raw),flush=True)
  report.append(stat)
 Path('ledger.json').write_text(json.dumps(dict(ledger=ledger,trials=report),indent=1)+'\n')
if __name__=='__main__':main()
