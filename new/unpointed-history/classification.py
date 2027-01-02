"""Independent small-rank classification by sum-product search on map candidates."""
from acquire import *
def run():
 # In rank four express B on a symplectic basis. Each domain lists all legal
 # responses of the single input, preserving no extra algebra in advance.
 A=list(range(1,16));row=lambda x:((x&5)<<1)^((x&10)>>1)
 B=lambda x,y:(row(x)&y).bit_count()%2
 def rec(todo,m):
  if not todo:
   found.append(tuple(m[x] for x in A));return
  x=min(todo,key=lambda v:len(todo[v]))
  for y in todo[x]:
   rest={}
   for z,L in todo.items():
    if z==x:continue
    W=[w for w in L if not B(x,z) or B(y,w)]
    if not W:break
    rest[z]=W
   else:rec(rest,m|{x:y})
 found=[]
 rec({a:[b for b in A if b==a or B(a,b)]for a in A},{})
 T=lambda a,x:x^a if B(a,x)else x
 turns={tuple(T(a,x)for x in A)for a in A}
 rotations={tuple(T(a,T(b,x))for x in A)for a in A for b in A if B(a,b)}
 assert len(turns)==15 and len(rotations)==40 and len(found)==56
 assert set(found)==turns|rotations|{tuple(A)}
 h=['model Small { port [p0,p1,p2,p3] compare = [2,1,8,4] }','case basis = [p0,p1,p2,p3]','read blank = [0,0,0,0]']+[f'a{i} = {term(i)}'for i in range(16)]
 ts=[]
 for i,m in enumerate(sorted(rotations)):
  a,b=next((a,b)for a in A for b in A if B(a,b) and tuple(T(a,T(b,x))for x in A)==m)
  for x,y in zip(A,m):
   for obj in [f'turn(a{a},turn(a{b},a{x}))',f'turn(a{x^y},a{x})']:
    ts.append((True,f'force(blank,0,other(compare({obj},basis),compare(a{y},basis)),0)'))
 checks('Rotations',h,ts)
 print('rank four complete responses',len(found),'rotations',len(rotations))
 save('rank4',dict(turns=sorted(turns),rotations=sorted(rotations)))
if __name__=='__main__':run()
