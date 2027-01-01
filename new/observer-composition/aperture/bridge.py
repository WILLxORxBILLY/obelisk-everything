"""Unsigned F18 service and its induced difference coordinates."""
from itertools import product,permutations
from pathlib import Path
import json,os,subprocess,sys,tempfile,hashlib
V=range(256);r=range(16)
P=[22,41,73,134,97,146,148,104]
E=[1<<i for i in range(8)];U=[14,13,11,7]+E[4:]
def lin(L,k):
 y=0
 for i,x in enumerate(L):
  if k>>i&1:y^=x
 return y
D=[lin(P,k)for k in V]
def B(x,y):return (D[x]&y).bit_count()%2
def T(a,x):return x^(a*B(x,a))
def q(x):return (x.bit_count()+sum(B(x&(i-1),i)for i in E if x&i))&1
e,f,ep,fp=6,9,33,18
w=[lin([105,106,151,255],i)for i in r]
spec=[lin([87,143,63,138],i)for i in r]
def pack(a,b,c,d,i):return a*e^b*f^c*ep^d*fp^w[i]
code={pack(*t,i):(*t,i)for t in product(range(2),repeat=4)for i in r}
def h(i,j):return B(w[i],w[j])
def X(i,x):
 a,b,c,d,t=code[x]
 return pack(a^h(i,t)^c*q(w[i]),b,c,d,t^(i*c))
def Y(i,x):
 a,b,c,d,t=code[x]
 return pack(a,b^h(i,t)^d*q(w[i]),c,d,t^(i*d))
def Z(x):
 a,b,c,d,i=code[x]
 return pack(a^d,b^c,c,d,i)
def S(x):
 a,b,c,d,i=code[x]
 return pack(b,a,d,c,i)
def orbit(c,d,k):
 return sorted(x for x,(a,b,u,v,t)in code.items()if (u,v)==(c,d)and q(x)==k)
def check():
 assert len(code)==256 and len(set(D))==256
 assert all(q(x)==(a*c^b*d^q(w[i]))for x,(a,b,c,d,i)in code.items())
 assert all(h(i,j)==B(spec[i],spec[j])for i in r for j in r)
 assert all(all(not B(t,u^63)for u in (36,96,67,99))for t in spec)
 assert all(q(T(t,x))==q(x)for t in E+U for x in V)
 assert all(Z(Z(x))==S(S(x))==x and Z(S(x))==S(Z(x)) for x in V)
 assert all(X(i,S(x))==S(Y(i,x)) for x in V for i in r)
 assert all(q(X(i,x))==q(Y(i,x))==q(S(x))==q(x) for i in r for x in V)
 maps=set()
 for i,j in product(r,repeat=2):
  for x in V:
   assert X(i,X(j,x))==X(i^j,x) and Y(i,Y(j,x))==Y(i^j,x)
   y=X(i,Y(j,x))
   assert Y(j,X(i,x))==(Z(y) if h(i,j)else y)
  for b in (0,1):
   maps.add(bytes(X(i,Y(j,Z(x)if b else x))for x in V))
 assert len(maps)==512
 assert {x for x in V if all(m[x]==x for m in maps)}=={0,e,f,e^f}
 for c,d in [(1,0),(0,1),(1,1)]:
  for k in (0,1):
   o=orbit(c,d,k)
   assert sorted({m[o[0]]for m in maps})==o and len(o)==32
 H=[[(-1)**h(i,j)for j in r]for i in r]
 C=[[(-1)**q(w[i^j])for j in r]for i in r]
 for i,j in product(r,repeat=2):
  assert sum(H[i][t]*H[t][j]for t in r)==16*(i==j)
  assert sum(C[i][t]*H[t][j]for t in r)==4*(-1)**q(w[i])*C[i][j]
  for u in r:
   assert H[i][j^u]==(-1)**h(i,u)*H[i][j]
   assert C[i][j^u]==C[i^u][j]
   assert C[i^u][j]*(-1)**(q(w[u])^h(i,u))==(-1)**h(j,u)*C[i][j]
 for a in [e,f,e^f]:
  reps=sorted({min(x,x^a)for x in V if not B(x,a)})
  assert len(reps)==64 and sum(map(q,reps))==28
  assert len({bytes(min(m[x],m[x]^a)for x in reps)for m in maps})==16
 print('512 distinct unsigned maps. 65536 crossing identities and both modal intertwiners checked.')
 return H
def compact(seq):
 q=[]
 for i in seq:
  if q and q[-1]==i:q.pop()
  else:q.append(i)
 return q
def run(bank,ops,x):
 for i in ops:x=T(bank[i],x)
 return x
def synth(bank):
 path={a:([i],[])for i,a in enumerate(bank)};queue=list(bank)
 for x in queue:
  for i,y in enumerate(bank):
   t=T(y,x)
   if not t in path:
    base,steps=path[x];path[t]=base,steps+[i];queue.append(t)
 assert set(path)=={x for x in V if q(x)}
 t={x:l[::-1]+a+l for x,(a,l)in path.items()}
 assert all(run(bank,t[u],v)==T(u,v)for u in t for v in E)
 def best(L):return min((compact(sum([t[x]for x in p],[]))for p in permutations(L)),key=lambda x:(len(x),x))
 fields={}
 for name,v,F in [('X',e,X),('Y',f,Y)]:
  ways={0:[]}
  for i,x in enumerate(w):
   if q(x):ways[i]=best([x,x^v])
  assert len(ways)==7
  for i in r:
   if i not in ways:
    ways[i]=min((compact(ways[a]+ways[b])for a,b in product(list(ways),repeat=2)if a^b==i),key=lambda v:(len(v),v))
  fields[name]=[ways[i]for i in r]
  assert all(run(bank,ways[i],x)==F(i,x) for x in V for i in r)
 a,b=e^f,ep^fp
 fields['S']=min((best([v,v^a,v^b,v^a^b])for v in t if not B(v,a)and not B(v,b)),key=lambda v:(len(v),v))
 assert all(run(bank,fields['S'],x)==S(x)for x in V)
 fields['bank']=bank
 print('Bank',bank[0],'X,Y radii',*(max(map(len,fields[t]))for t in 'XY'),'swap',len(fields['S']))
 return fields
def native(name,data,flag):
 bank=data['bank']
 start=1 if name=='E'else 0
 vals=[bank[start]^32];assert B(bank[start],32) and code[vals[0]][2:4]==(1,0)
 vec=lambda a:'['+','.join(map(str,a))+']'
 root=['p'+str(i)for i in range(8)]
 lines=['model Axis {',' port '+vec(root),' compare = '+vec(vec(B(a,b)for a in bank)for b in bank),'}',
        't0 = produce(p'+str(start)+',p5)']
 ranges=[]
 def leg(k,turns):
  l=len(vals)-1
  for i in turns:
   lines.append(f't{len(vals)} = turn(p{i},t{len(vals)-1})')
   vals.append(T(bank[i],vals[-1]))
  ranges.append([k,l,len(vals)-1])
 u,v={'Cross':(1,2),'Silent':(1,1),'Split':(1,2)}[flag]
 x,y,s=data['X'][u],data['Y'][v],data['S']
 forward=[x,y,x,y if flag!='Split' else data['Y'][1]]
 for tag,ops in zip('XYXY',forward):leg(tag,ops)
 end=len(vals)-1
 for tag,ops in zip('YXYX',forward[::-1]):leg(tag+'*',ops[::-1])
 assert vals[0]==vals[-1]
 leg('exchange',s)
 assert vals[-1]==S(vals[0])
 leg('reverse',s[::-1])
 assert vals[0]==vals[-1]
 lines+=['case path = '+vec('t'+str(i)for i in range(len(vals)))]
 expected={}
 for i,t in enumerate(bank):
  lines.append('read row'+str(i)+' = compare(p'+str(i)+',path)')
  expected['row'+str(i)]=[B(t,x) for x in vals]
 flip=B(16,vals[0])^B(16,vals[end])
 good=int(vals[end]==(Z(vals[0]) if h(u,v)else vals[0]))
 assert good and flip==h(u,v)
 if flag=='Split':
  assert sum(Y(1,x)!=Y(2,x) for x in orbit(1,0,1))==16
 lines+=['read output = [other(compare([p4],[t0]),compare([p4],[t'+str(end)+']))]','read yes = [1]',('prove' if flip else 'refute')+' force(yes,1,output,1)']
 expected['output']=[flip]
 raw=''.join(i+'\n'for i in lines)
 file=Path('runs/'+name+flag+'.obl')
 if '--record'in sys.argv:file.write_text(raw)
 assert raw==file.read_text()
 with tempfile.TemporaryDirectory()as tmp:
  for rev in (0,1):
   content=raw if not rev else raw.replace('prove' if flip else 'refute','refute'if flip else 'prove')
   p=Path(tmp)/'run.obl';p.write_text(content)
   cp=subprocess.run([os.environ['B'],'run',p],capture_output=True)
   assert cp.returncode==rev*2,(cp.stderr[:500],cp.stdout[:500])
   o=json.loads(cp.stdout)['payload']
   assert o['input']['source_sha256']==hashlib.sha256(content.encode()).hexdigest()
   res=o['result']
   for t,b in expected.items():assert res['values'][t]==b,(t,str(res['values'][t])[:95],str(b)[:95])
   assert len(res['judgments'])==1 and res['judgments'][0]['satisfied']==(not rev)
 print(file,len(vals)-1,'turns, endpoint',vals[end],'flip',flip,'full match',good)
 return dict(path=vals,steps=ranges,read=flip,match=good)
if __name__=='__main__':
 data=dict(H=check(),coord=spec,W=w,code=[code[x]for x in V])
 Path('runs').mkdir(exist_ok=True)
 for k,b in zip('EU',[E,U]):
  d=data[k]=synth(b)
  d['runs']={s:native(k,d,s)for s in ('Cross','Silent','Split')}
 Path('results.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
