"""Fixed mixtures. Exact ranks and two coercivity inequalities."""
from chart import *
from pencil import piv
import sympy as sp
def pd(M):
    # Fraction-free symmetric elimination. Test each leading principal minor.
    v=M.tolist();last=1
    for k in range(len(M)):
        d=v[k][k];assert d>0
        for i in range(k+1,len(M)):
            row=v[i];f=v[k][i]
            for j in range(i,len(M)):
                row[j],e=divmod(row[j]*d-f*v[k][j],last);assert not e
        last=d
def kernel(X):
    T=sp.Matrix(X.tolist())
    a=[]
    for v in T.nullspace():
        r=sp.ilcm(*[c.q for c in v])
        a.append([int(i*r)for i in v])
    V=np.array(a,dtype=np.int64).reshape(-1,135)
    assert abs(V).max(initial=0)<10**7
    assert not (X@V.T).any() and len(piv(V))==len(V)
    return V
def check():
    data=[];stable=np.ones((1,135),dtype=np.int64)
    for j,(single,z)in enumerate(labels()):
        X=signs[z];h=kernel(X)
        assert len(piv(X))+len(h)==135
        if j:
            assert not (D@h.T).any()
            r=len(piv(D))
            if j in (5,6):
                A=np.vstack([stable,h])
                assert r+len(A)==135 and not (D@A.T).any() and len(piv(A))==len(A)
                if j==5:
                    odd=[6,9,15,18,20,24,25,26,28,30,31]
                    idx=[E.index(x)for x in odd]
                    assert not h[:,idx].any()
                    assert (R[idx[0]]==R[idx[1:]].sum(0)).all()
                    null=h.tolist()
                pd(D.T@D+A.T@A*100-(6 if j==5 else 23)*np.eye(135,dtype=np.int64))
            else:assert len(kernel(D.T@D))+r==135
        else:r=0
        data.append([j,len(single),len(z),len(piv(X)),r])
        D=np.vstack([X[:,v]-X for v in per.values()])
    assert [s[-1]for s in data]==[0,3,21,57,101,130,134]
    assert 6*(260000000)**2 > 992*11*(900*49*135)**2
    print('Budget, single and joint label counts, full and displacement ranks',data)
    print('Fixed mixture spectral floors 6 and 23, signed eleven-term dependence.')
    Path('data/balance.json').write_text(json.dumps(dict(profile=data,odd=odd,null=null))+'\n')
if __name__=='__main__':check()
