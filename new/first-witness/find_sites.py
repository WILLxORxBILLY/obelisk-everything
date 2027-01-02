"""Optional search. Only integer-checked certificates enter the result."""
from sites import *
import numpy as np,scipy.optimize as so
def cliques(P,X,R):
 if not P and not X:
  yield R;return
 w=max(P|X,key=lambda x:len(D[x]&P))
 for i in sorted(P-D[w]):
  yield from cliques(P&D[i],X&D[i],R+[i])
  P.remove(i);X.add(i)
cl=list(cliques(U.copy(),set(),[]))
q=sorted(U); A=np.array([[int(x in z)for x in q] for z in cl])
d=so.linprog(np.ones(len(cl)),-A.T,-np.ones(len(q)),method='highs')
scale=1000000
weights=[(v,int(np.ceil(scale*max(0,t)))) for v,t in zip(cl,d.x) if t>0]
for x in q:
 gap=scale-sum(k for c,k in weights if x in c)
 if gap>0:weights.append(([x],gap))
print('upper',sum(k for c,k in weights)//scale,flush=True)
r=so.milp(-np.ones(len(q)),integrality=1,bounds=so.Bounds(0,1),constraints=so.LinearConstraint(A,-np.inf,1),options=dict(time_limit=50))
ind=[x for x,t in zip(q,r.x)if t>.5]
cert=dict(weights=weights,scale=scale,free=ind)
verify(cert)
Path('candidate.json').write_text(json.dumps(cert,separators=(',',':'))+'\n')
