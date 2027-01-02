"""Integer reconstruction of both programmed banks and all normalized split fibers."""
from fractions import Fraction as Q
from pathlib import Path
from collections import Counter
from itertools import product
import json,csv,sys,math
import numpy as np
sys.path.insert(0,'../28')
import rigidity as bank

def matrices(A,E,B,H):
    assert sorted(A+E)==list(range(1,256))
    data={}
    for name,I in [('odd',A),('even',E)]:
        n=len(I)
        J=np.ones((n,n),dtype=np.int64)
        D=np.eye(n,dtype=np.int64)
        C=B[np.ix_(I,I)]
        T=H[I,:]
        assert np.array_equal(T@T.T,256*D)
        d=56 if n==120 else 64
        assert (C.sum(0)==d).all() and np.array_equal(C@C,32*D+(-4 if n==135 else 4)*C+(32 if n==135 else 24)*J)
        U=T.sum(0)
        K=H[A,:].sum(0)
        assert (120*(T*(C@T)).sum(0)==d*n*K).all()
        P=np.zeros_like(C)
        if n==135:
            # Projector scaled by 1620. F_0 = J/135 + P/(1620*400)
            P=135*(4*D-C)+60*J
            assert np.array_equal(P@P,1620*P) and np.array_equal(C@P,-8*P)
            assert np.trace(P)==1620*50 and (P@T[:,A]==0).all()
            assert ((T[:,E]*(P@T[:,E])).sum(0)*135==1620*256*50).all()
            assert np.count_nonzero(U[1:]**2*225!=n*n)==135
        prob=U**2*(1620*400)+(T*(P@T)).sum(0)*n
        assert (prob*120**2==K*K*n*n*(1620*400)).all()
        # Verify full effect spectra on the constants and the two other summands.
        specs=[]
        for eig,mult,ret in ([(56,1,1),(8,35,0),(-4,84,0)] if n==120 else [(64,1,1),(4,84,0),(-8,50,Q(1,400))]):
            m=Q(d+eig,2*d)
            assert 0<=ret<=m<=1
            specs.append([eig,mult,str(ret),str(m-ret),str(1-m)])
        data[name]=specs
    # Both classes of normalized fiber. Use a quaternion block to clear sqrt(63).
    pairs=[[(i,j) for i in E if (j:=i^t) in A] for t in range(256)]
    assert not pairs[0] and sum(map(len,pairs))==135*120
    assert all(len(pairs[t])==64-int(t in A) for t in range(1,256))
    L=np.array([[7,-3,-2,-1],[3,7,-1,2],[2,1,7,-3],[1,-2,3,7]],dtype=np.int64)
    assert (L.T@L==63*np.eye(4,dtype=int)).all()
    rows=[]
    for group in np.array(A).reshape(-1,4):
        W=L.T@H[group,:]
        assert (L@W==63*H[group,:]).all()
        rows.extend(W)
    rows.extend(8*H[E,:])
    R=np.array(rows)
    assert (R.T@R==H[A,:].T@H[A,:]*(H[E,:].T@H[E,:])).all()
    # The first equality compares 65,536 pairs including phases.
    assert (R.sum(1)==0).all() and (R@R.T==np.diag([63*256]*120+[64*256]*135)).all()
    for i in bank.E:
        p=np.arange(256)^(i*B[i])
        assert (H[np.ix_(p,p)]==H).all()
        assert (R[:,p].T@R[:,p]==R.T@R).all()
    data.update(quaternion=L.tolist(),multiplicity=list(map(len,pairs)),degeneracy=[len(A),len(E)])
    return data

def analytic():
    # Upper bounds by rational comparisons, even for the square roots.
    c=Q(1,225);eps=Q(1,10**8);p=c+eps
    assert Q(142,10**6)**2>2*eps and Q(67,1000)**2>p
    mu=p+Q(142,10**6)
    assert 256*255*mu**2-1<Q(38,100)
    assert Q(62,100)**2>Q(38,100) and Q(88,100)**2>Q(76,100)
    assert 255*p*p<Q(51,10000)<Q(12,100)*Q(43,1000)
    assert p*(1+254*(Q(67,1000)+Q(1,10000)))<Q(81,1000)
    assert Q(81,1000)+3*eps<Q(38,100)*Q(22,100)
    assert eps+Q(8,10000)<Q(29,1000)**2 and p+Q(8,10000)<Q(73,1000)**2
    assert Q(12,10000)*255<Q(89,100)
    for l in (120,135):
        m=256-l
        assert c*(m-1)+c*c*l*m<1
    rows=[]
    for r in range(3,13):
        s=2**r;n=s*s
        c=Q(1,(s-1)**2);v=n*(n-1)*c**2-1
        b=c*(1+Q(n-2,s-1))
        assert v<(1-b)**2+(2-b)**2/(n-2) and v+2*(n-1)*c*c<1
        assert (n-1)**2*c**3<1 and (n-1)**2<Q((s+1)**4)
        t=s//2;k=t*t
        assert [(A,B,C,D)for A,B,C,D in product([-1,1],repeat=4)
                if t*(2-(k-1)*A-(k-t)*B)==(t+1)*(2-(k+t-2)*C-k*D)]==[(-1,1,-1,1)]
        for sig in (1,-1):
            a=(n-sig*s)//2;cap=Q(1,(s-sig)**2)
            vals=[math.ceil(n/(1+(n-1)*cap**h))for h in (1,2,3)]
            assert vals==[a,n-(sig==1),n]
            rows.append([2*r,sig,n,str(cap),*vals,n])
    with open('data/ranks.csv','w',newline='')as f:
        z=csv.writer(f,lineterminator='\n')
        z.writerow(['rank','type','labels','cap','one','two_staged','three','two_same'])
        z.writerows(rows)
if __name__=='__main__':
    ground=bank.verify()
    H=1-2*np.array(bank.B,dtype=np.int64)
    assert (H@H==256*np.eye(256,dtype=int)).all()
    data=matrices(bank.O,[i for i in range(1,256)if not bank.Q[i]],np.array(bank.B),H)
    analytic()
    data.update({k:ground[k] for k in ['rows','odd','tree','orbits','K']})
    Path('data/panel.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
    print('Two exact spectra, 65536 Gram entries, all 255 fibers, calibrated correction, 20 size rows and robust inequalities.')
