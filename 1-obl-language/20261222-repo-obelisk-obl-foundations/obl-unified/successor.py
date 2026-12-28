"""Isolated finite successor. Inputs are simulated authorizations only."""
import sys,json,hashlib
from pathlib import Path
data=Path('decoder.json').read_bytes()
if hashlib.sha256(data).hexdigest()!=sys.argv[1]:raise SystemExit('Wrong edition')
profile=json.loads(data)
def advance(key,j):
 if not isinstance(key,str) or key not in profile['words'] or type(j)!=int or j not in range(4):return 'Bad request'
 w=profile['words'][key]
 rows=[[0]*5 for _ in range(5)];t=0
 for a in range(5):
  for b in range(a+1,5):rows[a][b]=rows[b][a]=(w>>t)&1;t+=1
 if not rows[j][j+1]:return [w,0,w]
 for k in range(5):
  if k not in [j,j+1]:
   a,b=rows[j][k],rows[j+1][k]
   rows[k][j]=rows[j][k]=a^b
   rows[k][j+1]=rows[j+1][k]=a
 bits=[v for i,r in enumerate(rows) for v in r[i+1:]]
 return [w,1,sum(v<<t for t,v in enumerate(bits))]
print(json.dumps([advance(k,j) for k,j in json.load(sys.stdin)]))
