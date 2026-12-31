"""Independent six-bin lift, protected pilots and adversarial paths."""
import itertools,json
from pathlib import Path
from sympy import Matrix, eye, zeros, ones
E=list(itertools.combinations(range(5),2))
J=[0,1,2,5,6,10,11,12,15,16]
P=[0,0,0,0,1,1,0,0,-1,0]
Q=[1,-1,0,0,0,0,0,0,0,0]
H=[1,-2,2,1,-1,2,-2,1,2,-1]
A=zeros(5)
for a in range(4):A[a,a+1]=A[a+1,a]=1
D=zeros(6,5)
for i in range(5):D[i,i]=1;D[i+1,i]=-1
L=-D*D.T
assert L*D==D*(A-2*eye(5))
def grid(h):
 x=zeros(5)
 for (i,j),z in zip(E,h):x[i,j]=x[j,i]=int(z)
 return x
def data(m):return [[int(c) for c in r] for r in m.tolist()]
def rows(h,n=5,verify=False):
 x=grid(h); Z=D*x*D.T
 v=[];states=[]
 for t in range(n+1):
  states.append(data(x))
  if verify:
   assert Z==D*x*D.T and Z*ones(6,1)==zeros(6,1)
   assert all(sum(Z[:k,:k])==x[k-1,k-1] for k in range(1,6))
   Z=4*Z+L*Z+Z*L.T
  if t:
   assert all(x[i,i]%2==0 for i in range(5))
   v.extend(int(x[i,i]//2) for i in range(5))
  x=A*x+x*A
 return v,states
def center(x):return (int(x)+3)%7-3
R=Matrix([rows(e)[0] for e in eye(10).tolist()]).T
M=R[J,:];I=M.inv_mod(7)
tag=[int(a%7+7*(b%7)) for a,b in zip(R*Matrix(P),R*Matrix(Q))]
def typ(c):return J.index(c) if c in J else 10
def sig(c):return [tag[c]%7,tag[c]//7]
def sample(h,j):return int((R.row(j)*Matrix(h))[0])%7
def rec(v):return [center(y) for y in I*Matrix(v)]
def address(j):return 26+j%5
def packet(s,t):return 1^(s<<1)^(t<<4)^(t&1)
def encode(s,p,q):
 u=p+7*q
 t=next((i for i,j in enumerate(J) if tag[j]==u),10)
 return packet(s,t)
def trials():
 out=[]
 for n in ['normal','wrong-cut','permuted','wrong-site','shift','silent-wait','shadow','moved-tap','missing-tap','omission','double','triple','fabricated','split','preloaded','lost','no-start','equal-wrong-cut']:
  h=H[:] if n!='equal-wrong-cut' else [1]+[0]*9
  acts=[];obs=[];ok=True
  for k,j in enumerate(J):
   if n=='no-start':break
   src=j; pilot=j; dst=read=address(j);steps=1;fake=False
   if n=='permuted':src=pilot=5*(j//5)+[1,0,2][j%5]
   if n=='shift':src=pilot=j+5
   if k==0:
    if n in ('wrong-cut','equal-wrong-cut'):src=pilot=1
    if n=='wrong-site':dst=read=27
    if n=='split':src=1
    if n=='shadow':dst=read=64
    if n=='moved-tap':read=64
    if n=='missing-tap':read=0
    if n in ('omission','fabricated','preloaded'):steps=0
    if n=='double':steps=2
    if n=='triple':steps=3
    if n in ('fabricated','preloaded'):fake=True
   s=sample(h,src);p,q=sig(pilot);u=encode(s,p,q)
   returned=steps%2 and dst==read or fake
   named=dst if dst<64 else 26
   z=(1+16*named if returned else 0);v=u if returned else 0
   obs.append([z,v])
   ok=ok and z==1+16*address(j) and v>>4==k and ((v>>1)&7)<7
   acts.append([j,src,pilot,dst,read,steps,s,p,q,u,z,v])
  ok=bool(ok and len(acts)==10)
  raw=[(a[1]>>1)&7 for a in obs]
  out.append(dict(name=n,h=h,acts=acts,obs=obs,accepted=ok,decoded=rec(raw) if ok else None,
                  bare=rec(raw) if len(raw)==10 else None,final=[] if n=='lost' else obs))
 return out
def check():
 assert M.det()==-12 and M*I%7==eye(10)
 assert all(tag.count(tag[j])==1 and tag[j] for j in J)
 assert all(encode(s,*sig(j))==packet(s,typ(j)) for j in range(25) for s in range(7))
 misses=[];swaps=[]
 for k,target in enumerate(J):
  d=[center(x) for x in I[:,k]]
  assert (M*Matrix(d))%7==eye(10)[:,k]
  misses.append(d)
  for j in range(25):
   if j==target:continue
   a=next(i for i in range(10) if (R[j,i]-R[target,i])%7)
   w=eye(10)[:,a];c=M*w;c[k]=(R.row(j)*w)[0]
   assert rec(c)!=list(w) and tag[j]!=tag[target]
   swaps.append([k,j,a])
 assert len(swaps)==240
 W=[]
 for perm in itertools.permutations(range(3)):
  S=R[[5*(j//5)+perm[j%5] for j in J],:]
  W.append(S)
  assert int(S.det())%7
 assert len({tuple(x) for x in W})==6 and len({tuple(x*Matrix(P)%7) for x in W})==6
 b=next(d for d in Matrix([P,Q]).nullspace() if (d.T*Matrix(H))[0]%7)
 a=(R[0,:]+b.T)%7
 assert (a*Matrix(P))[0]%7==tag[0]%7 and (a*Matrix(Q))[0]%7==tag[0]//7
 assert (a*Matrix(H))[0]%7!=sample(H,0)
 rr=Matrix([rows(e,20)[0] for e in eye(10).tolist()]).T
 late=next((j,k) for j in range(25,100) for k in J if
           (rr.row(j)*Matrix(P))[0]%7==tag[k]%7 and (rr.row(j)*Matrix(Q))[0]%7==tag[k]//7)
 for h in [H,P,Q]+eye(10).tolist():
  t,_=rows(h,5,True)
  assert t==list(R*Matrix(h)) and rec([t[i]%7 for i in J])==h
  assert min(13*ones(6)+D*grid(h)*D.T)>0
 v,states=rows(H)
 X=trials();d={e['name']:e for e in X}
 for n in ['shadow','fabricated','preloaded','silent-wait','triple','lost']:
  assert d[n]['obs']==X[0]['obs']
 for n in ['wrong-cut','permuted','wrong-site','shift','double','omission','missing-tap','moved-tap','equal-wrong-cut','no-start']:
  assert not d[n]['accepted']
 assert d['split']['accepted'] and d['split']['decoded']!=H
 assert d['equal-wrong-cut']['bare']==d['equal-wrong-cut']['h']
 gram=Matrix.hstack(*[(D*grid(e)*D.T).reshape(36,1) for e in eye(10).tolist()])
 G=M.inv().T*gram.T*gram*M.inv()
 assert G.det()>0
 print('240 substitutions, 10 erasures, 6 stationary wirings, two pilots, 18 causal worlds verified.')
 print('Signatures',tag,'late collision',late,'mixture',list(a),'raw', [v[j] for j in J])
 Path('data.json').write_text(json.dumps(dict(H=H,P=P,Q=Q,J=J,R=data(R),I=data(I),tag=tag,
   raw=v,states=states,swaps=swaps,misses=misses,trials=X,late=late,mix=list(map(int,a)),
   G=[[str(c) for c in row] for row in G.tolist()]),indent=1)+'\n')
if __name__=='__main__':check()
