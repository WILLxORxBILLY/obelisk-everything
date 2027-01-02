"""Find minimal exclusive banks and execute cap-driven circuits. No floating decisions."""
from fractions import Fraction as F
from pathlib import Path
from itertools import product,permutations,combinations
from collections import Counter
import json,runpy
assert __debug__
K=runpy.run_path('../floor48/rail.py')
q=runpy.run_path('../floor48/charge.py')
B,M,J,turn=[q[k]for k in ('B','M','J','turn')]
def eta(x,y):
 return ((x&y).bit_count()+sum((y&j&((1<<i)-1)).bit_count()for i,j in enumerate(J)if x>>i&1))%2
lines=set()
for a,b in product(M,repeat=2):
 if B(a,b):
  c=a^b;lines.add(tuple(sorted((a,b,c))))
  assert c in M and eta(a,b)==eta(b,c)==eta(c,a)!=eta(b,a)
assert len(lines)==1120
def hit(i,j):return (i-j)%3==2
assert all(hit(i,j)==(B(i+1,j+1)and not eta(i+1,j+1))for i,j in product(range(3),repeat=2))
codes=list(permutations(range(3),2))+[(i,i)for i in range(3)]
inputs=list(product(range(2),repeat=2))
def solve(m,k):
 choices={}
 for i,j in product(range(9),repeat=2):
  if m==12 and j<6:continue
  cells={}
  for t,(a,b) in enumerate(inputs):
   l,r=codes[i][a],codes[j][b]
   if hit(l,r):cells[t]=(l-1)%3
  if cells and all(codes[k][m>>t&1]==c for t,c in cells.items()):
   choices.setdefault(tuple(cells),[i,j])
 for n in range(1,5):
  for L in combinations(choices,n):
   if sorted(sum(L,()))==list(range(4)):return [choices[x]for x in L]
 raise ValueError
menu=[[solve(m,k) for k in range(6)]for m in range(16)]
print('16 truth columns, exclusive minima',*[len(v[0]) for v in menu])
for m,z in enumerate(menu):
 assert len(set(map(len,z)))==1
 assert len(z[0])==(1 if m in [0,15]else 4 if m in [6,9]else 2 if m in[3,5,10,12]else 3)
allthree={}
for x,y,z in permutations(M,3):
 if z!=1:continue
 c,h,t=B(x,y),B(x,z),B(y,z);w=turn(x,y)
 if w==z:continue
 assert B(w,z)==t^(c&h) and turn(x,w)==y
 allthree.setdefault((c,h,t),(x,y,z,w))
 if len(allthree)==8:break
assert len(allthree)==8
# Outward dyadics in squared radius. Fixed sweeps of log loss -ln(.997).
R=1<<160;decay=F(997,1000)**2
def mul(a,b,t):
 u,v=t.numerator,t.denominator*R
 return a[0]*b[0]*u//v,-(-a[1]*b[1]*u//v)
def trace(start,program,detail=False):
 bits=start[:];hist=[];pulse=[];count=0
 def C():return [[c]for c in range(3)]+[[code[z]]for z in bits for code in codes[:6]]
 stock=[(c[0],(R*16//21,-(-R*16//21)))for c in C()]
 for no,ops in enumerate(program):
  if ops is None:ops=[(12,i,i)for i in range(len(bits))] # x
  work=[[(o+1 if o<2 else 0,(o-1)%3)] for o in range(3)]
  def slot(i,k):return i*6+k+3 if k<6 else k-6
  for m,x,y in ops:
   for cols in menu[m]:work.append([(slot(x,i),slot(y,j))for i,j in cols])
  assert len(work)==3+6*len(ops)
  out=[None]*len(work);prior=[False]*len(work);fired=[]
  for tau in range(1,300):
   def age(c):
    i,p=c;z=mul(p,(R,R),decay);assert z[0]*64>R
    return i,z
   stock=list(map(age,stock));out=[age(y)if y else None for y in out]
   n=over=bad=0
   for k,L in enumerate(work):
    if out[k]:continue
    for ix,(a,b)in enumerate(L):
     n+=1;count+=1
     (i,u),(j,v)=stock[a],stock[b]
     if not hit(i,j):bad+=1;continue
     gain=[F(199,200),F(201,200),F(1)][count%3]
     z=mul(u,v,K['ratio'][no%2]*gain**2)
     if z[0]>R:over+=1;prior[k]=True;continue
     assert z[1]<=R and z[0]*64>R and prior[k] and out[k] is None
     out[k]=((i-1)%3,z);fired.append([tau,k,ix,a,b,i,j,(i-1)%3,*map(str,z)])
   if detail:
    allcells=stock+[y for y in out if y]
    pulse.append([no,tau,n,bad,over,n-bad-over,sum(bool(y)for y in out),str(min(y[1][0]for y in allcells)),str(max(y[1][1]for y in allcells))])
   if all(out):break
  assert all(out)
  bits=[(m>>(2*bits[x]+bits[y]))&1 for m,x,y in ops]
  assert [[j] for j,v in out]==C()
  stock=out
  hist.append(dict(bits=bits,sweeps=tau,fired=fired if detail else []))
 return dict(start=start,history=hist,pulse=pulse,attempts=count)
rows=[];path=None
for b in product(range(2),repeat=4):
 t=trace(list(b),[[(6,0,3),(6,1,2)],None,[(6,0,1)],None],b==(0,1,1,1))
 assert t['history'][-1]['bits']==[sum(b)%2]
 if t['pulse']:path=t
 rows.append(t['attempts'])
print('All 16 four-slide inputs pass, attempted calls',min(rows),max(rows))
actual=[]
for b,L in sorted(allthree.items()):
 t=trace(list(b),[[(12,0,0),(12,1,1),(8,0,1),(12,2,2)],None,[(12,0,0),(12,1,1),(6,2,3)],None]*2)
 assert t['history'][3]['bits']==[*b[:2],B(L[-1],L[2])] and t['history'][-1]['bits']==list(b)
 actual.append([*L,*b,B(L[-1],L[2]),t['attempts']])
print('All eight charged F18 turns and inverses pass',len(actual))
print('Traced four-slide circuit, sweeps, gates attempted',len(path['pulse']),path['attempts'])
Path('logic.json').write_text(json.dumps(dict(bank=menu,codes=codes,path=path,actual=actual,work=rows),separators=(',',':'))+'\n')
