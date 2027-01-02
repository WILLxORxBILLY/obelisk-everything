"""Cross-check the residue formula and the path support against v6 itself."""
import sys,math,json
from pathlib import Path
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
from arena import exact,H,s
from repair import params
from prefix import prefix as proven
known={r['n'] for r in json.loads((here/'carry.json').read_text())}
for r in json.loads((here/'residual.json').read_text()):
    if len(r.get('smith',[]))==r['eta']:known.add(r['n'])
known.update(r['n'] for r in json.loads((here/'boundary_records.json').read_text()) if len(r['smith'])==r['eta'])
transfer=json.loads((here/'transfer.json').read_text())
eta={r['n']:r['defect'] for r in transfer['odd']}
eta.update({int(p)**2:v for p,v in transfer['prime_squares'].items()})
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
    if n in eta:terminal=min(terminal,1+eta[n])
    if b==1 and n>=4:
        q=next(s for s in range(n.bit_length()+5) if 2*s+(s+1)//2>=n.bit_length()+4)
        prefix=max(prefix,n-1)
        deficit=min(deficit,q-1)
        terminal=min(terminal,n//2+q)
    if n%2:
        for p in (3,5,7,11,13,17,19):
            v=n
            while v%p==0:v//=p
            if v==1:prefix=max(prefix,n-1)
    late=w["short"]
    if n%2 and not prime:
        late-=1
        factors=s.factorint(n)
        triple=len(factors)==2 and factors.get(3)==1
        if len(factors)==1 or triple or sum(factors.values())==2:
            late=n+2
            w["fast"]=n
        if triple and sum(factors.values())==2:prefix=max(prefix,n)
    fixed=prime or n in known or eta.get(n)==0
    if fixed:prefix=n+1;terminal=1
    if prefix>=n:deficit=0
    a=(n&-n).bit_length()-1
    linear=2*n+2+((n+1)//8 if n!=7 else 0) if n%2 else 2*K+(b//2)*((a+5)//3)+(a+4)//2+3*n//2-1
    assert linear<=4*n
    return dict(n=n,fixed=fixed,prime=prime,fast=w["fast"],linear=linear,terminal=terminal,odd=b,overlaps=overlaps,d=d,binary=binary,deficit=deficit,prefix=prefix,
                latest=min(late,linear,n+1+terminal,n*n-(n//2)*(n-2)),N=n*(n+1))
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
    assert all(data(n)['fixed'] for n in range(3,130,2))
    print('residue identity and ranks cross-checked on original hosts through 19')
