import itertools
def par(x): return bin(x).count('1')%2
def test(n):
 for w in range(1<<((n-1)*(n-2)//2)):
  adj=[0]*n
  for i,j in itertools.combinations(range(n),2):
   if j==i+1 or w>>list((a,b) for a,b in itertools.combinations(range(n),2) if b>a+1).index((i,j))&1:
    adj[i]|=1<<j;adj[j]|=1<<i
  M=[0]
  for a in adj:M+=[x^a for x in M]
  def pair(x,y):return par(x&M[y])
  states={tuple(1<<i for i in range(n))}
  todo=list(states)
  for s in todo:
   for i in range(n-1):
    x,y=s[i:i+2]
    if pair(x,y):
     r=s[:i]+(x^y,x)+s[i+2:]
     if r not in states:
      states.add(r)
      todo.append(r)
  solid=[s for s in states if all(pair(x,y) for x,y in zip(s,s[1:]))]
  for l in range(1,1<<n,2):
   ss=[s for s in solid if par(l&s[0])]
   if not any(par(s[-1]&1) for s in ss):print('fail',n,w,l,flush=True)
for n in [2,3,4,5]:test(n)
