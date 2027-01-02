"""Signed evaluator. Every gate uses integer or rational comparison."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json
assert __debug__
def store(f,s):Path(f+'.json').write_text(json.dumps(s,separators=(',',':'),default=str)+'\n')
def K(u,v):
 x,y=([sum(t)-a for a in t] for t in (u,v))
 return tuple(2*(x[i]*y[j]-x[j]*y[i])for i,j in [(1,2),(2,0),(0,1)])
def r(u):
 a,b,c=u
 return a*a+b*b+c*c-a*b-b*c-c*a
def scale(a,u):return tuple(a*x for x in u)
def cap(u):return 0<sum(u) and sum(u)**2<=r(u)<=1
def rot(u):return u[1:]+u[:1]
P=(F(1),F(0),F(0));Y=rot(rot(P));Q=tuple(F(j,21)for j in (20,5,-4))
B=K(P,Q);b=F(8,21)
S=[None]*6
S[0]=B;S[2]=rot(B);S[4]=rot(S[2])
for i in range(1,6,2):S[i]=K(S[(i+1)%6],S[i-1])
g=F(1024,49)
ratio=[F(108,7),F(112,27)]
assert all(F(4)<t<16 for t in ratio)
def phase(i,j):return (i-1)%6 if (i-j)%6==2 else -1
for i,j in product(range(6),repeat=2):
 z=K(S[i],S[j]);p=phase(i,j)
 if p<0:assert sum(z)<=0 or sum(z)**2>r(z)
 else:
  assert z==scale(g**(i%2),S[p])
  assert r(z)==ratio[i%2]*r(S[i])*r(S[j])
def init():
 rows=[];D={}
 def gate(k,l,h):
  w=K(D[l],D[h]);assert cap(w) and 64*r(w)>1
  rows.append([k,l,h,w,r(w)]);D[k]=w
 for k in ('P','Q'):
  u=P if k=='P' else Q
  for i in range(3):D[k+str(i)]=u;u=rot(u)
 for i in '012':
  gate('B'+i,'P'+i,'Q'+i);gate('p'+i,'P'+i,'B'+i)
  gate('q'+i,'B'+i,'Q'+i);gate('pp'+i,'p'+i,'B'+i)
 even={}
 for i in '012':
  j=str((int(i)+2)%3)
  gate('D'+i,'p'+i,'q'+i);gate('H'+i,'D'+i,'P'+j)
  gate('x'+i,'Q'+i,'H'+i);gate('y'+i,'p'+i,'H'+i)
  gate('J'+i,'x'+i,'pp'+j);gate('L'+i,'y'+i,'pp'+j)
  gate('top'+i,'Q'+i,'J'+i);gate('mid'+i,'p'+i,'J'+i);gate('low'+i,'p'+i,'L'+i)
  e=[D[k+i]for k in ('top','mid','low')]
  assert e==[scale(2**(8-a)*b**6,S[2*int(i)]) for a in range(3)]
  even[2*int(i)]=e
 assert len(rows)==39
 return even,rows
def packet(U):
 assert all(t==scale(F(1,2**i),U[0])for i,t in enumerate(U))
 assert F(1,4)<r(U[0])<=1 and all(cap(t)and r(t)>F(1,64)for t in U)
def compose(u,v):
 packet(u);packet(v);rows=[];z={}
 def ask(k):
  i=k//2;j=k-i;w=K(u[i],v[j]);ok=cap(w)
  if ok:
   assert r(w)>F(1,64)
   z[k]=w
  rows.append([i,j,w,sum(w),r(w),int(ok)])
  return ok
 if not ask(2):return None,rows
 if not ask(1):assert ask(3) and ask(4)
 elif not ask(0):assert ask(3)
 out=[z[k]for k in sorted(z)]
 assert len(out)==3
 packet(out)
 return out,rows
def stock():
 even,rows=init();six=[None]*6
 for i,u in even.items():six[i]=u
 new=[]
 for i in range(1,6,2):
  six[i],t=compose(six[(i+1)%6],six[i-1]);new.append(t)
 return six,rows,new
def step(i,x,j,y):
 p=phase(i,j)
 if p<0:return -1,None,-1
 w=ratio[i%2]*x*y
 s=0 if w<=1 else 1 if w<=4 else 2
 assert F(1,4)<w/4**s<=1
 return p,w/4**s,s
def main():
 six,start,new=stock()
 print('Even seed products, minimum r²',len(start),min(v[-1]for v in start))
 print('Odd seed attempts, successes',sum(map(len,new)),sum(v[-1] for t in new for v in t))
 stages=[];mask=set()
 for t in range(6):
  trials=[];nxt=[None]*6
  for i,j in product(range(6),repeat=2):
   o,rows=compose(six[i],six[j]);p,w,s=step(i,r(six[i][0]),j,r(six[j][0]))
   assert (o is None)==(p<0)
   if o:
    assert r(o[0])==w and o[0]==scale(sum(o[0])/sum(S[p]),S[p])
    nxt[p]=o
   trials.append([i,j,p,s,rows]);mask.add(s)
  stages.append(dict(packets=six,trials=trials))
  six=nxt
 assert mask=={-1,0,1,2}
 store('stock',dict(raw=[P,Q,Y],S=S,start=start,odd=new,stages=stages))
 print('36 ordered pairs × six renewed stocks. Branches',sorted(mask))
 for shift in (2,1):
  u=scale(b**shift,B);v=rot(u);w=rot(v)
  h=g*b**(3*shift)
  assert K(K(u,w),K(w,v))==scale(h,w)
  print('Scalar start b^'+str(shift),'two-round gain',h,'r²',r(u))
  assert (h<1)==(shift==2)
 for i in (0,1):
  print('Parity',i,'observed starts',sorted({z['trials'][6*i+(i-2)%6][3]for z in stages}))
 E=[None]*6
 for i,s in zip([0,2,4],[F(21609,65536),b,b]):E[i]=scale(s,S[i])
 for i in range(1,6,2):E[i]=K(E[(i+1)%6],E[i-1])
 for i,j in product(range(6),repeat=2):
  z=K(E[i],E[j]);p=phase(i,j)
  if p<0:assert not cap(z)
  else:assert z==E[p] and cap(z) and 16*r(z)>1
 print('Exceptional even-denominator control all 36')
if __name__=='__main__':main()
