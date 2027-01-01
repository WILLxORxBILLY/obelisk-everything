"""Observer 46. Five common endpoints. Generates and checks the actual signed-word tests."""
import hashlib,itertools,json,os,pathlib,subprocess,sys,tempfile
from itertools import combinations as choose
from functools import reduce
from operator import xor
P=pathlib.Path
assert __debug__
def xp(it):return reduce(xor,it,0)
def sha(b):return hashlib.sha256(b).hexdigest()
def save(f,s):
 if '--record'in sys.argv:P(f).write_text(s)
 assert P(f).read_text()==s,f

class Chart:
 def __init__(self,d):
  self.d=d
  r=min(d,8)
  info=json.loads(P('pins/data.json').read_bytes())['six' if r==6 else 'eight']
  matrix=json.loads(P(f'pins/Return{r}.obl').read_text().splitlines()[2].split('=')[1])
  self.rows=[sum(x<<i for i,x in enumerate(t))for t in matrix]
  self.diag=(1<<r)-1
  if d==10:self.rows+=[512,256]
  self.src=info
  self.P=info['P']; h=xp(self.P)
  self.H=[h]+[h^p for p in self.P]
  self.V=range(1<<d)
  self.extra=[h^t for t in info['Y']]
  self.pre=[h^t for t in info.get('pre',[])]
  self.stars=[[h^t for t in star]for star in info.get('sets',[])]
  assert all(self.B(i,i)==0 for i in self.V)
  assert self.admit(self.H)
 def L(self,x):
  return xp((r&((1<<i)-1))^(self.diag&1<<i)for i,r in enumerate(self.rows)if (x>>i)&1)
 def f(self,x,y):return (self.L(x)&y).bit_count()&1
 def q(self,x):return self.f(x,x)
 def B(self,x,y):return self.f(x,y)^self.f(y,x)
 def admit(self,A):return not any(map(self.q,A)) and all(self.B(x,y)for x,y in choose(A,2))
 def shifts(self,residuals):
  return [v for v in self.V if self.admit([a^v for a in self.H+residuals])]
 def times(self,t,u):
  a,b=t;x,y=u
  return (a^x,b^y^self.f(a,x))
 def prod(self,it):return reduce(self.times,it,(0,0))
 def turn(self,a,x):return x^(a*self.B(a,x))

def show(seq):return '['+','.join(map(str,seq))+']'
class Test:
 def __init__(self,c):
  self.c=c;self.w={};self.expected={};self.bits={};self.g={'p'+str(i):1<<i for i in range(c.d)}
  self.lines=['model Volume {',' port '+show(self.g),' compare = '+show(show(x>>i&1 for i in range(c.d)) for x in c.rows),'}']
  self.un=self.word(0);self.minus=self.word(0,1)
 def put(self,t):
  a='a'+str(len(self.lines));self.lines.append(a+' = '+t);return a
 def profile(self,x):
  if not x:return self.add('p0','p0')
  return reduce(self.add,['p'+str(i)for i in range(self.c.d)if x>>i&1])
 def add(self,a,b):
  p=self.put(f'other({a},{b})');self.g[p]=self.g[a]^self.g[b];return p
 def times(self,a,b):
  p=self.put(f'enact({a},{b})');self.w[p]=self.c.times(self.w[a],self.w[b]);return p
 def inv(self,a):
  p=self.put(f'enact({a},"inv")');x,b=self.w[a];self.w[p]=x,b^self.c.q(x);return p
 def word(self,x,s=0):
  z=self.c.L(x)
  name=''.join('IXZJ'[(x>>i&1)+2*(z>>i&1)]for i in range(self.c.d))
  p=self.put('word("'+('-' if s else '')+name+'")');self.w[p]=x,s;return p
 def sign(self,k):
  a=self.put(f'enact({k},"sign")');self.bits[a]=self.w[k][1];return a
 def comm(self,x,y):
  a=self.times(x,y);b=self.times(y,x)
  q=self.times(a,self.inv(b));assert not self.w[q][0]
  return self.sign(q)
 def turn(self,a,b):
  p=self.put(f'turn({a},{b})');self.g[p]=self.c.turn(self.g[a],self.g[b]);return p
 def test(self,label,entries,want,uniform=True):
  out=[self.bits[t]for t in entries]
  assert all(v==want for v in out)==uniform,(label,out)
  self.lines+=['read '+label+' = '+show(entries), ('prove' if uniform else 'refute')+' force('+show([1]*len(entries))+f',1,{label},{want})']
  self.expected[label]=out
 def run(self,name):
  for key,(x,b) in self.w.items():
   mask=lambda x:format(x,'0'+str(self.c.d)+'b')[::-1]
   self.expected[key]=dict(kind='word',x=mask(x),z=mask(self.c.L(x)),sign=b,phase=b*2)
  self.expected.update(self.bits)
  raw='\n'.join(self.lines)+'\n'
  save(name+'.obl',raw)
  ids=[i for i,t in enumerate(self.lines)if t.startswith(('prove ','refute '))]
  with tempfile.TemporaryDirectory()as tmp:
   f=P(tmp)/'case.obl'
   for idx in [-1]+list(range(len(ids))):
    script=self.lines.copy()
    if idx>=0:
     k=ids[idx];mode,tail=script[k].split(' ',1)
     script[k]=('prove 'if mode=='refute'else'refute ')+tail
    src='\n'.join(script)+'\n';f.write_text(src)
    r=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
    assert r.returncode==2*(idx>=0),(idx,r.stderr[:250],r.stdout[:250])
    obj=json.loads(r.stdout)['payload']
    assert obj['input']['source_sha256']==sha(src.encode())
    result=obj['result']
    assert result['space']['rank']==self.c.d
    assert len(ids)==len(result['judgments'])
    assert [v['index']for v in result['judgments']if not v['satisfied']]==([]if idx<0 else[idx])
    vals=result['values']
    for key,t in self.expected.items():assert vals[key]==t,(key,t,vals[key])
    for key,x in self.g.items():
     if key.startswith('p'):continue
     assert vals[key]['answers']==[self.c.B(1<<j,x)for j in range(self.c.d)]
  return dict(source=sha(raw.encode()),flips=len(ids),enacts=raw.count('enact('),turns=raw.count('turn('),
              values=sha(json.dumps(vals,sort_keys=True).encode()))

def trial(c,v,Z,name,clean=True,negative=False):
 t=Test(c);H=list(map(t.word,c.H));V=t.word(v)
 if negative:V=t.times(t.minus,V)
 signed=[t.times(A,V)for A in H]+[t.times(t.word(z),V)for z in Z]
 grades=[t.profile(x^v)for x in c.H+Z]
 edges={(i,j):t.add(grades[i],grades[j])for i,j in choose(range(len(grades)),2)}
 volume=reduce(t.times,signed[:5]);orig=reduce(t.times,H)
 # Every original edge word is unchanged exactly. Compare with the old signed product.
 old=[];squares=[];pairs=[]
 for i,j in choose(range(5),2):
  e=t.times(signed[i],signed[j]);w=t.times(H[i],H[j])
  assert t.w[e]==t.w[w]
  old.append(t.sign(t.times(e,t.inv(w))))
  # The even generator C=Hi Hj has square -1. P=1+C is the unnormalised quarter-turn.
  assert t.w[t.inv(e)]==t.w[t.times(signed[j],signed[i])]
  squares.append(t.sign(t.times(e,e)))
 t.test('unchanged',old,0)
 t.test('skew',squares,1)
 vol=t.times(volume,t.inv(orig));assert t.w[vol]==(v,int(negative))
 t.test('orientation',[t.sign(vol)],int(negative))
 t.test('allSquareOne',[t.sign(t.times(x,x))for x in signed],0,clean)
 for i,j in choose(range(len(signed)),2):pairs.append(t.comm(signed[i],signed[j]))
 t.test('anticommute',pairs,1,clean)
 # The full written product anticommutes with the last axis iff n is even in the clean family.
 full=reduce(t.times,signed)
 t.test('fullParity',[t.comm(full,signed[-1])],int(len(signed)%2==0),clean)
 hits=[]
 # One real disjoint square with the last letter, compared in both orders.
 n=len(grades);i,j,k,l=0,1,2,n-1
 def route(x,y):
  a=edges[x];b=edges[y];p=edges[i,k]
  first=t.turn(a,p);last=t.turn(b,first)
  assert t.g[last]==t.g[edges[j,l]]
  assert t.g[t.turn(a,t.turn(b,last))]==t.g[p]
  return last
 left=route((i,j),(k,l));right=route((k,l),(i,j))
 blank=t.add(left,right)
 for idx in range(c.d):
  bit=t.put(f'compare([p{idx}],[{blank}])')
  t.bits[bit]=0;hits.append(bit)
 t.test('sameEndpoint',hits,0)
 # Four homogeneous terms of the two literal parent sums on this face.
 t.test('oppositeOrders',[t.comm(signed[a],signed[b])for a in (i,j)for b in(k,l)],1,clean)
 stats=t.run(name)
 stats.update(shift=v,residuals=Z,shiftSign=int(negative),volume=t.w[volume],full=t.w[full],oddSigns=[t.w[a][1]for a in signed],
              admitted=clean)
 return stats

def panel(c,name):
 t=Test(c);H=list(map(t.word,c.H));old=reduce(t.times,H)
 probe=[1,2,8,16]
 columns=[[]for _ in probe]
 exposed=[];edge=[];vol=[]
 V=c.shifts([])
 assert V==[0,55,86,105,231,239]
 for v in V:
  for sign in (0,1):
   S=t.word(v,sign)
   lifts=[t.times(x,S)for x in H]
   out=reduce(t.times,lifts)
   delta=t.times(out,t.inv(old))
   assert t.w[delta]==(v,sign)
   vol.append(t.sign(delta))
   edge.append(t.sign(t.times(*lifts[:2])))
   for j,q in enumerate(probe):
    columns[j].append(t.comm(delta,t.word(q)))
   exposed.append(t.comm(delta,t.word(97)))
   assert t.bits[exposed[-1]]==c.B(v,97)
 for key,K in zip(['one','two','eight','sixteen','orientation','oldedge','late'],columns+[vol,edge,exposed]):
  t.lines.append('read '+key+' = '+show(K))
  t.expected[key]=[t.bits[k]for k in K]
 assert len(set(t.expected['oldedge']))==1
 assert len(set(zip(*(t.expected[k]for k in ['one','two','eight','sixteen']))))==6
 t.lines += [
 'refute derive([oldedge],late)',
 'refute derive([one,two,eight,sixteen],orientation)',
 'refute derive([one,two,eight],sixteen)',
 'prove derive([one,two,eight,sixteen],late)',
 'prove force(one,1,late,1)',
 'refute force(oldedge,'+str(t.expected['oldedge'][0])+',orientation,1)']
 return dict(t.run(name),replies=t.expected['late'])

def replay():
 c=Chart(6);d=Chart(8);e=Chart(10)
 M={}
 def check(c,v,Z,name,clean=True,negative=False):
  assert (v in c.shifts(Z))==clean
  M[name]=trial(c,v,Z,name,clean,negative)
 assert c.shifts(c.extra)==[40,44]
 assert d.pre==[97,216,185]
 assert not d.shifts(d.pre) and d.pre[0]^d.pre[1]==d.pre[2]
 pairs=[d.shifts(list(q))for q in choose(d.pre,2)]
 assert pairs==[[55],[86],[239]]
 for z in c.extra:
  check(c,0,[z],'Locked',False)
  for v in c.shifts([z]):check(c,v,[z],'Six'+str(v))
 check(c,0,[],'OldSix')
 check(d,0,[],'OldEight')
 for j,S in enumerate(d.stars):
  v=d.src['H'][j]
  assert d.shifts(S)==[v]
  assert xp(S)==v
  check(d,v,S,'Star'+str(v))
 check(d,55,d.stars[0],'Tilt',negative=True)
 check(d,55,d.pre,'Triangle',False)
 check(e,55^512,[97,216,185^256],'Repair')
 # Projected repair preserves exactly 21 of 28 pair grades.
 A=d.H+d.pre;R=e.H+[97,216,185^256]
 assert sum(A[i]^A[j]!=R[i]^R[j]for i,j in choose(range(8),2))==7
 # Every triangle is pairwise satisfiable, all jointly admissible subsets are stars.
 stats={}
 for size in range(1,5):
  valid=allcases=0
  for add in choose(d.extra,size):
   if not all(d.B(u,v)for u,v in choose(add,2)):continue
   allcases+=1
   shifts=d.shifts(list(add))
   assert set(shifts)=={d.src['H'][i]for i,S in enumerate(d.stars) if set(add)<=set(S)}
   valid+=int(bool(shifts))
  stats[size]=[allcases,valid]
 assert list(stats.values())==[[10,10],[30,30],[30,20],[5,5]]
 # Probe counts. All 15 nonzero directions are actual pairwise differences.
 V=d.shifts([])
 assert set(a^b for a,b in choose(V,2))=={x for x in range(1,256)if all(not d.B(x,h)for h in d.H)}
 def adaptive(x):
  first=d.B(x,1)
  return (first,d.B(x,16))if first else (first,d.B(x,2),d.B(x,8))
 assert len(set(map(adaptive,V)))==len(V)
 M['Panel']=panel(d,'Panel')
 info=dict(examples=M,admissible=stats,pairwise=pairs,adaptive={v:adaptive(v)for v in V})
 save('evidence.json',json.dumps(info,indent=1)+'\n')
 print('Agreed common axes by number added (all hitting subsets, admissible)',stats)
 print('Called Obs46 native models',len(M),'flipped judgments',sum(v['flips']for v in M.values()))
 print('Volume grades',V,'probe codes',list(map(adaptive,V)))
if __name__=='__main__':replay()
