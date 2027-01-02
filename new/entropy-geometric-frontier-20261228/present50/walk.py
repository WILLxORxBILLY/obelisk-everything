"""Actual cap-only decisions. Check normalized exponents by integers and bound all roundoff."""
from fractions import Fraction as F
from pathlib import Path
import json
assert __debug__
Q=10**24;E=Q//10**7;R=Q//1000;n=500000
boot=json.load(open('boot.json'));boxes=json.load(open('boxes.json'))
def logbounds(t):
 w=(t-1)/(t+1)
 assert 0<w<1
 a=2*sum(w**j/j for j in range(1,79,2))
 return a,a+2*w**79/(79*(1-w*w))
l,h=logbounds(8*F(boot['top'])**2);p,q=logbounds(F(2))
anchor=int(l*Q/q)
assert anchor<=l*Q/q<=h*Q/p<anchor+1
d=F(6,n)+F(27,10**7)
assert F(3,2)*(51*d+F(13,10**7))+F(1,2000)<F(2,1000)
assert (F('0.0899')*n-6)*26>(F('0.0899')+F('2.21'))*n
assert F(7,500)+F(7*12+6,10**7)<F(16,1000)
def run(key,H,L,gains,beta):
 # beta is the maximum input exponent error in units of 1/Q.
 # A walk sees at most five original leaves per step, plus its initial endpoint.
 tol=(5*n+1)*beta
 assert max(abs(x-y-2*Q)+2*beta for x,y in zip(H,L))<=12*E
 count=writes=0
 lo,hi=10*Q,-10*Q
 def K(a,b,tangent=False,shift=0):
  nonlocal count,writes,lo,hi
  z=a+b+shift*Q+gains[count%len(gains)]*E;count+=1
  limit=(3-int(tangent))*Q
  if z>limit:
   assert z-tol>limit
   return None
  assert z+tol<=limit and z-tol>limit-6*Q
  writes+=1
  lo=min(lo,z-limit);hi=max(hi,z-limit)
  return z
 edges=[(0,1),(0,2),(1,2)];inc=[];bas=[];drive=None
 cache={}
 def side(i,j,k):
  if (i,j,k) not in cache:
   cache[i,j,k]=K((H if k<1 else L)[i],(H if k<2 else L)[j],True)
  return cache[i,j,k]
 for ix,(i,j) in enumerate(edges):
  u=side(i,j,0);b=int(u is None)
  if b:u=side(i,j,1)
  assert u is not None
  bas.append(b);inc.append([u]);x=H[i]
  for _ in range(11):
   x=K(x,u)
   if x is None:
    if drive is None:drive=ix
    break
 if drive is None and not any(bas):
  mode='synth';drive=3
  z=K(inc[0][0],inc[1][0],False,1)
  inc.append([K(z,H[1],True),K(z,L[1],True)])
  edges.append(edges[0])
 else:mode='direct' if drive is None else 'driven'
 if drive is not None:assert inc[drive][0]>9*Q//100
 log=[]
 def sample(ix,v=None):
  seq=inc[ix];i,j=edges[ix]
  start=i if v is None or i in edges[drive] else j
  if v is not None:assert start in edges[drive]
  x=H[start];u=seq[0];J=amt=0
  checks=[]
  for step in range(n):
   if v is not None:
    y=K(x,inc[drive][0])
    if y is not None:x=y;continue
   amt+=1
   y=K(x,u);r=0
   while y is None:
    r+=1
    if len(seq)<=r:
     assert ix<3 and r+bas[ix]<=2
     seq.append(side(i,j,r+bas[ix]))
     assert seq[-1] is not None
    y=K(x,seq[r])
   x=y;J+=r
   if len(checks)<12:checks.append([step,r,str(x)])
  assert v is None or amt*26>n
  out=F(2*J,amt) if v is None else (2*J-(n-amt)*v)/amt
  assert abs(out-F(u,Q))+F(tol,Q)<51*d
  log.append(dict(edge=ix,calls=amt,bill=J,estimate=str(out),first=checks))
  return out
 v=sample(drive)if drive is not None else None
 s=[(v if t==drive else sample(t,v))+2*bas[t]for t in range(3)]
 est=[max(-100,min(1970,round(1000*(sum(s)/2-s[2-i]))))for i in range(3)]
 assert all(abs(h-x*R)+beta<=2*R for h,x in zip(H,est))
 Y=[];Z=[];cert=[]
 for i in range(3):
  a,b,c=k=est[i:]+est[:i];m=(3*a+2*b+2*c+2000+59)//2000
  index,=[j for j,(u,w,_,_)in enumerate(boxes)if all(x<=y<=z for x,y,z in zip(u,k,w))]
  (index2,high,low),=[w for w in boxes[index][-1]if w[0]==m]
  cert.append([index,m,high,low])
  def tree(code):
   stack=[]
   for t in code:
    if t!='*':stack.append((t.upper(),(H if t.isupper()else L)[(ord(t.upper())-65+i)%3]));continue
    y,v=stack.pop();x,u=stack.pop()
    to,_=boot['rules'][x+y]
    z=K(u,v,to.islower(),int((x+y).islower()))
    assert z is not None
    stack.append((to,z))
   assert len(stack)==1 and stack[0][0]=='A'
   return stack[0][1]
  Y.append(tree(high));Z.append(tree(low))
 assert all(-100*R+7*beta<=y<=1970*R-7*beta and abs(y-z-2*Q)+14*beta<=12*E for y,z in zip(Y,Z))
 assert count<=8000084
 print(key,mode,count,writes,est)
 return dict(key=key,mode=mode,calls=count,writes=writes,est=est,logs=log,cert=cert,
   H=list(map(str,H)),L=list(map(str,L)),Y=list(map(str,Y)),Z=list(map(str,Z)),
   lo=str(lo),hi=str(hi),tol=tol,gains=gains)
if __name__=='__main__':
 D=[run('startup',[anchor]*3,[anchor-2*Q]*3,[0],1)]
 for key,H,g in [('negative',[-100]*3,[-1]),('overflow',[1040]*3,[1]),('mixed',[-100,-100,1970],[1,1,-1,0]),('wall',[1000,1000,80],[0]),('largest',[1970]*3,[1])]:
  D.append(run(key,[x*R for x in H],[x*R-2*Q for x in H],g,0))
 Path('walk.json').write_text(json.dumps(D,separators=(',',':'))+'\n')
