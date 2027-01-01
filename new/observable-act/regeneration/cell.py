"""Search the native comparison form, erase a bit, repair in one committed turn."""
import sys
sys.path.insert(0,'../boundary')
from receipt import *
def weight(u):return u.bit_count()
def noisy(C):return sorted({x^e for x in C for e in [0]+[1<<i for i in range(8)]})
def candidates():
 # Two silent guard directions, independently exposed under single coordinate errors.
 for i,j in it.combinations(range(8),2):
  if form[i]&form[j] or B(1<<i,1<<j):continue
  u=1<<i;v=1<<j
  bases=[x for x in range(1,256) if not x&(u|v) and B(x,u) and B(x,v)]
  blocks=[(x,x^u,x^v) for x in bases]
  for S in it.combinations(blocks,4):
   if min(weight(a[0]^b[0]) for a,b in it.combinations(S,2))>=3:yield (i,j),S
# Lexicographically first maximum-distance choice on the first pair with identical triples.
trip=(1,2,4,7)
def arms(x):return ((x&3)<<1)|((x&4)<<2)|((x&1)<<3)|((x&6)<<4)
C=[(arms(i),arms(i)^1,arms(i)^128) for i in trip]
D={z:j for j,S in enumerate(C) for z in noisy(S)}
def options(z,j):return [x for x in C[j] if B(z,x)]
def serve(z,j):
 y=options(z,j)[0];a=z^y
 return z^(a*B(z,a))
def run():
 allcases=list(candidates())
 assert ((0,7),tuple(C)) in allcases
 assert len(D)==sum(len(noisy(a)) for a in C) and 0 not in D
 Z=sorted(D);targets=[D[z] for z in Z]
 anchors=[1<<i for i in range(8)]
 # Core chooses the least subset of the eight installed comparisons.
 probes=[[B(z,a) for z in Z] for a in anchors]
 cr=core('decoder',[0]*len(Z),targets,probes=probes)['repair']
 L=head+['case live = '+vec(expr(z) for z in Z)]
 L+=['read q%d = compare(p%d,live)'%(j,j) for j in range(8)]
 for k in range(2):
  L+=['read b%d = '%k+vec((j>>k)&1 for j in targets),'prove derive([q0,q1,q2,q3,q4,q5,q6,q7],b%d)'%k]
 call('Decode',L)
 cover=[];pairs=0
 for a,b in it.combinations(range(1,256),2):
  # Self-restoring request, every corrupted input needs a positive turn.
  assert any(not B(z,a) and not B(z,b) for z in noisy([a,b]))
  pairs+=1
 for j,S in enumerate(C):
  use=[[B(z,x) for z in Z] for x in S]
  # Native terms compute each candidate turn, then choose the first hot target by reading tests.
  L=head+['case live = '+vec(expr(z) for z in Z)]
  for i,x in enumerate(S):
   L+=['read ok%d = compare(%s,live)'%(i,expr(x)),
       'case after%d = '%i+vec('turn(other('+expr(z)+','+expr(x)+'),'+expr(z)+')' for z in Z)]
  L+=['read one = '+vec([1]*len(Z)),'read zero = other(one,one)',
      'read can = branch(ok0,one,branch(ok1,one,ok2))','prove force(zero,0,can,1)']
  for i in range(3):
   r,s=[v for v in range(3) if v!=i]
   L+=['read miss%d = branch(ok%d,one,ok%d)'%(i,r,s),'refute force(zero,0,miss%d,1)'%i]
  for i in range(8):
   L+=['read check%d = branch(ok0,compare(p%d,after0),branch(ok1,compare(p%d,after1),compare(p%d,after2)))'%(i,i,i,i),
       'read expected%d = '%i+vec(B(1<<i,serve(z,j)) for z in Z),
       'read gap%d = other(check%d,expected%d)'%(i,i,i),'prove force(zero,0,gap%d,0)'%i]
  call('Restore'+str(j),L)
  for z in Z:
   y=serve(z,j)
   assert y!=z and y in C[j] and all(D[w]==j for w in noisy([y]))
   cover.append([z,j,options(z,j)])
 print('codes',len(allcases),C,'received',len(Z),'covers',len(cover),'rejected pairs',pairs,'taps',cr['minimum'],cr['probes'])
 save('cells.json',dict(centres=C,received=D,covers=cover,minimum=cr['minimum'],pairs=pairs,designs=len(allcases)))
if __name__=='__main__':run()
