"""Read native contacts and movements, then infer the anonymous one-step maps."""
from layers import *
def search(D,B):
 G=symmetry(D)
 # Retain only the translations. Cube coordinates are tested against the acquired graph.
 T=[[sum(1<<(j^v)for j in range(8) if x>>j&1)for x in range(256)]for v in range(8)]
 assert len(G)==48 and all(t in G for t in T)
 O=sorted({tuple(sorted({f[x]for f in T}))for x in X})
 ix={x:i for i,C in enumerate(O) for x in C}
 domains=[]
 for i,C in enumerate(O):
  x=C[0];choices=[]
  for y in [x]+[a for a in X if B(x,a)]:
   d={f[x]:f[y] for f in T}
   if not all(d[f[x]]==f[y] for f in T):continue
   if not all(not B(x,u) or B(y,d[u]) for u in C):continue
   choices.append(d)
  domains.append(choices)
 print('translation orbits',len(O),'domains',Counter(map(len,domains)))
 # Arc consistency on pairs of orbits. Self-compatibility was checked within each orbit.
 initial=list(map(len,domains))
 rounds=[]
 while True:
  new=[]
  for i,C in enumerate(O):
   x=C[0]
   constraints=[(j,[u for u in Z if B(x,u)]) for j,Z in enumerate(O)if i!=j]
   def valid(d):
    return all(any(all(B(d[x],e[u])for u in pos)for e in domains[j])for j,pos in constraints if pos)
   new.append([d for d in domains[i] if valid(d)])
  if new==domains:break
  domains=new;rounds.append(list(map(len,domains)))
  print('arc',len(rounds),Counter(rounds[-1]))
 # Complete search after filtering. Assign a representative together with its translates.
 answers=[];visits=0
 def rec(todo,m):
  nonlocal visits
  visits+=1
  if not todo:
   answers.append([0]+[m[x]for x in X]);return
  i=min(todo,key=lambda j:len(todo[j]));x=O[i][0]
  for d in todo[i]:
   remain={}
   for j,options in todo.items():
    if j==i:continue
    pos=[u for u in O[j] if B(x,u)]
    good=[e for e in options if all(B(d[x],e[u]) for u in pos)]
    if not good:break
    remain[j]=good
   else:rec(remain,m|d)
 rec(dict(enumerate(domains)),{})
 print('solutions',len(answers),'nodes',visits)
 for m in answers:
  shifts=Counter(m[x]^x for x in X)
  print('shifts',dict(shifts))
  assert all(not B(x,y) or B(m[x],m[y])for x,y in combinations(X,2))
  assert all(m[f[x]]==f[m[x]]for f in G for x in X)
 c,={x^m[x]for m in answers for x in X if m[x]!=x}
 assert sorted(answers)==sorted([list(range(256)),[x^(c if B(x,c)else 0)for x in range(256)]])
 save('search',dict(orbits=O,initial=initial,rounds=rounds,solutions=answers,nodes=visits))
 return answers
def main():
 # This is the first program in a fresh replay. No stored observations.
 g,r=acquire()
 save('rows',r)
 search(dict(rows=r),lambda x,y:(r[x]&y).bit_count()%2)
if __name__=='__main__':main()
