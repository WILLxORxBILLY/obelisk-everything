"""Translate scoped timeline relations as tables. Do not reconstruct redacted messages."""
from policies import *
def timeline():
 data=[]
 for j in get(G/'timeline.json'):
  p=G/j['path']
  assert sha(p.read_bytes())==j['source']
  d,l=translate(p,j['receipt'])
  assert d['n']==j['cases'] and len(d['judgments'])==8
  observations=[]
  for c in d['judgments']:
   a,b=re.fullmatch(r'(?:prove|refute) covers\((\w+),(\w+)\)',c['source']).groups()
   A,B=[list(zip(*d['values'][v])) for v in (a,b)]
   assert (len(set(A))==len(set(zip(A,B))))==(c['mode']=='prove')
   observations.append([a,b,c['mode'],c['witness'].get('pair')])
  data.append(dict(slot=j['n'],path=j['path'],sha=j['source'],rows=d['n'],relations=observations))
 save('timeline.json',data)
 print(len(data),sum(z['rows'] for z in data),collections.Counter((c[0],c[2])for d in data for c in d['relations']),flush=True)
if __name__=='__main__':
 timeline()
 # Additional finite sources are handled by extra.py.
