"""Exhaust rank four action supports on arbitrary ambient dual inputs."""
from bank import *
D=range(16)
F=[1,2,4,8]
def test():
 edges=list(combinations(range(4),2));seen=set();out=[];templates=set()
 for code in range(64):
  e=[p for i,p in enumerate(edges)if code>>i&1]
  if tuple(e)in seen:continue
  seen.update(tuple(sorted(tuple(sorted((p[a],p[b])))for a,b in e))for p in permutations(range(4)))
  q=[(a.bit_count()+sum((a>>i&a>>j&1)for i,j in e))%2 for a in D]
  charged=[a for a in D if q[a]]
  d=[sum((q[a]^q[b]^q[a^b])<<i for i,b in enumerate(F))for a in D]
  K=[i for i in D if not d[i]]
  count=simple=sets=0
  for L in combinations(charged,8):
   if plus(L)!=0:continue
   sets+=1
   assert len(set(span(L)))==16
   for w in permutations(L[1:]):
    if w[-1]<w[0]:continue
    w=(L[0],)+w
    # Record the displacement as a linear function on unrestricted dual bits.
    rows=[0]*4;response=[];t=[0]
    for a in w:
     r=a^plus(rows[i]for i,b in enumerate(F)if d[a]&b)
     response.append(r);t.append(t[-1]^a)
     for i,b in enumerate(F):
      if a&b:rows[i]^=r
    if any(rows):continue
    pos=[b for b in D if all(par(r&b)for r in response)]
    assert len(pos)==1 and all(par(pos[0]&k)==q[k] for k in K)
    assert (len(K),len(charged)) in [(16,8),(4,12)]
    count+=1
    if len(set(t[:-1]))<8:continue
    simple+=1
    if code!=7:continue
    for v in [w,w[::-1]]:
     x=pos[0]
     for i,a in enumerate(v):
      l=v[i:]+v[:i]
      if l[-1]==3 and x==14:templates.add(l[:-1])
      x^=d[a]
  out.append([code,len(charged),len(K),sets,count,simple])
 assert len(seen)==64 and len(out)==11 and len(templates)==384
 assert [(i,m,s)for i,_,_,_,m,s in out if m]==[(0,2520,840),(7,2736,576),(30,2736,576),(31,2736,576)]
 save('types',out);save('templates',sorted(templates))
 print('Charged basis types, zero-sum sets, words up to rotation and reversal, star templates',len(out),sum(r[3]for r in out),sum(r[3]for r in out)*2520,len(templates))
if __name__=='__main__':test()
