"""Exact basis and dual search for worst absolute error, six-bin endpoint fixture."""
from walk import *
def analyse(M,parity):
    J=[i for i,(a,b) in enumerate(cuts(5)) if (a+b)%2==parity]
    L=[(t,i) for t in (2-parity,4-parity) for i in range(5)]
    A=S.Matrix.vstack(*[M[t][i,J] for t,i in L])
    d=len(J);best=[None]*d
    def norm(v):return sum(abs(q) for q in v)
    options=[]
    for b in combinations(range(10),d):
        B=A[list(b),:]
        if B.det()==0:continue
        I=B.inv();row=[norm(I[j,:]) for j in range(d)]
        for j,r in enumerate(row):
            if best[j]==None or r<best[j][0]:best[j]=(r,b,list(I[j,:]))
        counts=sum(k<5 for k in b)
        if max(counts,d-counts)<=3:options.append((max(row),b,j))
    dual=[]
    for j,(r,b,z) in enumerate(best):
        # Seek a feasible signed vector of gain r. Split each variable into two nonnegative parts.
        D=A.col_join(-A);D=D.row_join(-D).row_join(S.eye(D.rows))
        table=D.tolist()+[[int(k==j)-int(k==d+j) for k in range(D.cols)]]
        plan,neg=old.simplex(table,[1]*D.rows+[r])
        assert plan and not neg
        v=S.Matrix([plan.get(i,0)-plan.get(i+d,0) for i in range(d)])
        assert max(map(abs,A*v))==1 and v[j]==r
        dual.append(dict(k=J[j],norm=r,taps=[L[q] for q in b],weights=z,v=list(v)))
    opt,b,_=min(options)
    return dict(parity=parity,J=J,dual=dual,full=max(r[0] for r in best),best=opt,taps=[L[q] for q in b],count=len(options))
def run():
    M,G=audit(6,6)
    z=G.inv()
    gain=[sum(map(abs,z[j,:])) for j in range(10)]
    assert max(gain)==384
    a,b=[analyse(M,k) for k in [0,1]]
    # Is there a better choice of three installed cuts? At most three per tick.
    scores=[]
    for I in combinations(range(5),3):
        L=[(t,i) for t in range(1,5) for i in I]
        for sub in combinations(L,10):
            if sum(t%2 for t,i in sub)!=6:continue
            X=S.Matrix.vstack(*[M[t][i,:] for t,i in sub])
            if not X.det():continue
            Y=X.inv()
            scores.append((max(sum(map(abs,Y[j,:])) for j in range(10)),sub))
    u,l=min(scores)
    save('margin',dict(installed=gain,parts=[a,b],bestFixed=u,fixed=l,count=len(scores)))
    print('Sharp gains for all taps, scheduled, fixed sites and installed',
      max(a['full'],b['full']),max(a['best'],b['best']),u,max(gain))
if __name__=='__main__':run()
