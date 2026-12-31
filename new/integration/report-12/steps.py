"""Exact decision shortcuts from Report 12, with the Report 11 general fallback."""
from fractions import Fraction as F
from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'report-11'))
from bands import saves,window

GRID={11:63426452908544087149165977681137,12:65584663704578987693804965208517}
def floor_region(r,v,p):
    if r==3:return v<=F(6562,10000)
    a=v-F(636,1000);s=F(11,100)
    return a<=0 or (a<s and (s-a)**2>=p*(s+a)**2)

def path_data(k,r,p):
    """Sparse incidence rows. The last row at each hub is the private one."""
    assert k>=2 and r>=3
    h=[];g=[]
    U=[];V=[];D=[]
    for i in range(k):
        s=h if i%2==0 else g
        v=g if i%2==0 else h
        loc=[len(s)+j for j in range(1+int(0<i<k-1))]
        s.extend([i]*len(loc))
        v.append(k+i)
        U.append(loc);V.append(len(v)-1)
    for i in range(k-1):
        a,b=[[U[i][-1],1]],[[U[i+1][0],1]]
        D.append([a,b,str(p)] if i%2==0 else [b,a,str(p)])
    for i in range(k):
        a,b=[[x,-1] for x in U[i]],[[V[i],1]]
        t=str(1-(r-len(U[i]))*(1-p))
        D.append([a,b,t] if i%2==0 else [b,a,t])
    assert len(h)+len(g)==3*k-2
    return dict(left=h,right=g,edges=D)

def cone(k,r,p):
    """Real Gram feasibility. The decision solver can be expensive."""
    import z3 as z
    data=path_data(k,r,p)
    a=len(data['left']);colors=data['left']+data['right']
    N=len(colors)
    solver=z.SolverFor('QF_NRA')
    slots=[[z.Real(f'u{i}_{j}') for j in range(i+1)] for i in range(N)]
    def dot(i,j):return sum(x*y for x,y in zip(slots[i],slots[j]))
    for i in range(N):
        for j in range(i):
            if (i<a)==(j<a) and colors[i]!=colors[j]:solver.add(dot(i,j)==0)
    def block(x,y):return sum(c*d*dot(i,j) for i,c in x for j,d in y)
    for x,y,goal in data['edges']:
        y=[[i+a,v] for i,v in y]
        L=block(x,x);R=block(y,y);C=block(x,y);f=F(goal)
        solver.add(L>=1,R>=1,C>=0,4*f.denominator*C*C>=f.numerator*(L+R)**2)
    verdict=solver.check()
    if verdict==z.unknown:raise RuntimeError(solver.reason_unknown())
    return verdict==z.sat

def decision12(n,k,p,quick=False):
    if n<1 or k<1 or not 0<p<=1:raise ValueError('requires n,k positive and 0<p<=1')
    if p<=F(1,2):return k<=n-n%2
    r,j=window(n,k)
    q=1-p
    if r<3 or r*q<1:return False
    if 2*j>=k or n*q>=k:return True
    v=1/q-(r-1)
    if floor_region(r,v,p):return True
    if k==5 and n in GRID:
        if p*10**32<=GRID[n]:return True
        if p*10**32>=GRID[n]+1:return False
        # In the tiny open box only the winning path remains.
        if quick:return None
        from price import decision as tree_solver
        import z3
        shape=dict(parents=(0,1,2,3),degree=(3,3,n-8,3,3),leaves=(2,1,n-10,1,2),savings=(1,1,1,1,1))
        solver=tree_solver(shape,p)
        result=solver.check()
        if result==z3.unknown:raise RuntimeError(solver.reason_unknown())
        return result==z3.sat
    if k<=4:return saves(n,k,p)
    if j==1:
        if v>F(4,5):return False
        if r==3 and (k<=7 and p<=F(791,1000)**2):return True
        if r>=4 and ((k<=10 and v<=F(667,1000)) or (k<=15 and v<=F(652,1000))):return True
        if quick:return None
        return cone(k,r,p)
    if v==1:return False
    if quick:return None
    return saves(n,k,p)

def price12(n,p,quick=False):
    if n<1 or not 0<p<=1:raise ValueError('requires n positive and 0<p<=1')
    if p<=F(1,2):return n+n%2
    if p==1:return 2*n
    q=1-p
    hi=(n-1)//((q.denominator-1)//q.numerator)
    lo=max(int(n*q),2*n//(2*((q.denominator-1)//q.numerator)+1))
    while lo<hi:
        t=(lo+hi+1)//2
        val=decision12(n,t,p,quick)
        if val is None:return None
        if val:lo=t
        else:hi=t-1
    return 2*n-lo
if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('n',type=int)
    ap.add_argument('squared_bias',type=F)
    ap.add_argument('--save',type=int)
    ap.add_argument('--quick',action='store_true')
    opt=ap.parse_args()
    ans=decision12(opt.n,opt.save,opt.squared_bias,opt.quick) if opt.save is not None else price12(opt.n,opt.squared_bias,opt.quick)
    print('Further exact feasibility test required' if ans is None else ans)
