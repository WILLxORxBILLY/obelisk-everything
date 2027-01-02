"""Exact cross-tests on pinned v6, fixtures and floating visualization data."""
import sys, json, itertools, math, hashlib
from fractions import Fraction as F
from pathlib import Path
import sympy as s
import numpy as np
from scipy.linalg import eigh
from scipy.optimize import brentq
from certify import system

root=Path(__file__).resolve().parent
arena=root/'snapshot/v6/engine/arena'
if not arena.exists():
    v6=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else root.parents[2]/'obelisk-v6'
    arena=v6/'engine/arena'
for name,digest in {
    'hosts.py':'f43a9cef0e74055520070a4007307e157011ed852d68b331f6023551f2460665',
    'evaluate.py':'0a1e50558a86732be5c87ca306487f3299817cac6d66475ffc6d6e8a685c2627'
}.items():
    assert hashlib.sha256((arena/name).read_bytes()).hexdigest()==digest
sys.path.insert(0,str(arena))
import hosts as H, evaluate as E

def custom(r,faces=None):
    n=len(r)
    h=H.Cone3D(n)
    if faces is None:
        faces=[(a+b)/2 for a,b in zip(r,r[1:])]
    for p,i,j in h.sites:
        h.vol[p,i,j]=r[i]/(2 if i==j else 1)
    for a,b in h.links:
        i,j=a[1],b[1]
        h.links[a,b]=r[i] if i==j else faces[min(i,j)]
    return h

def exact(h):
    return s.Matrix(E.generator(h)),s.Matrix(E.fine_pooled(h))

def staircase(L,R):
    Y=R; P=R; ranks=[]
    while True:
        rk=len(Y.to_DM().rref_den()[2])
        if ranks and rk==ranks[-1]:break
        ranks.append(rk)
        if rk==L.rows:break
        P=P*L
        Y=Y.col_join(P)
    return ranks

def test(n,r):
    h=custom(r)
    L,R=exact(h)
    N=len(h.sites)
    z,_,M,S=system(n)
    ratios=[b/a for a,b in zip(r,r[1:])]
    idx=[h.sites.index(('E',i,j) if p==0 else ('I',j,i))
         for p in (0,1) for i in range(n) for j in range(i+1)]
    M=M.subs(dict(zip(z[N:],ratios+[0]+[1/v for v in ratios])))
    assert L.extract(idx,idx)==M and R[:,idx]==S
    # Conjugate by welding. Independently build the rectangle from free chains.
    T=s.zeros(N)
    for k,(p,i,j) in enumerate(h.sites):
        T[i*n+j,k]=1
        if i==j:T[n*n+i,k]=1 if p=='E' else -1
    Ti=T.inv(); A=T*L*Ti; C=A[:n*n,:n*n]
    def chain(weights):
        G=s.zeros(n)
        for i in range(n-1):
            for a,b in [(i,i+1),(i+1,i)]:
                rate=(weights[a]+weights[b])/(2*weights[a])
                G[b,a]+=rate
                G[a,a]-=rate
        return G
    assert C==s.kronecker_product(chain(r),s.eye(n))+s.kronecker_product(s.eye(n),chain([F(1)]*n))
    # Check the complete Duhamel recurrence, all input columns.
    X=T[:n*n,:]; d=T[n*n:,:]; D=A[:n*n,n*n:]; J=A[n*n:,:n*n]; G=A[n*n:,n*n:]
    P=R; U=(R*Ti)[:,:n*n]
    powers=[s.eye(n*n)]; ds=[]
    for k in range(n+3):
        Xk=powers[k]*X
        for i,e in enumerate(ds):Xk+=powers[k-1-i]*D*e
        assert U*Xk==P
        ds.append(d);d=J*Xk+G*d;P=P*L;powers.append(C*powers[-1])
    # Test shortest-path arrival weights and their simultaneous span.
    for m in range(1,n//2):
        front=s.zeros(n,2*(n-m))
        for q in range(n-m):
            p=q+m
            for i in range(q,p+1):
                front[i,q]=math.comb(m,i-q)*math.prod((r[l]+r[l+1])/(2*r[l+1]) for l in range(i,p))
                front[i,q+n-m]=-math.comb(m,i-q)*math.prod((r[l]+r[l+1])/(2*r[l]) for l in range(q,i))
        cols=[h.sites.index(key) for q in range(n-m) for key in [('E',q+m,q)]]
        cols+=[h.sites.index(('I',q,q+m)) for q in range(n-m)]
        assert front==ds[m][:,cols]
        assert front[1:-1,list(range(1,n-m-1))+list(range(n-m+1,2*(n-m)-1))].rank()==n-2
    return staircase(L,R)

def native():
    h=custom([F(1),F(3),F(5)],[F(3),F(3)])
    L,R=exact(h); M,_=exact(H.Cone3D(3))
    z=s.Matrix([0,-2,4,-4,-10,0,1,3,2,-2,3,5])
    assert L*z==-2*z and R*z==s.zeros(3,1)
    assert (L+2*s.eye(12)).col_join(R).rank()==11
    assert (M+2*s.eye(12)).col_join(R).rank()==12
    assert staircase(M,R)==[3,5,7,9,11,12]
    w=s.zeros(12,1);w[6]=1;w[7]=-1
    cases=list(itertools.product([0,1],repeat=2))
    states=s.Matrix.hstack(*(a*z+b*w for a,b in cases))
    assert R*states==s.zeros(3,4)
    assert (R*M*states).rank()==2
    assert (R*L*states).rank()==1
    def tags(A):
        seen=[];out=[]
        for j in range(A.cols):
            v=tuple(A[:,j])
            if v not in seen:seen.append(v)
            out.append(seen.index(v))
        return out
    def bits(A):
        t=tags(A)
        return [[i>>b&1 for i in t] for b in range(max(1,max(t).bit_length()))]
    bad=bits(R*L*states);good=bits(R*M*states)
    assert len(bad)==1 and len(good)==2
    repair=bits(states[4:5,:])[0]
    lines=['model TrackT { case [zero,split,mode,bothcases] }']
    for k,v in dict(first=bits(R*states)[0],bad=bad[0],lo=good[0],hi=good[1],
                    extra=repair,alpha=[a for a,b in cases],beta=[b for a,b in cases]).items():
        lines.append('read '+k+' = '+str(v))
    lines+=['refute covers([first],beta)','prove covers([bad],beta)',
      'refute covers([first,bad],alpha)','refute derive([bad],alpha)',
      'prove force(bad,0,alpha,"free")','prove force(bad,1,alpha,"free")',
      'prove covers([bad,extra],alpha)','prove derive([bad,extra],other(alpha,beta))',
      'prove covers([lo,hi],alpha)','prove covers([lo,hi],beta)',
      'refute covers([lo],alpha)','refute covers([hi],beta)',
      'prove derive([lo,hi],change(alpha,beta))']
    (root/'faces.obl').write_text('\n'.join(lines)+'\n')
    return dict(site=h.sites,states=states.tolist(),bad=(R*L*states).tolist(),
                good=(R*M*states).tolist(),badRank=staircase(L,R))

def modes(eps):
    h=custom([4+eps*(2*k-3) for k in range(4)])
    V=np.array([h.vol[t] for t in h.sites],float)
    K=np.zeros((20,20))
    for (a,b),c in h.links.items():
        i,j=map(h.sites.index,(a,b))
        K[i,j]=K[j,i]=-c
        K[i,i]+=c;K[j,j]+=c
    R=np.array(E.fine_pooled(h),float)
    out=[]
    for p in 'EI':
        ix=[k for k,t in enumerate(h.sites) if t[0]==p]
        a,Q=eigh(K[np.ix_(ix,ix)],np.diag(V[ix]))
        out.append((a,R[:,ix]@(V[ix,None]*Q)))
    return out

def crossing():
    def gap(t):
        (a,_),(b,_)=modes(t)
        return a[i]-b[j]
    (a,_),(b,_)=modes(.644497060673)
    i,j=[int(np.argmin(abs(v-4.10646))) for v in (a,b)]
    t=brentq(gap,.64,.65)
    assert 456711249011/2**40<=t*t<=913422498023/2**41
    (a,U),(b,V)=modes(t)
    u=U[:,i];v=V[:,j];u/=np.linalg.norm(u);v/=np.linalg.norm(v)
    if u@v<0:v=-v
    assert abs(u@v)<.99999
    curve=[]
    for x in np.linspace(.53,.76,151):
        (a0,_),(b0,_)=modes(x)
        curve.append([x,a0[i],b0[j]])
    return dict(eps=t,rate=a[i],cos=u@v,u=u.tolist(),v=v.tolist(),curve=curve)

if __name__=='__main__':
    data=dict(control=native(),ranks={},rivals={},prep={},taper=crossing())
    for n in range(2,9):
        r=[F(2*i+1,2*n) for i in range(n)]
        assert exact(custom(r))==exact(H.Cone3D(n))
        ranks=test(n,r)
        assert ranks==[min(n+k*(n-1),n*(n+1)) for k in range(n+3)]
        data['ranks'][n]=ranks
        print(n,ranks,flush=True)
        if n in [4,6]:
            for other in [[F(5+i,7) for i in range(n)],[F(2**i) for i in range(n)]]:
                assert test(n,other)[:n//2+1]==ranks[:n//2+1]
    for host in H.HOSTS:
        h=host(4)
        data['rivals'][host.__name__]=[len(h.sites),staircase(*exact(h))]
    for n in (4,8):
        h=H.Cone3D(n)
        u=s.Matrix(E.prepare(h,E.PREP_I))-s.Matrix(E.prepare(h,E.PREP_II))
        L,_=exact(h); Q=s.Matrix(E.pooled(h))
        assert Q*u==Q*L*u==s.zeros(4,1)
        sig=Q*L*L*u
        assert any(sig)
        data['prep'][n]=list(sig)
    (root/'data.json').write_text(json.dumps(data,default=str,indent=1)+'\n')
