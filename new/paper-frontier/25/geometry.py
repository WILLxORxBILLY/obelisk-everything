"""Emit actual ball, demands and lift sizes with consistency checks."""
from pathlib import Path
import json
def load(f):
 return [line.split() for line in Path(f+'.txt').read_text().splitlines()]
def stats(b):
 H=(b+1)//2
 a=load('deep' if b==143 else 'wave')
 z=load('fused143' if b==143 else 'join'+str(b))
 p=[[0,1,1,0]]+[list(map(int,l)) for l in a[1:H+1]]
 req=[int(l[2]) for l in a if l[0]=='need']
 if b==137:req=req[71:]
 elif b==139:req=req[:71]
 req.reverse()
 m=[list(map(int,l[1:])) for l in z if l[0]=='layer']
 assert len(p)==len(req)==len(m)==H+1 and z[-1][:2]==['complete',str(b)]
 for i,(row,(k,n,F,t)) in enumerate(zip(p,m)):
  assert i==row[0]==k and n==req[i] and 0<n<=F<=n*t and n<=row[2]
  if i:assert row[2]==p[i-1][2]+row[1] and row[3]>=p[i-1][3]
  row.extend([n,F,t])
 assert int(z[-1][2])<=p[-1][3]
 return dict(b=b,rows=p,summary=list(map(int,z[-1][2:])))
assert load('wave')[:71]==load('deep')[:71]
data=[stats(b) for b in [137,139,143]]
assert data[-1]["summary"]==[7250706,310235099,85,169,26]
assert [sum(r[i] for r in data[-1]["rows"]) for i in (4,5)]==[232529578,1013184693]
print(json.dumps(data,separators=(',',':')))
