"""Finite prefixes of the construction of a bijective act history over Z."""
from births import *
def build(n):
 time={};at={};parents={};used={};sizes=[]
 def put(x,t):
  assert x>0 and x not in time and t not in at
  time[x]=t;at[t]=x
 def fresh(x):
  # Use the actual learned comparison and all previously allocated profiles.
  return next(y for y in X if y not in time and y^x not in time and hot(x,y))
 def pair(x,y,z):
  assert hot(x,y) and x^y==z and time[x]<time[z] and time[y]<time[z]
  assert z not in parents and x not in used and y not in used
  parents[z]=[x,y];used[x]=used[y]=z
 for i in range(n):
  # Fair enumeration of all positions and all nonzero finite binary masks.
  if i+1 not in time: put(i+1,max(at,default=-1)+1)
  for t in range(-i,i+1):
   if t not in at:put(next(j for j in X if j not in time),t)
  x=i+1
  if x not in parents:
   y=fresh(x);put(y,min(at)-1);put(x^y,min(at)-1);pair(y,x^y,x)
  if x not in used:
   y=fresh(x);put(y,max(at)+1);put(x^y,max(at)+1);pair(x,y,x^y)
  sizes.append([len(at),len(parents),min(at),max(at)])
 assert all(t in at for t in range(1-n,n))
 assert all(x in parents and x in used for x in range(1,n+1))
 return dict(time=time,parents=parents,used=used,sizes=sizes)
def main():
 m=build(32)
 t=m['time'];p=m['parents']
 h=head(g);tests=[]
 for z,(x,y) in p.items():
  tests += [(True,eq(f'produce(a{x},a{y})',f'a{z}')),(True,eq(f'turn(a{z},a{x})',f'a{y}')),
   (True,eq(f'turn(a{x},a{y})',f'a{z}')),(False,eq(f'turn(a{z},a{x})',f'a{x}'))]
 checks('Earlier',h,tests)
 print('Finite partial embedding, allocated, productions, minimum and maximum slots',m['sizes'][-1])
 save('past',m)
if __name__=='__main__':main()
