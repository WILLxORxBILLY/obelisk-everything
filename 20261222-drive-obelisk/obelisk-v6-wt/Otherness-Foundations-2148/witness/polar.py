"""Floating cross-check using SVD of the actual matrices. No quartic code.
Inputs are rounded versions of the algebraic certificates in intermediate/.
A polar factor with determinant sign of the chosen sector provides a seed.
Averaging magnitudes under graph automorphisms can be done by orbit means.
"""
from itertools import combinations,product,permutations
import numpy as np, json
from pathlib import Path

cases={6:([1,.6556256803831698,.2940212180581579,.36027102072876846],.3796672385434671,['---+-+--','--+---+-']),
       7:([1,.48457497211257837],.7097549551466865,['---+-+---','-+----+++'])}
save={}
for k,(weights,t,wins) in cases.items():
 E=[(i,j) for i,j in combinations(range(6),2) if (i+1)+(j+1)-3<=k]
 degree=[sum(i in e for e in E) for i in range(6)]
 sym=[p for p in permutations(range(6)) if all(tuple(sorted((p[i],p[j]))) in E for i,j in E)]
 unseen=set(E); O=[]
 while unseen:
  i,j=min(unseen)
  orb=sorted(set(tuple(sorted((p[i],p[j]))) for p in sym))
  O.append(orb);unseen-=set(orb)
 W={e:w for w,o in zip(weights,O) for e in o}
 assert len(W)==len(E)
 def matrix(s):
  H=np.zeros((6,6))
  for (i,j),a in zip(E,s):H[i,j]=W[i,j]*a
  return H-H.T
 # Enumerate all signs with no switching or chirality shortcut.
 S=np.asarray([matrix(s) for s in product([-1,1],repeat=len(E))])
 values=np.linalg.svd(S,compute_uv=False).sum(axis=1)/2/sum(W.values())
 upper=float(max(values))
 vectors=[];Qs=[]
 for s in wins:
  H=matrix([1]*5+[(-1 if i=='-' else 1) for i in s])
  u,sing,v=np.linalg.svd(H)
  assert sing[-1]>1e-7
  Q=u@v
  assert np.linalg.norm(Q+Q.T)<1e-10 and np.linalg.norm(Q@Q.T-np.eye(6))<1e-10
  assert abs(upper-sing.sum()/2/sum(W.values()))<1e-12
  profile=np.array([np.mean([abs(Q[i,j]) for i,j in o]) for o in O])
  vectors.append(profile);Qs.append(Q.tolist())
 mix=t*vectors[0]+(1-t)*vectors[1]
 print('k',k,'automorphisms',len(sym),'all signings',len(S),'max',upper,'active',int((abs(values-upper)<1e-12).sum()))
 print('profile 1',vectors[0],'profile 2',vectors[1],'mix',mix,'max discrepancy',max(abs(mix-upper)))
 assert max(abs(mix-upper))<1e-12
 save[k]=dict(upper=upper,mixture=t,orbits=O,Q=Qs,profiles=[a.tolist() for a in vectors])
Path(__file__).with_name('polar.json').write_text(json.dumps(save,indent=2)+'\n')
