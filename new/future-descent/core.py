"""All arithmetic uses exact integers. Python 3.12+. Each lane is one of the 27 complete futures."""
from itertools import product, combinations, permutations
from pathlib import Path
from collections import Counter
from functools import cache
import json
assert __debug__
def save(p,v): Path(p).write_text(json.dumps(v,sort_keys=True,separators=(',',':'))+'\n')
def shift(x):return x[1:]+x[:1]
def orbit(x):
 t=[x]
 while shift(t[-1])!=x:t.append(shift(t[-1]))
 return t
def turn(x,y):return tuple((-a-b)%3 for a,b in zip(x,y))
def string(x):return ''.join('ABC'[i] for i in x)
old=orbit(tuple(map(int,'001011212202')))
H=sorted({turn(x,y) for x in old for y in old})
def cycles(h):
 c=[]
 for x in h:
  if all(x not in t for t in c):c.append(orbit(x))
 return c
L=old+orbit(H[0])+orbit((0,1,2)*4)
assert set(L)==set(H) and len(H)==27
W=json.loads(Path('witness.json').read_text())
ten={x:tuple(((v>>(2*i))&3)-1 for v in W['base'])for i,x in enumerate(L)}
four={x:x[:4] for x in H}
def moves(word):return [tuple(map(int,s))for s in word]
p10=moves(W['word'])
p4=moves('01 10 12 21 23 32'.split())
p6=moves('02 13 15 20 51 41 13 21 12 32 23 43 03 30 50 05 45 54'.split())
def run(state,path):
 v=list(state);states=[state];hits=[]
 for i,j in path:
  assert i!=j
  hits.append(int(v[i]!=v[j]))
  v[j]=(-v[i]-v[j])%3
  states.append(tuple(v))
 return states,hits
def span(F):
 S=[0]
 for x in F:
  if x not in S:S.extend([x^y for y in S])
 return S
def pack(row):return sum((a+1)<<(i*2)for i,a in enumerate(row))
def nz(x,n):
 m=(4**n-1)//3
 return (x|x>>1)&m==m
def rank(F):
 piv={}
 for x in F:
  while x:
   k=x.bit_length()
   if k not in piv:piv[k]=x;break
   x^=piv[k]
 return len(piv)
def audit_rank():
 V=[pack(t) for t in zip(*H)]
 A=span(V)
 B=[x for x in A if nz(x,len(H))]
 assert len(A)==256 and sorted(B)==sorted(V)
 assert all((V[i]^V[j] in B)==(i!=j and (i-j)%4==0)for i in range(12)for j in range(12))
 assert rank([V[i]^V[(i+4)%12]for i in range(12)])==8
 assert rank([pack(t) for t in zip(*(ten[x] for x in H))])==10
 print('binary span 256 / nowhere zero 12 / four disjoint triangles / shift^4 - I rank 8')
def prior():
 good=[];attained=[]
 for v in product(range(3),repeat=6):
  x=[];h=True;u=v
  for _ in range(12):
   x.append(u[0]);s,b=run(u,p6);u=s[-1];h=h and all(b)
  assert u==v
  if tuple(x) in H:
   attained.append(tuple(x))
   if h:good.append(tuple(x))
 assert sorted(attained)==H and sorted(good)==sorted(old)
 print('prior word 729 preparations / 27 match / 12 all positive')
def check():
 assert {x[:3]for x in H}==set(product(range(3),repeat=3))
 assert all(shift(x) in H and x[3]==(x[0]-x[1]+x[2]-1)%3 and x[4]==(x[0]+1)%3 for x in H)
 assert [len(o)for o in cycles(H)]==[12,12,3]
 assert {turn(x,y)for x in H for y in H}==set(H)
 assert all(turn(shift(x),shift(y))==shift(turn(x,y))for x in H for y in H)
 assert all(turn(four[x],four[y])==four[turn(x,y)]for x in H for y in H)
 bad=sum(turn(ten[x],ten[y])!=ten[turn(x,y)]for x in H for y in H)
 print('H',len(H),'ten-role direct turn mismatches',bad,'/ 729')
 for d,path in [(four,p4),(ten,p10)]:
  hits=[]
  for x in H:
   s,h=run(d[x],path)
   assert s[-1]==d[shift(x)] and d[x][0]==x[0] and min(d[x])>=0
   assert run(s[-1],path[::-1])[0][-1]==d[x]
   hits.append(h)
  print(len(path),'turns, per-address hits',sorted(Counter(map(sum,zip(*hits))).items()))
  if d==ten:assert sum(map(sum,hits))==2700
 prior()
 audit_rank()
 # Mixed rectangles. Independent histories contribute zero.
 rect=[]
 for x,y in product(H,repeat=2):
  rect.append([pack(turn(a,b)[:3]) for a,b in [(x,y),(x,H[0]),(H[0],y),(H[0],H[0])]])
 def extract(j):
  return sum((((a^b^c^d)>>(2*j))&3)<<(2*i) for i,(a,b,c,d) in enumerate(rect))
 assert rank(map(extract,range(3)))==3
 mutants=[]
 for i,j in p10[:1]:
  for ab in permutations(range(10),2):
   if ab!=(i,j):
    mutants.append(sum(run(ten[x],[ab]+p10[1:])[0][-1]!=ten[shift(x)]for x in H))
 assert min(mutants)>0
 print('mixed rank 3 / 89 wrong first instructions all detected')
 data=dict(labels=[string(x)for x in H],old=[H.index(x)for x in old],orbits=[[H.index(x)for x in t]for t in cycles(H)],
   turn=[[H.index(turn(x,y))for y in H]for x in H],p4=p4,p10=p10,four=[four[x]for x in H],ten=[ten[x]for x in H],mismatches=bad)
 save('evidence/hull.json',data)
if __name__=='__main__':check()
