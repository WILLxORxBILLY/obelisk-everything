from collections import defaultdict
s=defaultdict(list)
for l in open("../24/cap23.txt"):
 i,x,_=l.split()[:3]
 if i!='total':s[int(i)].append(tuple(x[:-1].split('.')))
for tri in ((6,5,4),):
 R=s[tri[0]]
 for i in tri[1:]:
  R=[x+y[-1:] for x in R for y in s[i] if x[-5:]==y[:5]]
 def rev(x,t):
  res=[]
  for a in x[::-1]:
   if '1' in a:
    res.append('6'*t+a.lstrip('6'))
    t=int(a.startswith('6'))
   else:res.append(a)
  return tuple(res)
 R2=[x for x in R if any(rev(x,t) in R for t in [0,1])]
import json
from pathlib import Path
assert (len(R),len(set(R2)))==(48,45)
cases=[]
for x in R2:
 assert x[1] in ('4','14') and x[2] in ('1','14','61') and x[3]=='614'
 assert x[4] in ('14','614') and x[5] in ('61','614')
 # union of adjacent windows, external triangle omitted. Only internal 5s.
 w=''.join(a+b for a,b in zip(x,['93805','93805','93','9380','938','93','9','']))
 cases.append(dict(groups=x,word=w))
assert len(set(c['word'] for c in cases))==45
print(json.dumps(cases,indent=1))
