from pathlib import Path
import json,collections
G=json.loads(Path('../24/delay.txt').read_text().split('graph ')[1])
w=[ord(c)-48 for c in Path('../20/trees.txt').read_text().splitlines()[2].split()[-1]]
r=1181
Y=[i for i in range(1,2048) if not (i&r).bit_count()%2]
def run(y,W):
 x=f=c=0
 for i in W:
  if (y>>i^(x&G[i]).bit_count())&1:
   f^=((x&G[i])>>(i+1)).bit_count()&1
   c^=x>>i&1
   x^=1<<i
 assert x==0
 return f,c,f^c
def rank(v):
 d={}
 for z in v:
  while z:
   k=z.bit_length()
   if k not in d:d[k]=z;break
   z^=d[k]
 return len(d)
def tree(pool,depth):
 if pool.bit_count()<=1:return pool.bit_length()-1
 if pool.bit_count()>2**depth:return None
 pairs=[]
 for i,X in enumerate(N):
  a=X&pool
  if not a or a==pool:continue
  b=pool^a
  pairs.append((max(a.bit_count(),b.bit_count()),i,a,b))
 for m,i,a,b in sorted(pairs):
  if m>2**(depth-1):break
  t=tree(a,depth-1)
  if t is not None:
   u=tree(b,depth-1)
   if u is not None:return [i,u,t]
 return None
if __name__=='__main__':
 N,D,C=([sum(b<<j for j,b in enumerate(v)) for v in bank] for bank in zip(*[list(zip(*(run(y,w[k:]+w[:k]) for y in Y))) for k in range(len(w))]))
 for V in N,D,C:print('rank, distinct, weights',rank(V),len(set(V)),sorted(set(a.bit_count() for a in V)))
 assert all(t.bit_count()==384 for t in N)
 assert list(map(rank,[N,D,C]))==[55,54,10]
 assert list(map(lambda v:len(set(v)),[N,D,C]))==[163,140,72]
 T=tree((1<<1023)-1,11)
 assert T is not None
 heights=[];calls=set()
 for j in range(1023):
  q=T;d=0
  while type(q)==list:
   calls.add(q[0])
   d+=1;q=q[1+((N[q[0]]>>j)&1)]
  assert q==j;heights.append(d)
 print('normalized depth, count',sorted(collections.Counter(heights).items()),'used',len(calls))
 basis=[]
 for i,A in enumerate(C):
  if rank([A]+[C[j] for j in basis])>len(basis):basis.append(i)
 assert len({tuple(C[t]>>j&1 for t in basis) for j in range(1023)})==1023
 print('coherent basis',basis)
 Path('tree.json').write_text(json.dumps(dict(tree=T,coherent=basis,guards=Y),separators=(',',':'))+'\n')
