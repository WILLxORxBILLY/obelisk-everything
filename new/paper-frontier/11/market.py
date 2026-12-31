"""Integer arithmetic for the finite robust adaptive age menu."""
from pathlib import Path
from fractions import Fraction as F
from math import comb
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'10'))
from core import numerators
from risk import hull,risk,minkowski
assert __debug__
def majority(n,p):
    assert n%2
    return sum(comb(n,j)*p**j*(1-p)**(n-j) for j in range(n//2+1))
def menu(M,A,b,p):
    D=6*4**(A+5)*2**b
    drift=0 if b==0 else D>>b
    T={}
    for t in range(A,A+6):
        if t%2!=p:continue
        for k,v in enumerate(M[t],1):
            x,y=(v[i]*4**(A+5-t)*2**b for i in [0,2-p])
            delta=abs(x-y)
            if delta>2*drift:
                d=drift if x<y else -drift
                T[t,k]=(x+d,y-d)
    return D,T
def extend(H,D,T,scale,policy=None):
    out={(0,D*scale):'0',(D*scale,0):'1'}
    for (t,k),(a,b) in T.items():
        L=[(a*x,b*y)for x,y in H]
        R=[((D-a)*x,(D-b)*y)for x,y in H]
        if policy is None:
            out.update({q:None for q in minkowski(L,R)})
        else:
            # Audit independently by explicit contingent plans.
            for i,(x,y) in enumerate(L):
                for j,(u,v) in enumerate(R):
                    if (a>b and i>j)or(a<b and i<j):continue
                    out.setdefault((x+u,y+v),[t,k,policy[H[i]],policy[H[j]]])
    P=hull(out)
    if policy is not None:return P,{q:out[q]for q in P}
    return P
def solve(M,A,b,p,N=5,audit=False):
    D,T=menu(M,A,b,p)
    H=[(0,1),(1,0)]
    Z=dict(zip(H,['0','1']))
    levels=[]
    for n in range(1,N+1):
        U=extend(H,D,T,D**(n-1))
        if audit:
            V,Z=extend(H,D,T,D**(n-1),Z)
            assert U==V
        H=U
        e=risk(H,D**n)
        i=next(i for i,(x,y)in enumerate(H)if x>=y)
        x,y=H[i-1];v,w=H[i]
        prior=F(y-w,y-w+v-x)
        assert min(prior*a+(1-prior)*c for a,c in H)==e*D**n
        levels.append([float(e),float(prior),len(H)])
    if audit:
        f=F(v-w,v-w+y-x)
        for pt in H:
            a,c=checkpolicy(Z[pt],T,D)
            assert (a*D**N,c*D**N)==pt
        static=[]
        for j,a in T.items():
            B=[(0,1),(1,0)]
            for n in range(N):B=extend(B,D,{j:a},D**n)
            static.append((risk(B,D**N),list(j)))
        return dict(A=A,bits=b,parity=p,N=N,error=str(e),prior=str(prior),mix=str(f),policies=[Z[H[i-1]],Z[H[i]]],
                    repeat=str(min(static)[0]),best=min(static)[1],gain=float(min(static)[0]-e))
    return levels
def checkpolicy(tree,T,D):
    if type(tree)==str:return int(tree),1-int(tree)
    t,k,P,Q=tree
    a,b=T[t,k]
    L,R=checkpolicy(P,T,D),checkpolicy(Q,T,D)
    assert (a-b)*(L[0]-R[0])<=0 and (a-b)*(L[1]-R[1])>=0
    return tuple(F(z*u+(D-z)*v,D)for z,u,v in zip([a,b],L,R))
if __name__=='__main__':
    M=numerators(6,37)
    A=[2,4,6,8,10,12,16,20,24,28,32]
    B=[0,10,11,12,14,16,20,24,28,32]
    atlas={a:{b:[solve(M,a,b,p)for p in [0,1]] for b in B}for a in A}
    audits=[solve(M,8,b,p,audit=True)for p in [0,1] for b in [0,14]]
    for j,V in enumerate(json.loads((Path(__file__).resolve().parent.parent/'10'/'risk.json').read_text())):
        assert audits[2*j]['error']==V[-1]['risk']
    # G is the probability both paid majorities are right at the least favorable channel.
    P=F(1,10)
    G=majority(3,P)*majority(5,P)
    assert all(P<=F(z['prior'])<=1-P for z in audits)
    for z in audits:z['success35']=float(G*(1-F(z['error'])))
    print(json.dumps(dict(atlas=atlas,witness=audits),separators=(',',':')))
