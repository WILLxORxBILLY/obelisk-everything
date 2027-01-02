"""Learn 8 local tables by native queries. Synthesize an independent controlled output."""
from acquire import *
import operator
def tables():
 h=head([2,1,8,4,32,16,128,64])
 # Unit vectors with odd duals encode an arbitrary Gram pattern on three inputs.
 for i in range(3):h.append(f'case proj{i} = [p{2*i+1}]')
 qs=[];args=[]
 for g in range(8):
  xyz=[1,4+2*(g&1),16+2*((g>>1)&1)+8*(g>>2)]
  args.append(xyz)
  for i in range(8):
   v=reduce(operator.xor,[w for r,w in enumerate(xyz) if i>>r&1],0)
   h.append(f'v{g}_{i} = {term(v)}')
  for i,j,k in product(range(8),range(8),range(3)):
   qs.append(f'force(nil,0,compare(produce(v{g}_{i},v{g}_{j}),proj{k}),1)')
 bits=[int(j['satisfied']) for j in run('AskTriple',h+['prove '+q for q in qs],2)]
 assert len(qs)==len(bits)
 checks('Triple',h,list(zip(bits,qs)))
 table=[[[sum(bits[(64*g+8*i+j)*3+k]<<k for k in range(3))for j in range(8)]for i in range(8)]for g in range(8)]
 for g,i,j in product(range(8),repeat=3):
  hot=sum((g>>k)&1 for k,(a,b) in enumerate(combinations([1,2,4],2))if bool(i&a and j&b)!=bool(i&b and j&a))%2
  assert table[g][i][j]==(i^j if hot else 0)
 return h,table
def main():
 h,t=tables()
 def P(u,v):return tuple(T[x][y]for T,x,y in zip(t,u,v))
 def O(u,v):return tuple(x^y for x,y in zip(u,v))
 seeds=[(v,)*8 for v in (1,2,4)]
 goal=tuple(4*(g&1)for g in range(8))
 bank=set(seeds);sizes=[]
 while True:
  sizes.append(len(bank))
  nxt=bank|{P(u,v)for u in bank for v in bank}
  if bank==nxt:break
  bank=nxt
 assert goal not in bank
 print('Pure produce closure',sizes)
 # Exact minimum tree, not DAG. Retain one cheapest witness of each signature.
 seen={k:v for k,v in zip(seeds,'xyz')};bucket=[seeds]
 def find():
  for n in range(1,11):
   level=[]
   for m in range((n-1)//2+1):
    for u,v in product(bucket[m],bucket[n-1-m]):
     if u>=v and m==n-1-m:continue
     for op,z in [('other',O(u,v)),('produce',P(u,v))]:
      if z in seen:continue
      seen[z]=f'{op}({seen[u]},{seen[v]})'
      if z==goal:return n,seen[z]
      level.append(z)
   bucket.append(level)
 n,expr=find()
 assert n==10
 print('Least tree',n,expr)
 tests=[]
 for g in range(8):
  f=expr
  for var,k in zip('xyz',(1,2,4)):f=f.replace(var,f'v{g}_{k}')
  tests.append((True,eq(f,f'v{g}_{goal[g]}')))
 # Delete any one of the three outer summands.
  x,y,z=(f'v{g}_{k}'for k in (1,2,4))
  parts=[f'produce({x},{y})',f'produce({z},produce({x},other({x},{y})))',
         f'produce({y},other({x},other({z},produce({y},{z}))))']
  assert f==f'other({parts[0]},other({parts[1]},{parts[2]}))'
  if g==5:
   for a,b in combinations(parts,2):tests.append((False,eq(f'other({a},{b})',f)))
 checks('Mask',h,tests)
 save('synthesis',dict(tree=expr,goal=goal,cost=n,complete_levels=list(map(len,bucket)),pure_closure=sizes))
if __name__=='__main__':main()
