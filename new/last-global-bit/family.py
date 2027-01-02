"""Bitset checks without enumerating the powerset of the cube."""
from acquire import *
def run_one(d):
 n=1<<d;V=range(n);c=(1<<n)-1;par=lambda x:x.bit_count()%2
 A=[sum(1<<(j^(1<<i))for i in range(d))for j in V]
 M=[n-1-(1<<i) for i in range(d)]
 L=[sum(1<<j for j in V if par(j&a)==b)for a in M for b in (0,1)]
 assert len(set(L))==2*d and c not in L
 row=lambda a:reduce(int.__xor__,(t for j,t in enumerate(A)if a>>j&1),0)
 R=list(map(row,L))
 assert all(par(x&y)==0 for x in L for y in R)
 assert all(reduce(int.__xor__,(x for x,y in zip(L,R) if y>>j&1),0)==c for j in V)
 assert all(sum(y>>j&1 for y in R)==d for j in V)
 if d==3:
  assert A==[load()[0]['rows'][x]for x in E]
  assert sorted(L)==json.loads((data/'layers.json').read_text())['six']
 # Native output as a check for d=3. Larger dimensions are exact external controls.
 return dict(d=d,n=n,actors=len(L),hotPerPort=d,normalMasks=M)
def character(d):
 # At equality only affine hyperplane normals are possible. Test all S_d level unions of size <=d.
 from math import comb
 normals=[]
 for mask in range(1,1<<d):
  if sum(comb(d,w) for w in range(1,d+1) if mask>>(w-1)&1)>d:continue
  U=[v for v in range(1,1<<d) if mask>>(v.bit_count()-1)&1]
  if all(sum((u&v).bit_count()%2==0 for u in U)%2 for v in range(1<<d)):normals.append(U)
 assert normals==[sorted((1<<d)-1-(1<<i)for i in range(d))]
if __name__=='__main__':
 out=[]
 for d in [3,5,7,9,11]:
  t=run_one(d);character(d);print('dimension',d,'ports',t['n'],'replacement',t['actors']);out.append(t)
 save('family',out)
