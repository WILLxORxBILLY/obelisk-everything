"""Report 13. Exact decisions for rational squared bias with an optional shortcut-only mode."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'report-12'))
from steps import decision12,window,F
from shapes import diagrams13,search13

CONTACTS={12:65584663704578987693804965208517,14:65444098884139388540748817445160,16:64880150947181256414936873528910}
def fan_data(k,r,p):
    """One real semidefinite test, including the common decoder."""
    par={5:[0,1,0,3],6:[0,1,0,3,0],7:[0,1,0,3,0,5]}[k]
    side=[0]
    for u in par:side.append(side[u]^1)
    A=[];B=[];slots=[];banks=[];goals=[]
    for i,c in enumerate(side):
        h,b=(B,A) if c else (A,B)
        links=[j for j,u in enumerate(par) if u==i or j+1==i]
        slots.append({x:len(h)+j for j,x in enumerate(links)})
        h.extend([i]*len(links))
        banks.append(len(b))
        b.append(i+k)
        goals.append(1-(r+(i==0)-len(links))*(1-p))
    edges=[]
    for j,i in enumerate(par):
        x=[[slots[i][j],1]];y=[[slots[j+1][j],1]]
        if side[i]:x,y=y,x
        edges.append([x,y,str(p)])
    for i in range(k):
        x=[[z,-1] for z in slots[i].values()];y=[[banks[i],1]]
        if side[i]:x,y=y,x
        edges.append([x,y,str(goals[i])])
    return dict(left=A,right=B,edges=edges)

def fan_test(k,r,p):
    import z3 as z
    D=fan_data(k,r,p)
    a=len(D['left']);colors=D['left']+D['right']
    N=len(colors)
    s=z.SolverFor('QF_NRA')
    # A lower triangular factor enforces PSD on the complete Gram matrix.
    T=[[z.Real(f'x_{i}_{j}') for j in range(i+1)] for i in range(N)]
    def dot(i,j):return sum(x*y for x,y in zip(T[i],T[j]))
    for i in range(N):
        for j in range(i):
            if (i<a)==(j<a) and colors[i]!=colors[j]:s.add(dot(i,j)==0)
    def val(x,y):return sum(u*v*dot(i,j) for i,u in x for j,v in y)
    for x,b,p0 in D['edges']:
        y=[[a+i,t] for i,t in b]
        L=val(x,x);R=val(y,y);C=val(x,y);f=F(p0)
        s.add(L>=1,R>=1,C>=0,4*f.denominator*C*C>=f.numerator*(L+R)**2)
    res=s.check()
    if res==z.unknown:raise RuntimeError(s.reason_unknown())
    return res==z.sat

def decision13(n,k,p,quick=False):
    r,j=window(n,k)
    if not 0<p<=1:raise ValueError('Use squared bias in (0,1]')
    if p<=F(1,2) or p==1 or r<3 or j==1 or k<=4:return decision12(n,k,p,quick)
    v=1/(1-p)-(r-1)
    if v>1:return False
    if v==1:return 2*j>=k  # Exact saturation, including small fan steps.
    if k>=8 or j>2:
        if j==2 and v>F(4,5):return False
        q0=decision12(n,k,p,True)
        if quick or q0 is not None:return q0
        return search13(k,j,r,p)
    if n in CONTACTS and r==3:
        if p*10**32<=CONTACTS[n]:return True
        if p*10**32>=CONTACTS[n]+1:return False
    if v<={5:F(9015,10000),6:F(88,100),7:F(831,1000)}[k]:return True
    if quick:return None
    return fan_test(k,r,p)
def price13(n,p,quick=False):
    if n<1 or not 0<p<=1:raise ValueError('Use n positive and squared bias in (0,1]')
    if p<=F(1,2):return n+n%2
    if p==1:return 2*n
    q=1-p
    r=(q.denominator-1)//q.numerator+1
    hi=(n-1)//(r-1)
    lo=max(int(n*q),2*n//(2*r-1))
    while lo<hi:
        k=(hi+lo+1)//2
        res=decision13(n,k,p,quick)
        if res is None:return None
        if res:lo=k
        else:hi=k-1
    return 2*n-lo
if __name__=='__main__':
    import argparse,json
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument('n',type=int)
    a.add_argument('squared_bias',type=F)
    g=a.add_mutually_exclusive_group()
    g.add_argument('--save',type=int)
    g.add_argument('--fan',type=int,choices=[5,6,7])
    g.add_argument('--candidates',type=int)
    a.add_argument('--quick',action='store_true')
    opt=a.parse_args()
    p=opt.squared_bias
    if opt.candidates:
        k=opt.candidates;r,j=window(opt.n,k)
        if r<3 or not 1-F(1,r-1)<p<=1-F(1,r):a.error('requires p in the step band')
        print(json.dumps(list(diagrams13(k,j,r,max(F(636,1000),1/(1-p)-r+1)).values())))
    elif opt.fan:
        k=opt.fan;r,j=window(opt.n,k)
        if j!=2 or r<3 or not 1-F(1,r-1)<p<=1-F(1,r):a.error('requires j=2 and p in the step band')
        print(json.dumps(fan_data(k,r,p),indent=1))
    else:
        ans=decision13(opt.n,opt.save,p,opt.quick) if opt.save is not None else price13(opt.n,p,opt.quick)
        print('Further exact feasibility test required' if ans is None else ans)
