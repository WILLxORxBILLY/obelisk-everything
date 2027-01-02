"""Try every possible first actor under the sharp nine-source minimum."""
from births import *
def main():
 h=head(g);tests=[]
 w=json.loads((data/'witness.json').read_text())['order']
 s=w[0];assert s==255
 lead=[];paths={}
 for x in X:
  chain=[s] if s==x else [s,x] if hot(s,x) else [s,next(z for z in X if hot(s,z)and hot(x,z)),x]
  seq=w[:];expr=f'a{s}'
  for a,b in zip(chain,chain[1:]):
   d=a^b
   expr=f'turn(produce(a{a},a{b}),{expr})'
   seq=[y^d if hot(y,d)else y for y in seq]
  assert set(seq)==set(X) and seq[0]==x
  tests.append((True,eq(expr,f'a{x}')))
  seen=set();roots=[]
  for y in seq:
   if not any(y^z in seen and hot(y,z) for z in seen):roots.append(y)
   seen.add(y)
  assert roots==seq[:9]
  lead.append(x);paths[x]=chain
 checks('Transport',h,tests)
 h=['model Orders { case 255 }','read same = '+vec([0]*255),'read first = '+vec(lead),'read lastMask = '+vec(int(x==255)for x in lead)]
 checks('NoLabel',h,[(False,'covers([same],first)'),(False,'force(same,0,lastMask,1)')])
 # Primitive plane, with every possible subset of the three acts under test.
 # The exact identity condition is inclusion of every nonidentity map.
 plane=(1,2,3)
 assert hot(1,2)
 moves=[any(c[a]!=e for e,c in zip(E,spec['outputs']))for a in plane]
 assert all(moves)
 h=['model Presence { case 8 }','read same = '+vec([0]*8),
    'read nothing = '+vec(int(i==0)for i in range(8))]
 h+=['read gap'+str(j)+' = '+vec(int(m!=(i>>j&1))for i in range(8))for j,m in enumerate(moves)]
 h+=['read mismatch = '+vec(sum((int(m)^(i>>j&1))<<j for j,m in enumerate(moves))for i in range(8))]
 checks('Presence',h,[(True,'force(mismatch,0,nothing,0)'),(False,'force(same,0,nothing,0)'),
    (False,'force(mismatch,0,nothing,1)')]+[(True,f'force(mismatch,0,gap{j},0)')for j in range(3)])
 save('transport',paths)
 print('Verified 255 distinct first positions at minimum cost and eight candidate plane subsets')
if __name__=='__main__':main()
