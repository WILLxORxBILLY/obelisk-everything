from fractions import Fraction as Q
from math import isqrt
from collections import Counter
from pathlib import Path
import sys
assert __debug__
a=Q('1.5')
S=2**36
def sr(x,up=0):
 m=isqrt((x*S*S)//1)
 assert m*m<=x*S*S<(m+1)**2
 return Q(m+up,S)
def tile(x,X,g,G):
 if g>X:return 'outside',1
 x=max(g,x); G=min(G,X)
 lo,hi=sr((x+1)*Q(2,5)),sr((X+1)*Q(2,5),1)
 if lo>=Q('.96') and hi<=Q('1.04') and g>=Q('1.4'):return 'corner',1
 T=1+Q('.336')*(a-g)
 y=Q('1.105')*lo-Q('.105')-Q('.06')*min(2*(X-g)/(1+sr(x+1)),sr(1+X,1)-1)
 assert y>0
 Q0=y*y+Q('.042')*(a-G)+Q('.007056')*(a-G)**2
 if Q0>T*T:return 'trivial',Q0-T*T
 W,w=(1+X)/2,(1+x)/2
 m=Q(1,6)
 M=[0]*5+[1]
 c=24+8*x
 for j in range(5,0,-1):
  h=c-((sr(Q(j),1)+sr((j+4)*W,1))**2 if W<=1+Q(4,j) else (1+W)*(4+2*j))
  def f(h,n):
   r=Q('.64')*h-n*Q('.48')*(X+G)-(0 if j<5 else Q('.96')*(2+X))
   t=Q('.26')*r+Q('.1036')*(h-Q('1.5')*n*G) if j<=2 else 0
   return max(Q(0),r,t,Q(0) if j==5 else h-n*((Q('1.29') if j==1 and n!=10 else Q('1.83'))*X+Q('.21')*G))/10
  F=f(h,16-j)
  if j==1:
   adj=min(10+12*w,10+4*sr(5*w)+2*w)
   F=max(F,min(f(adj,10),f(c-max(1,(1-sr(5*W,1))**2),15)))
  if j==2:
   F=max(F,min(f(c-max(Q(20,3)+4*W,8*W+Q(8,3)),14),Q(32,750)*(Q(32,3)-9*G)))
  m=max(m,(1-F/T)/j)
  if j!=5:M[j]=j*m
 U=min(m,sum((l-r)**2 for l,r in zip(M,M[1:])))
 return 'prefix' if U==m else 'abel',Q0-U*T*T
rows=[];counts=Counter()
def walk(x,X,g,G,l=0):
 k,p=tile(x,X,g,G)
 if p>0:
  rows.append(','.join(map(str,(x,X,g,G,k,(p*10**9)//1))))
  counts[k]+=1
  return
 if l>=40:raise ArithmeticError(x,X,g,G,p)
 if X-x>=G-g:
  walk(x,(x+X)/2,g,G,l+1)
  walk((x+X)/2,X,g,G,l+1)
 else:
  walk(x,X,g,(g+G)/2,l+1)
  walk(x,X,(g+G)/2,G,l+1)
walk(Q(0),Q(21,4),Q(0),a)
print(counts,min(rows,key=lambda r:int(r.split(',')[-1])))
data='xlo,xhi,glo,ghi,case,floor_1e9_or_marker\n'+'\n'.join(rows)+'\n'
if sys.argv[1:]==['--build']:Path('ledger.csv').write_text(data)
assert Path('ledger.csv').read_text()==data
