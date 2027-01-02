"""Cross-check the residue formula and the path support against v6 itself."""
import sys,math,json
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from arena import exact,H,s
from repair import params
from prefix import prefix as proven
def data(n):
    K=n-1
    b=n//(n&-n)
    overlaps=[(math.gcd(2*i+1,n)-1)//2 for i in range(n)]
    d=sum(overlaps)-(b-1)//2
    deficit=d+(K+n//2-1 if n%2==0 else 0)
    binary=(1 if n==2 else n-max(2,b//2)) if n%2==0 else n-max(overlaps[:n//2])
    prefix=binary+int(n%2 and binary<n)
    w=params(n)
    prime=n%2==1 and not d
    terminal=1+d//2 if n%2 else n+deficit-1
    if n%2:prefix=max(prefix,proven(n))
    if prime or n==9:prefix=n+1;terminal=1
    a=(n&-n).bit_length()-1
    linear=2*n+2+((n+1)//8 if n!=7 else 0) if n%2 else 2*K+(b//2)*((a+5)//3)+(a+4)//2+3*n//2-1
    assert linear<=4*n
    return dict(n=n,prime=prime,fast=w["fast"],linear=linear,terminal=terminal,odd=b,overlaps=overlaps,d=d,binary=binary,deficit=deficit,prefix=prefix,
                latest=min(w["short"],linear,n+1+terminal,n*n-(n//2)*(n-2)),N=n*(n+1))
def test(n):
    h=H.Cone3D(n);A,R=exact(h)
    D=s.diag(*[s.Rational(4*n*h.vol[v]) for v in h.sites])
    C=D.inv()*A*D
    # twice original read on densities for the common integer scaling
    Y=R*D
    assert all(v.q%2 for v in list(Y)+list(C))
    g=[i for i,(_,a,b) in enumerate(h.sites) if a!=b]
    T=C.extract(g,g).applyfunc(lambda x:int(x.p)%2)
    m=s.Matrix(n,len(g),lambda i,j:int(i==h.sites[g[j]][1]))
    D=s.zeros(n)
    for k in range(n-1):
        v=s.eye(n)[:,k+1]-s.eye(n)[:,k];D+=v*v.T
    U=Y[:,g]
    assert (U*T-D*(U+m))%2==s.zeros(n,len(g))
    # compare F2 path block nullities with the formula
    def bits(M):
        return [sum((int(x.p)%2)<<j for j,x in enumerate(row)) for row in M.tolist()]
    cols=bits(T)
    block=bits(U)
    piv={}
    f=data(n)
    for k in range(n):
        for z in block[:-1]:
            while z:
                i=z.bit_length()
                if i not in piv:
                    piv[i]=z;break
                z^=piv[i]
        if k+1<=(f['binary'] if n%2 else n//2):assert len(piv)==(k+1)*(n-1)
        def step(z):
            h=0
            while z:
                i=(z&-z).bit_length()-1
                h^=cols[i];z^=1<<i
            return h
        block=list(map(step,block))
    if n%2:assert len(piv)==n*(n-1)-f['d']
    else:assert len(piv)>=n*(n-1)-f['d']-n+1
    for d in range(3,n+1,2):
        if n%d:continue
        S=[i for i in range(n) if (2*i+1)%d==0]
        assert len(S)==n//d and all((i^1)<n and (i^1) not in S for i in S)
if __name__=='__main__':
    for n in range(3,20):test(n)
    (here/'stairs.json').write_text(json.dumps([data(n) for n in range(3,130)],separators=(',',':'))+'\n')
    print('residue identity and ranks cross-checked on original hosts through 19')
