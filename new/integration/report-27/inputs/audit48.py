"""Independent 48-d check. SymPy Kronecker solve and integer inertia at selected outer brackets."""
from coherent import s,k,partial,count,term,add,neg
from bloch import sig
from pathlib import Path
import json
def verify():
    it=iter(s.Rational(int(t),10**14) for t in Path('certificates/frame48.txt').read_text().split())
    def mat():
        v=s.zeros(24)
        for i in range(24):
            for j in range(i,24):
                v[i,j]=v[j,i]=next(it)
        return v
    a,y=mat(),mat()
    swap=s.eye(4)[[0,2,1,3],:]
    rows=[]
    for j in range(0,24,4):
        rows.extend([s.eye(24)[j:j+4,:],-swap*a[j:j+4,:]])
    V=s.Matrix.vstack(*rows)
    def ptr(H):
        return sum([H[i:i+4,i:i+4] for i in range(0,48,4)],s.zeros(4))
    R=6*s.eye(16)
    for i in range(0,24,4):
        for j in range(0,24,4):
            v=swap*a[i:i+4,j:j+4]
            R+=k(v,v)
    r=(R.inv(method='DM')*(sig[(1,1),0]/2-ptr(V*y*V.T)).reshape(16,1)).reshape(4,4)
    H=V*(y+k(s.eye(6),r))*V.T
    T=k(s.diag(*[s.Matrix([[0,1],[-1,0]])]*6),swap)
    G=T*H*T.T
    assert V.T*T*V==s.zeros(24) and H==H.T
    K=s.zeros(48)
    for x,z in [(1,1),(-1,1),(1,-1),(-1,-1)]:
        perm=s.eye(4)[[i ^ (2*int(x<0)+int(z<0)) for i in range(4)],:]
        base=s.diag(1,1,z,x)
        u=k(s.diag(base,x*z*base,base),perm)
        assert 2*ptr(u*H*u)==sig[(x,z),0]
        assert 2*ptr(u*G*u)==sig[(x,z),1]
        K+=u*(H+G)*u/4
    blocks=json.loads(Path('certificates/coupled.json').read_text())
    def inertia(M,brackets):
        d=10**21
        A=[[int(s.floor(x*d)) for x in row] for row in M.tolist()]
        out=[]
        for i in range(0,48,2):
            l=int(brackets[i][0])*d//2**76-110
            h=int(brackets[i][1])*d//2**76+110
            assert 48<l<h<d-48
            assert count(A,l)==i and count(A,h)==i+2
            out.extend([term(s.Rational(l-48,d),s.Rational(h+48,d))]*2)
        return add(*out)
    lo,hi=add((1,1),neg(inertia(H+G,blocks['spectra'][0])),inertia(K,blocks['spectra'][1]))
    print('independent marginal solve and 96 inertia counts passed')
    print('cost in 1e-12 bits',s.floor(lo*10**12),s.ceiling(hi*10**12))
    assert hi<s.Rational(1270541306944,10**12)
if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    verify()
