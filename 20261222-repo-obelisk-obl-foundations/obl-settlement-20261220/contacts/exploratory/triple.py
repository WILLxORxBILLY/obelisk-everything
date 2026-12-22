from itertools import product
def par(x):return bin(x).count('1')%2
for t in [0,1]:
 def pair(x,y):return par(x & ((2+t*4 if y&1 else 0)^(5 if y&2 else 0)^(2+t if y&4 else 0)))
 states={(1,2,4):''}
 todo=list(states)
 for s in todo:
  for i in range(2):
   x,y=s[i:i+2]
   if pair(x,y):
    r=s[:i]+(x^y,x)+s[i+2:]
    if r not in states:
     states[r]=states[s]+str(i)
     todo.append(r)
 solid=[s for s in states if pair(s[0],s[1]) and pair(s[1],s[2])]
 print(t,len(states),len(solid))
 for l,r in product(range(1,8,2),range(4,8)):
  hits=[states[(x,y,z)] for x,y,z in states if par(l&x) and (par(r&z) or par(r&y)) and ((y|z)&1) and pair(y,z) and (pair(x,y) or pair(x,z))]
  print(l,r,min(hits,key=len) if hits else 'FAIL')
