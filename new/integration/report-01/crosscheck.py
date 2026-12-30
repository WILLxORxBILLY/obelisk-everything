"""SymPy marginal reconstruction and independent integer LDL / log-series checks."""
from pathlib import Path
from coherent import s,k,sig,bounds,add,neg,partial
from bloch import S,B,m
def blocks():
    v=list(map(int,Path('certificates/mix32.txt').read_text().split()))
    def u(offset):
        a=s.zeros(8)
        for i in range(8):
            for j in range(i,8):
                a[i,j]=a[j,i]=s.Rational(v[offset],10**13)
                offset+=1
        return a
    swap=s.eye(4)[[0,2,1,3],:]
    J=s.diag(*[s.Matrix([[0,1],[-1,0]])]*2)
    T=k(J,swap)
    vs=[];hs=[];U=[]
    mat=s.zeros(16)
    for start in [0,72]:
        a=u(start)
        # explicit coordinates instead of the Lagrangian embedding
        q=s.eye(8)[:4,:].col_join(-swap*a[:4,:]).col_join(s.eye(8)[4:,:]).col_join(-swap*a[4:,:])
        vs.append(q)
        U.append(u(start+36))
        hs.append(q*U[-1]*q.T)
        for i in range(0,16,4):
            for j in (0,4):
                r=q[i:i+4,j:j+4]
                mat+=k(r,r)
    diff=sig[(1,1),0]/2-partial(hs[0])-partial(hs[1])
    fix=(mat.inv(method='DM')*diff.reshape(16,1)).reshape(4,4)
    H=[q*(y+s.diag(fix,fix))*q.T for q,y in zip(vs,U)]
    G=[T*h*T.T for h in H]
    for i in (0,1):
        assert H[i]*G[i]==s.zeros(16)
    M=[h+g for h,g in zip(H,G)]
    K=[s.zeros(16),s.zeros(16)]
    X=s.Matrix([[0,1],[1,0]])
    for z in m:
        a,b=z
        t=k(s.diag(1,1,b,a),k(X**int(a<0),X**int(b<0)))
        for i,y in enumerate([H,G]):
            assert 2*sum((partial(t*h*t) for h in y),s.zeros(4))==sig[z,i]
        for i in (0,1):K[i]+=t*M[i]*t/4
    return M,K
if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions required')
    M,K=blocks()
    z=add((1,1),*[bounds(q) for q in K],*[neg(bounds(q)) for q in M])
    print('independent 32-d interval in 10^-12 bits',s.floor(z[0]*10**12),s.ceiling(z[1]*10**12))
    assert z[0]>s.Rational(1270541822926,10**12) and z[1]<s.Rational(1270541822927,10**12)
