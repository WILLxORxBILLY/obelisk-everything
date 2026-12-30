"""Float discovery only. Nothing here is used as evidence."""
from scipy.optimize import linprog
import numpy as np, math
def root(g0,g1,b0,b1):
    g=np.linspace(0,47/7/g0,251)[:-1][None,:]
    u=np.array([0,.01,.03,.06,.1,.15,.25,.375,.5,.625,.75,.875,1,1.25,1.5,1.75,2,2.5,3,4,5,6,8,10,12,16,20,24,30,40,50,60,75,100,150])[:,None]
    a=g+u+3
    X=np.where(u<=2,u,(u+2)**2/8)
    H=28+12*a-4*(X*(u+2*g))**.5
    K=24*(1+a)+14.5*np.sqrt(4*a*a+104*a+2*g*g-8*H+164+1e-10)
    F=np.maximum(H-20*b1*g**1.5,0)**2/(20*K*(.94-.14*g*g0))+b0**2
    V=(58.75+16.25*g1*g1)**.5-8-g1
    def opt(G,sign):
        B=np.stack((sign*(g+0*u-G),V-u+0*g,np.ones_like(a)),axis=2).reshape(-1,3)
        res=linprog([0,0,-1],A_ub=B,b_ub=F.ravel(),bounds=[(0,.4),(.01,.35),(None,None)])
        return res.x[2],sign*res.x[0],res.x[1]
    return max(opt(g0,1),opt(g1,-1))
rows=[]
def search(a,b,c,d):
    s,p,q=root(*[k/10000 for k in (a,b,c,d)])
    if s>1.036:
        rows.append((a,b,c,d,int(round(p*10000)),int(round(q*10000))))
        return
    if b-a+d-c<=10:raise ArithmeticError((a,b,c,d,s,p,q))
    if b-a>=2*(d-c):
        m=(a+b)//2
        search(a,m,c,d);search(m,b,c,d)
    else:
        m=(c+d)//2
        search(a,b,c,m);search(a,b,m,d)
if __name__=='__main__':
    search(13000,26000,0,10000)
    print('proposal',len(rows))
    with open('dual.csv','w') as f:
        for r in rows:f.write(','.join(map(str,r))+'\n')
