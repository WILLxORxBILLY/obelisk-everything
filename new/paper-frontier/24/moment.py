"""Exact commutant calculation on Sym^4 of real qubits. No character table."""
import itertools as it, json, math
from fractions import Fraction as Q
from collections import Counter
import sympy as sy
from pathlib import Path
def typ(t):
 a=Counter(t[:4]);b=Counter(t[4:]);A=set(a)|set(b)
 odd=[x for x in A if (a[x]+b[x])%2]
 if not odd:
  return ('even',tuple(sorted((a[x],b[x]) for x in A)),len(A)==4 and xor(A)==0)
 if len(odd)!=8:return None
 L={x^t[0] for x in A}
 if any(x^y not in L for x in L for y in L):return None
 return ('flat',xor(t[:4])==0)
def xor(L):
 v=0
 for t in L:v^=t
 return v
def controls():
 from collections import defaultdict
 D=defaultdict(int)
 for size in range(1,9):
  for S in it.combinations(range(16),size):
   if xor(S) or size%2:continue
   if any(xor(a if a>>j&1 else 0 for a in S) for j in range(4)):continue
   assert size==8 and typ(S)
   D[size]+=1
 assert D[8]==30
 print('nonempty odd sets through weight eight in four bits',dict(D))
def reps():
 # even supports, ordered input/output multiplicities. Include both 4-set types.
 for S in [(0,),(0,1),(0,1,2),(0,1,2,3),(0,1,2,4)]:
  for t in it.combinations_with_replacement(S,4):
   for u in it.combinations_with_replacement(S,4):
    if set(t+u)==set(S) and typ(t+u):yield t+u
 yield tuple(range(8))
 yield (0,1,2,4,3,5,6,7)
def constraints(t,d,idx):
 a=[0]*len(idx)
 for m in range(256):
  k=typ(tuple(x^(d if m>>i&1 else 0) for i,x in enumerate(t)))
  if k:a[idx[k]]+=(-1)**((sum((x&(d&-d))>0 and ((m>>i)&1)==0 for i,x in enumerate(t)))%2)
 if typ(t):a[idx[typ(t)]]-=16
 return a
# Hadamard sends |x> to sum_{y in {x,x+d}} (-1)^(x_bit*y_bit) |y>/sqrt(2)
def run():
 controls()
 R={typ(t):t for t in reps()}
 idx={x:i for i,x in enumerate(R)}
 print('ordered monomial orbits',len(R))
 # Try Hadamard rows at orbit representatives and neighbouring entries
 B=[];proof=[]
 for t in R.values():
  for d in (1,2,4,8):
   for y in [tuple(x^(d if m>>i&1 else 0) for i,x in enumerate(t)) for m in (0,1,3)]:
    a=constraints(y,d,idx)
    if sy.Matrix(B+[a]).rank()>len(B):
     B.append(a);proof.append([y,d,a])
    if len(B)==len(R)-5:break
   if len(B)==len(R)-5:break
  if len(B)==len(R)-5:break
 print('constraints',len(B),'dimension upper',len(R)-len(B))
 assert len(R)-len(B)==5
 cols=sy.Matrix(B).rref()[1]
 det=int(sy.Matrix(B)[:,list(cols)].det())
 assert det
 print('minor',list(cols),det)
 Path('hadamard.json').write_text(json.dumps(dict(reps=list(R.values()),rows=proof,minor=list(cols),det=str(det)),separators=(',',':'))+'\n')
 d=16
 S=math.comb(d+3,4);rad=Q(3,d*(d+2));h2=Q(6,d+4)*(1-Q(1,d))
 h4=1-rad-h2
 code=(S+(d*d-1)*math.comb(d//2+1,2))//(d*d)
 print("ranks",1,135,code-1,135*14,120*15)
 assert S==1+135+50+135*14+120*15
 for tag,f in [('flat',Q(1,6)),('sphere',Q(1,16)*(1+135*Q(3,9*11))),('stabilizer',1)]:
  a=Q(f,d)-rad
  print(tag,*[str(x) for x in (rad,h2,a,h4-a-(1-f)*Q(1,2),(1-f)*Q(1,2))])
 assert Q(1,16)-rad==Q(5,96)
 # A mixed state invalidates the pure radial subtraction.
 assert Q(1,16*16)!=rad
if __name__=='__main__':run()
