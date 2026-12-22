from collections import Counter
from itertools import combinations
# Pauli label X^x Z^z on two sites with phase i^(x.z)
def split(a):return a&3,a>>2
def dot(a,b):return bin(a&b).count('1')
def prod(a,b):
 x,z=split(a);u,v=split(b)
 return (dot(x,z)+dot(u,v)+2*dot(z,u)-dot(x^u,z^v))%4
lines=[(a,b,a^b)for a,b in combinations(range(1,16),2) if b<a^b and prod(a,b)%2==0]
assert len(lines)==15
rows=[sum(1<<v for v in l)|int(prod(*l[:2])==2)for l in lines]
bits=[1<<i for i in range(15)]
bad=[];cost=[]
for s in range(32768):
 v=0
 for r,b in zip(rows,bits):
  if s&b:v^=r
 if v==1 and not any(s&z==z for z in bad):bad.append(s)
 # Conditional on the geometric classification of minimal sign conflicts.
 q=[bin(z).count('1') for z in bad if s&z==z]
 cost.append(4 if not q else 8 if q==[10] and bin(s).count('1')==10 else 16)
print(Counter(bin(z).count('1')for z in bad),Counter(cost))
p=cost
for d in range(7):
 print(d,len(set(p)))
 table={};p=[table.setdefault((v,*(p[i|b]for b in bits)),len(table))for i,v in enumerate(p)]
print(Counter(dict(zip(p,cost)).values()))
