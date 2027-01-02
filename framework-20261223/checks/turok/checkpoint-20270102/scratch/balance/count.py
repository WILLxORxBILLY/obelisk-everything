"""Every triple of stage-2 vectors, exactly, sorted by the kinds of its three vectors and its three inner products.
One vector is fixed per class (orbits.py), the count is times the class size."""
import numpy as np
from concurrent.futures import ProcessPoolExecutor
from orbits import CODES, classes
DATA={nm:classes(nm,W) for nm,W in CODES.items()}
def job(a):
    nm,r,s0,s1=a; V,kind,reps,size=DATA[nm]; v1=V[reps[r]].astype(np.int32)
    Vf=V.astype(np.float32); p=(V.astype(np.int32)@v1)//2+4; H=np.zeros(5*5*9*9*9,np.int64)
    kd=kind.astype(np.int32); p=p.astype(np.int32)
    for s in range(s0,s1,1000):                                              # one block of 1000 rows (v2) at a time
        B=np.rint(Vf[s:s+1000]@Vf.T).astype(np.int32)//2+4
        k=((((kd[s:s+1000,None]*5+kd[None])*9+p[s:s+1000,None])*9+p[None])*9+B)   # kinds of v2 and v3, then v1.v2, v1.v3, v2.v3
        H+=np.bincount(k.ravel(),minlength=len(H))
    return H
if __name__=='__main__':
    tasks=[(nm,r,s,min(62400,s+8000)) for nm in DATA for r in range(len(DATA[nm][2])) for s in range(0,62400,8000)]
    with ProcessPoolExecutor(4) as ex: res=list(ex.map(job,tasks))
    out={nm:np.zeros((5,)+(5*5*9*9*9,),np.int64) for nm in DATA}
    for (nm,r,_,_),h in zip(tasks,res):
        V,kind,reps,size=DATA[nm]; out[nm][kind[reps[r]]]+=int(size[r])*h
    np.savez('balance.npz',**{nm.replace('+','p'):out[nm].reshape(5,5,5,9,9,9) for nm in out})
    for nm in out: print(nm,'triples counted:',int(out[nm].sum()),'= 62400^3:',int(out[nm].sum())==62400**3)
