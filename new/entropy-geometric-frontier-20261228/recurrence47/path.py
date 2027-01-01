"""Exact decisions and occupation receipts for the two-gate experiment."""
import json
from fractions import Fraction as F
from pathlib import Path
from math import log,sqrt
assert __debug__
data=json.load(open("menu.json"));rows=[t for t in data['rows']if t[6]]
b,a,c,e=F(8,21),F(128,21),F(8),F(200,21)
gains=[b,a,c,e];w=F(16,21);ell=w*b*b;A=a*b*b;C=c*b*b
L=log(21/16);theta=-log(float(A))/L
def brackets(x,N=40):
 t=(x-1)/(x+1)
 s=sum(2*t**(2*i+1)/(2*i+1)for i in range(N))
 return s,s+2*t**(2*N+1)/((2*N+1)*(1-t*t))
l,h=brackets(1/A);p,q=brackets(1/w)
assert F(451043614333869,10**15)<l/q<h/p<F(451043614333870,10**15)
def gap(N):
 p,q,r,s=0,1,1,1
 while q+s<=N:
  u,v=p+r,q+s
  if C**u*A**(v-u)<1:p,q=u,v
  else:r,s=u,v
 assert q*r-p*s==1 and max(q,s)<=N<q+s
 return p,q,r,s
def words(n,k,j):return {tuple(((i+t*k)%j+k)//j for t in range(n))for i in range(j)}
def window(n):
 p,q,r,s=gap(n);u=p+r;v=q+s
 w=words(n,u,v)
 assert len(w)==n+1 and w==words(n,u+p,v+q)
 return u,v,w
horizon=[gap(i)for i in range(1,513)]
for j in [1,2,3,4,8,16,32,64,128,256,512]:
 u,v,answers=window(j)
 assert len(answers)==j+1
assert horizon[-1]==(152,337,129,286)
print('Farey neighbours',horizon[-1],'display',u,v,'words',len(answers))
def phases():
 m=h=0
 seq=[]
 for t in range(1536):
  n,j=divmod(t,3)
  x=13*n-4*h+3*j;y=3*n-h+j
  assert n==x-4*y+j
  r2=w*F(4**x,441**y)
  assert w*w*b**(2*j)<r2<b**(2*j)
  menu=[i for i,g in enumerate(gains)if g*g*r2<=1]
  assert 3 not in menu
  choice=max(menu)
  assert (j==2)==(choice>0)
  for g in gains:
   group=[row for row in rows if F(row[-1])==g]
   assert sum(1-2*row[2]for row in group)==0
  m+=1+int(choice==2)
  assert m==t+1+h+int(choice==2)
  # The 2-step lookahead is computed via the entire gain alphabet.
  if j==2:
   survive=[i for i in menu if gains[i]**2*r2>=w*w]
   assert survive==[choice]
  seq.append([x,y,choice,h,m])
  h+=int(choice==2)
 assert seq[-1][-1]==1536+h
 print('Returns, large choices, log2 scripts',len(seq),h,m)
 return seq
seq=phases()
top=[r[2]-1 for r in seq[2::3]]
assert tuple(top) in answers
for n in range(1,513):
 s=sum(top[:n])
 assert C**(2*s)*A**(2*(n-s))*w<1<C**(2*s)*A**(2*(n-s))/w
# Complete gate-level cap check on first twelve cycles, all rival scripts.
def r2(t):return sum(t)**2-3*(t[0]*t[1]+t[1]*t[2]+t[2]*t[0])
for x,y,g,_,_ in seq[:36]:
 f=F(4**x,441**y)
 for t in rows:
  mid=f*r2(list(map(F,t[4])));end=f*r2(list(map(F,t[5])))
  assert (max(mid,end)<=1)==(f*w*F(t[-1])**2<=1)
  if F(t[-1])==gains[g]:assert min(mid,end)>=ell**2 and max(mid,end)<=1
print('36 × 10 paths, all intermediate and end bounds checked')
assert e*ell>1 and (e*ell)**8>1/w and (a*a*b*ell)**8>1/w and (w/b)**8>1/w
assert A**8<w and C**8>1/w
# A pure admissible shrink and a smaller two-gain band as controls.
def alternative():
 x=y=0;out=[]
 for n in range(96):
  r2=w*F(4**x,441**y)
  assert F(1,21**2)<r2<=1
  out.append([x,y])
  x+=3;y+=int(64*r2>1)
 return out
Path('path.json').write_text(json.dumps(dict(path=seq,gaps=horizon,alternative=alternative(),thetaUnits=10**15,theta=[451043614333869,451043614333870]),separators=(',',':'))+'\n')
