"""How far back must an order rule look? (CHAIN step 306). Needs LineScan.py beside it. Agent-written, Jan 1, 2027. No chance. Uses checks/LineScan.py.
The register in step. The rule by shape (step 302) tells pasts apart all the way down. Here the look is cut off: k steps down, and there only the depth is seen. k = 0: depth alone. k = 1: the depths of both makers. And so on. Things that look alike make a level.
1. For k = 0 to 4: the largest level of a round, as a part of all things at its end. 2. The same for the whole shape. 3. How many kinds a rule must tell apart at least, if all shares are to stay within e of even (few_kinds in LookBack.lean)."""
import os, sys, math, numpy as np
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q
def parts(a,rounds=6,deep=5):
    nm,J,st,_=a; B,X,K,ix,A,h,lam,T=Q.frame(J,st); I=np.array([[ix.get(x^m,0) for m in X] for x in X]); lev=[np.array([1. if x in st else 0. for x in X])]; look=[[0]*deep]; names=[{} for _ in range(deep)]; lo=0; out=[[] for _ in range(deep+1)]
    for r in range(1,rounds+1):
        hi=len(lev); V=np.array(lev); cols=[np.array([l[k] for l in look]) for k in range(deep)]; size=[{} for _ in range(deep)]; total=V.sum(); best=0.; new=[]; nl=[]
        for i in range(lo,hi):
            F=2*(V[:i+1]@(V[i][I]*A)); F[i]/=2; z=F.sum(1); total+=z.sum(); best=max(best,float(z.max()))
            size[0][r]=size[0].get(r,0.)+z.sum()
            for k in range(1,deep):
                u,inv=np.unique(cols[k-1][:i+1],return_inverse=True); w=np.bincount(inv,weights=z)
                for x,y in zip(u,w): q=(int(cols[k-1][i]),int(x)); size[k][q]=size[k].get(q,0.)+y
            if r<rounds:
                new.extend(F)
                for j in range(i+1):
                    l=[r]
                    for k in range(1,deep): l.append(names[k].setdefault((look[i][k-1],look[j][k-1]),1000*k+len(names[k])))
                    nl.append(l)
        for k in range(deep): out[k].append(round(float(max(size[k].values())/total),4))
        out[deep].append(round(float(best/total),4)); lev+=new; look+=nl; lo=hi
    return nm,out
if __name__=='__main__':
    from multiprocessing import Pool
    with Pool(4) as P:
        for nm,o in P.imap(parts,Q.STARTS[1:4]):
            print(nm,': largest level of rounds 1 to 6, as a part of all at the end of the round')
            for k,x in enumerate(o[:-1]): print('    looking',k,'steps down:',x)
            print('    the whole shape:     ',o[-1])
    print('kinds of levels a round must have at least, if all shares are to stay within e of even:')
    for K in (15,36,120): print('    K =',K,{f'e = 1/{K*q}':math.ceil((((1-1/K-1/(K*q))*K*q/2)-1)/(2*K)) for q in (2,10,100,1000)})
