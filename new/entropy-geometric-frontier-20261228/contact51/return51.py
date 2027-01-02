"""Certified setup interval, stock return and ambiguity. No float in a decision."""
from fractions import Fraction as F
from pathlib import Path
import sys,json,os
assert __debug__
here=Path.cwd()
os.chdir('../present50')
sys.path.insert(0,str(Path.cwd()))
import walk as w
os.chdir(here)
L=F(w.anchor,w.Q);U=L+F(1,w.Q)
e=F(1,10**7)
def dist(x):return abs(x-2*round(x/2))
def box(a,b):return [str(F(int(a*10**13)-1,10**13)),str(F(int(b*10**13)+1,10**13))]
rows=[]
for t in range(7):
 a=6*7**t;mn=dist(L*a)-(U-L)*a;mx=dist(L*a)+(U-L)*a
 rho=(23*(7**t+7**(t+1))-2)*e
 if t<6:assert mn>rho
 rows.append(dict(t=t,gap=box(mn,mx),allow=str(rho)))
 print(t,round(float(mn),9),rho)
k=1+2*round((L*7**6-1)/2)
x=F(k,7**6);assert -6*e<x-U<x-L<6*e
print('seed',k,'/117649, last six errors each enclosed by',box((x-U)/6,(x-L)/6))
packing=[]
for t in range(1,23):
 def limits(h):
  return -((1-7**t*(h-6*e))//2),(7**t*(h+6*e)-1)//2
 i,j=limits(L);assert (i,j)==limits(U)
 size=max(0,j-i+1)
 packing.append(dict(t=t,first=i,last=j,count=size,bits=(max(1,size)-1).bit_length()))
 if t<=10:print('trapped',t,size)
assert packing[5]['count']==1
def fib(n):
 a,b=0,1
 for x in bin(n)[2:]:
  a,b=a*(2*b-a),a*a+b*b
  if x=='1':a,b=b,a+b
 return a
q=w.n-2
def bill(r):
 a=fib(q+2)**r
 return dict(walks=r,sites=q*r,historyBits=(a-1).bit_length(),
  mod=r*((q+1)//2)+1,flagBits=(r*((q+1)//2)).bit_length())
bills=[bill(r) for r in (1,3,6)]
print(bills)
assert 2*e*(7**8-1)<F('2.07')<6<2*e*(7**9-1)
w.Q=10**24*7**6;w.R=w.Q//1000;w.E=w.Q//10**7
h=x;tr=[]
for t in range(7):
 H=int(h*w.Q);assert F(H,w.Q)==h
 a=w.run('cut'+str(t),[H]*3,[H-2*w.Q]*3,[0],0)
 m,={row[1]for row in a['cert']}
 nxt=7*h+2-2*m
 assert a['Y']==[str(int(nxt*w.Q))]*3 and a['Z']==[str(int((nxt-2)*w.Q))]*3
 tr.append(dict(t=t,h=str(h),m=m,next=str(nxt),receipt=a))
 if t==6:
  assert h==nxt==1
  assert [u['bill']for u in a['logs']]==[w.n-1]*3
 h=nxt
from itertools import permutations
def prod(u,v):
 a,b=([sum(z)-c for c in z]for z in (u,v))
 r=tuple(2*(a[i]*b[j]-a[j]*b[i])for i,j in ((1,2),(2,0),(0,1)))
 assert sum(r)
 return r if sum(r)>0 else tuple(-x for x in r)
def mul(x,a):return tuple(x*y for y in a)
for i,j in permutations(range(3),2):
 a,b=[tuple(F(t==r)for t in range(3))for r in(i,j)]
 u=prod(mul(F(1,2),a),mul(F(1,2),b))
 z=prod(mul(F(1,2),a),mul(F(1,4),b))
 assert prod(mul(F(1,2),a),u)==prod(a,z)==a and prod(a,u)==mul(2,a)
Path('return.json').write_text(json.dumps(dict(h0=[str(L),str(U)],k=k,delta=box((x-U)/6,(x-L)/6),
  bounds=rows,packing=packing,walks=tr,Q=str(w.Q),bills=bills),separators=(',',':'))+'\n')
