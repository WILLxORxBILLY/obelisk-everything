import sys,math; sys.path.insert(0,'.'); sys.dont_write_bytecode=True
import numpy as np
from multiprocessing import Pool
from LightAndThingsScan import Net
def go(x):
    alike,big,small,start=x; n=Net(6,.1); p=alike/4; k=1.; rng=np.random.default_rng(3); A=start*rng.normal(size=(4,n.V)); S=lambda A: n.light(A,k)+(p*n.cost(A) if p else 0); s=S(A); h=1/big; out=[]
    for t in range(12):
        P=rng.normal(size=A.shape); B=A.copy(); E=(P**2).sum()/2+s; Q=P.copy()
        if p: Q-=h/2*p*n.pull(B)
        for i in range(big):
            for j in range(small): Q-=h/small/2*n.turn(B,k); B+=h/small*Q; Q-=h/small/2*n.turn(B,k)
            if p: Q-=h*(1 if i<big-1 else .5)*p*n.pull(B)
        z=S(B); d=(Q**2).sum()/2+z-E; out.append(round(float(d),2)); A,s=B,z
    return x,out
if __name__=='__main__':
    with Pool(4) as p:
        for r in p.map(go,[(2,4,5,0),(2,4,5,.3),(0,4,5,0),(4,4,5,.3)]): print(r)
