import itertools
def par(x): return bin(x).count('1')%2
n=4
for w in range(64):
 def pair(x,y):return sum(((x>>i&1)*(y>>j&1)^(x>>j&1)*(y>>i&1))*(w>>k&1) for k,(i,j) in enumerate(itertools.combinations(range(n),2)))%2
 states={tuple(1<<i for i in range(n)):''}
 todo=list(states)
 for s in todo:
  for i in range(n-1):
   x,y=s[i:i+2]
   if pair(x,y):
    r=s[:i]+(x^y,x)+s[i+2:]
    if r not in states:
     states[r]=states[s]+str(i)
     todo.append(r)
 solid=[s for s in states if all(pair(x,y) for x,y in zip(s,s[1:]))]
 if not solid:continue
 def span(ss):
  return all(any(par(x&f) for x in ss) for f in range(1,1<<n))
 for g in range(1,1<<n):
  a=[s for s in states if par(s[0]&g)]
  if not span([s[-1] for s in a]) or not span([s[0] for s in a]) or not span([s[-1] for s in solid]):print(w,g);break
