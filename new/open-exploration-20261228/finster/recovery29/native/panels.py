"""Exact anchor closure, compressed coordinates, and independent scalar rigidity."""
from itertools import combinations as C, product
from pathlib import Path
from collections import Counter
import sys
assert __debug__
N=set(range(16))
D=[tuple((-1)**((i>>j)&1)for j in range(4))+((-1)**i.bit_count(),)for i in range(16)]
W=[tuple(2*z*int(i==j)for i in range(5))for z in [1,-1]for j in range(5)]
def edges(V):
 return {(i,j)for i,j in C(range(len(V)),2) if sum((x-y)**2 for x,y in zip(V[i],V[j]))==8}
def pair(i,j):return min(i,j),max(i,j)
def clique(A):return set(C(sorted(A),2))
def link(i,S):return {pair(i,j)for j in S}
ED=edges(D)
A={0,1,2,4,8}
B={0,1,3,5,9}
K=A|B
P=clique(A)|clique(B)
def options(i,J,Q):
 return [S for S in C(sorted(J),4)if link(i,S)<=ED and len(clique(S)&Q)>=5]
assert len(ED)==80 and len(P)==19 and P<=ED and all(not options(i,K,P)for i in N-K)
assert ED&clique(K)-P=={(2,3),(4,5),(8,9)}
P.add((2,3))
targets=(6,7,10,11)
F={i:options(i,K,P)for i in sorted(N-K)}
assert tuple(i for i in F if F[i])==targets
for i in targets:assert F[i]==[(i%2,2,3,(4 if i<10 else 8)+b)for b in (0,1)]
def schedule(bits):
 J=K|{i for i,b in zip(targets,bits) if b!=2}
 Q=P|{e for i,b in zip(targets,bits) if b!=2 for e in link(i,F[i][b])}
 T={i:options(i,J,Q)for i in sorted(N-J)}
 if all(T.values()):
  return Q|{e for i in T for e in link(i,T[i][0])}
def gate(bits):
 return any(x!=y and x!=2 and y!=2 for x in bits[::2] for y in bits[1::2])
def tripanel(E,seed,n):
 J=set(seed)
 R=clique(J)
 rows=[]
 while len(J)<n:
  choices=[(i,T)for i in sorted(set(range(n))-J)for T in C(sorted(J),3)if link(i,T)<=E and clique(T)<=E]
  assert choices
  i,T=choices[0]
  J.add(i)
  R.update(link(i,T))
  rows.append((i,T))
 return R,rows
def scalar(V,E):
 n=len(V)
 def row(i,j):
  return [(V[i][a]-V[j][a])*((k==i)-(k==j))for k in range(n)for a in range(5)]
 p=101
 assert all(p%k for k in range(2,11))
 basis={}
 accepted=[]
 for e in E:
  q=row(*e)
  for a,t in basis.items():
   u=q[a]
   q=[(x-u*y)%p for x,y in zip(q,t)]
  if not any(q):continue
  a=next(a for a,x in enumerate(q)if x)
  basis[a]=[x*pow(q[a],-1,p)%p for x in q]
  accepted.append(e)
 return accepted
def main():
 census=Counter()
 for bits in product(range(3),repeat=4):
  R=schedule(bits)
  assert bool(R)==gate(bits)
  if R:
   assert len(R)==52 and R<=ED
   census[4-bits.count(2)]+=1
 print('81 partial schedules, feasible by first round size',sorted(census.items()))
 assert census=={2:8,3:24,4:14}
 lines=[]
 for V,R,seed in [(W,{e for e in edges(W)if e[0]<5},set(range(5))),(D,schedule((0,0,0,1)),A)]:
  n=len(V)
  m=5*n-15
  assert len(R)==(30 if n==10 else 52)
  G,rows=tripanel(R,seed,n)
  assert len(G)==3*n-5 and G<=R
  # Recalculate all previous diamond witnesses and the fixed seeds.
  J=set(seed) if n==10 else set(K)
  assert (clique(J)if n==10 else P)<=R
  for layer in ([range(5,10)] if n==10 else [targets,(12,13,14,15)]):
   for i in layer:
    assert any(link(i,T)<=R and len(clique(T)&R)>=5 for T in C(sorted(J),4))
   J.update(layer)
  H=scalar(V,sorted(R)+sorted(edges(V)-R))
  assert len(H)==m and set(H[:len(R)])==R
  print('n =',n,'triangles',len(G),'diamonds',len(R),'basis',len(H),'extra',H[len(R):])
  lines += ['%d sites'%n,'seed '+' '.join(map(str,sorted(seed)))]
  lines += ['attach %d to %d %d %d'%(i,*T) for i,T in rows]
  for name,E in [('diamond additions',R-G),('basis additions',set(H)-R)]:
   lines+=[name+' '+' '.join('%d,%d'%e for e in sorted(E))]
 text='\n'.join(lines)+'\n'
 if '--write' in sys.argv:Path('ledger.txt').write_text(text)
 assert Path('ledger.txt').read_text()==text
if __name__=='__main__':main()
