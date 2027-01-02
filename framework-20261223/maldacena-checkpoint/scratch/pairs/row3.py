import numpy as np, itertools
from math import pi,sqrt
W=[w for w in itertools.product((-1,0,1),repeat=3) if sum(map(abs,w))==2]; W=[np.array(w) for w in W]; n=12; dot=lambda a,b:int(a@b); ix={tuple(w):i for i,w in enumerate(W)}; opp=[ix[tuple(-w)] for w in W]
# items of the row: s1=(1,-1,0), s2=(0,1,-1), s3=(0,1,1); whole-number parts of each way
B=np.linalg.inv(np.array([[1,-1,0],[0,1,-1],[0,1,1]],float).T); M=[np.rint(B@w).astype(int) for w in W]
C=np.array(W)/sqrt(2)
one=np.ones(12); axes=[i for i in range(12) if i<opp[i]]; diff=[np.eye(12)[i]-np.eye(12)[opp[i]] for i in axes]
Vtwo=np.array([one]+diff); Vbal=np.vstack([one,C.T])
# acts, as changes: in twos: x,-x -> z,-z with x other to z.   in balance: x,x2 -> x-y,x2+y, y looking on
two=set(); bal={}
for i in axes:
    for j in axes:
        if i<j and dot(W[i],W[j])%2: v=np.zeros(12,int); v[[i,opp[i]]]+=1; v[[j,opp[j]]]-=1; two.add(tuple(v))
for y in W:
    for a in range(12):
        for b in range(12):
            if a!=b and dot(W[a],y)==1 and dot(W[b],y)==-1:
                v=np.zeros(12,int); v[a]+=1; v[b]+=1; v[ix[tuple(W[a]-y)]]-=1; v[ix[tuple(W[b]+y)]]-=1
                if v.any(): v=tuple(v) if next(q for q in v if q)>0 else tuple(-v); bal.setdefault(dot(W[a],W[b]),set()).add(v)
rk=lambda A:np.linalg.matrix_rank(np.array(list(A)))
print("kept at a place: in twos",12-rk(two),"; in balance",12-rk(set().union(*bal.values())),"; kinds of balanced act by the product of the two goers",{k:len(v) for k,v in bal.items()})
def count(V,L):
    Q=np.linalg.svd(V)[2][:np.linalg.matrix_rank(V)].T.astype(complex); tot=0; where={}
    for q in itertools.product(range(L),repeat=3):
        S=np.array([np.exp(2j*pi*sum(a*b for a,b in zip(q,m))/L) for m in M]); X=Q
        while X.shape[1]:
            Y=S[:,None]*X; Y=Y-X@(X.conj().T@Y); s,vh=np.linalg.svd(Y)[1:]; r=int((s>1e-9).sum())
            if r==0: break
            X=np.linalg.qr(X@vh[r:].conj().T)[0] if r<X.shape[1] else X[:,:0]
        tot+=X.shape[1]
    return tot
for L in (2,4,6,8): print(f"L={L}: in twos {count(Vtwo,L)} (12 L^2 + 1 = {12*L*L+1}), in balance {count(Vbal,L)}")
# damping of pressure differences: two sorts, E (between cube axes) and T (between links); an act of one sort gives each a rate
E=np.array([w[0]**2-w[1]**2 for w in W],float); T=np.array([w[0]*w[1] for w in W],float)
def rates(acts): A=np.array(list(acts),float); K=A.T@A; return [float(v@K@v/(v@v)) for v in (E,T)],max(np.abs(K@v-(v@K@v)/(v@v)*v).max() for v in (E,T))
for nm,a in [("in twos",two)]+[(f"in balance, goers with product {k}",v) for k,v in sorted(bal.items())]+[("in balance, all",set().union(*bal.values()))]:
    (e,t),res=rates(a); print(nm,": rates E, T",round(e,3),round(t,3),"ratio E/T",(round(e/t,3) if t else None),"(round needs 1/2 for rare acts)",round(res,9))
def gam(acts,w,u):
    A=np.array(list(acts),float); q=.04; ev=np.linalg.eigvals(np.diag(np.exp(-1j*q*(C@u)))@(np.eye(12)-w*A.T@A)); ev=ev[np.argsort(-abs(ev))]; so=[e for e in ev[:8] if abs(np.angle(e))>.3*q]; return abs(np.angle(so[0]))/q,-np.log(abs(so[0]))/q**2
U={"cube axis":(1,0,0),"link":(1,1,0),"cube diagonal":(1,1,1)}

def gamK(K,u,q=.04):
    ev,vec=np.linalg.eig(np.diag(np.exp(-1j*q*(C@u)))@(np.eye(12)-K)); o=np.argsort(-abs(ev)); ev=ev[o]; slow=ev[:4]; so=[e for e in slow if abs(np.angle(e))>.3*q]; sh=sorted(-np.log(abs(e))/q**2 for e in slow if abs(np.angle(e))<=.3*q)
    return round(-np.log(abs(so[0]))/q**2,4),[round(x,4) for x in sh]
def KK(a,b,c): return sum(w*np.array(list(bal[k]),float).T@np.array(list(bal[k]),float) for w,k in ((a,-2),(b,-1),(c,0)))

D={"cube axis":(1,0,0),"link":(1,1,0),"cube diagonal":(1,1,1),"between":(3,2,1)}
def show(nm,K,q,slow=4):
    out={}
    for k,u in D.items():
        u=np.array(u)/np.linalg.norm(u); ev=np.linalg.eigvals(np.diag(np.exp(-1j*q*(C@u)))@(np.eye(12)-K)); ev=ev[np.argsort(-abs(ev))][:slow]
        so=[e for e in ev if abs(np.angle(e))>.3*q]; sh=sorted(-np.log(abs(e))/q**2 for e in ev if abs(np.angle(e))<=.3*q); out[k]=(round(-np.log(abs(so[0]))/q**2,4),[round(float(x),4)+0. for x in sh])
    print(nm,"\n     sound; sideways:",out)
def bal_K(a,b,c): return sum(w*np.array(list(bal[k]),float).T@np.array(list(bal[k]),float) for w,k in ((a,-2),(b,-1),(c,0)))
for a,b,c,q in ((.03,.03,.03,.01),(.002,.002,.002,.001)): print("E,T",12*a+6*c,8*a+8*b); show(f"in balance, all acts alike, strength {a}",bal_K(a,b,c),q)
for a,c,q in ((.02,.0,.01),(.02,.01,.01),(.002,.001,.001)):
    e=12*a+6*c; t=1/((1/e-.5)/2+.5); b=t/8-a; print("E,T",round(e,4),round(t,4),"-> acts at 120 degrees",round(b,4)); show(f"in balance, tuned: head-on {a}, at right angles {c}",bal_K(a,b,c),q)
A2=np.array(list(two),float); 
for w,q in ((.03,.01),(.0625,.01),(.002,.001)): show(f"in twos, strength {w}",w*A2.T@A2,q,7)
