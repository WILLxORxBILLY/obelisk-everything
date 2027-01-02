"""Optimal net-plus-ever-moved records, including cancellations."""
from study import *
from math import prod
from fractions import Fraction
def gl(n):return prod(2**n-2**i for i in range(n))
def sp(n):return 2**(n*n)*prod(4**j-1 for j in range(1,n+1))
def gauss(n,k):
 return prod(2**n-2**j for j in range(k))//gl(k)
def census(n):
 v=2*n
 counts=[]
 for d in range(v+1):
  # alternating forms with radical dimension d-2s and embeddable Gram matrix
  number=sum(gauss(d,d-2*s)*gl(2*s)//sp(s) for s in range(max(d-n,0),d//2+1))
  c=Fraction(sp(n)*number,gl(d));assert c.denominator==1
  counts.append(int(c))
 return [sp(n),counts,sum(counts),sum(gauss(v,d) for d in range(v+1))]
def closure(n):
 V=range(4**n)
 def alt(x,y):return sum(((x>>(2*i))&(y>>(2*i+1))&1)^((y>>(2*i))&(x>>(2*i+1))&1) for i in range(n))%2
 gens=[tuple(x^h if alt(x,h) else x for x in V) for h in V if h]
 keys=[(tuple(V),tuple(V))]
 seen={keys[0]};words=[[]]
 for i,(g,f) in enumerate(keys):
  for h,t in enumerate(gens,1):
   key=tuple(t[x] for x in g),tuple(x for x in f if t[x]==x)
   if key not in seen:
    keys.append(key);seen.add(key);words.append(words[i]+[h])
 bydim=collections.Counter(len(f).bit_length()-1 for g,f in keys)
 assert [bydim[i]for i in range(2*n+1)]==census(n)[1]
 assert sum(g==tuple(V)for g,f in keys)==census(n)[3]
 print('Direct closure dimension',2*n,'by dimension of unmoved subspace',sorted(bydim.items()))
 if n==1:
  return [[g,f,w]for (g,f),w in zip(keys,words)]
def charged():
 # Each subspace appears exactly once in binary reduced row echelon form.
 totals=[0]*9;counts=[0]*9
 for k in range(9):
  for p in it.combinations(range(8),k):
   free=[(j,i) for j,v in enumerate(p) for i in range(v+1,8) if i not in p]
   for mask in range(1<<len(free)):
    cols=[1<<a for a in p]
    for j,(a,b)in enumerate(free):
     if mask>>j&1:cols[a]|=1<<b
    S=span(cols)
    z={0}
    for h in S:
     if flags[h] and h not in z:z|={x^h for x in z}
     if len(z)==len(S):break
    totals[k]+=1
    counts[k]+=len(z)==len(S)
  assert totals[k]==gauss(8,k)
 print('Identity, charged span by dimension',counts,sum(counts),'of',sum(totals))
 return counts
if __name__=='__main__':
 assert __debug__
 flags=[q(a)for a in V]
 cases=closure(1);closure(2)
 formulas=[census(n)for n in range(1,5)]
 counts=charged()
 print('All-grade symplectic records [group, pairs, identity, bits]',[(g,s,w,(s-1).bit_length())for g,l,s,w in formulas])
 save('memory',dict(cases=cases,charged=counts,census=formulas))
