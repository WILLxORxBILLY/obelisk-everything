"""Discovery only. The independent verifier uses integer arithmetic."""
import sys,os,json
sys.path.insert(0,os.getcwd())
from source import A,H,paths,tests
import numpy as np
from scipy.optimize import linprog,milp,LinearConstraint,Bounds
out=[]
for d in range(1,9):
 m=np.array([[int(x in t)for x in A]for t in tests])
 b=np.array([d-len(H.intersection(t))for t in tests])
 cost=np.array([len(paths[x])-1 for x in A])
 c=cost if d>=7 else np.ones(len(A))
 res=linprog(c,-m,-b,bounds=(0,1),options={'presolve':False})
 sol=milp(cost,integrality=1,bounds=Bounds(0,1),constraints=LinearConstraint(m,b,np.inf),options={'mip_rel_gap':0})
 w=[x for x,v in zip(A,sol.x) if v>.5]
 z=1000000
 dual=[[i,round(f*z)]for i,f in enumerate(-res.ineqlin.marginals)if f>1e-9]
 print(d,len(w),sol.fun,res.fun,len(dual),flush=True)
 out.append(dict(distance=d,selected=w,dual=dual,scale=z))
open('plans.json','w').write(json.dumps(out,indent=1)+'\n')
