"""Independent small tests. Supply the Hu source tarball as the only argument."""
import csv, hashlib, io, json, math, sys, tarfile
from fractions import Fraction as F
from itertools import combinations, permutations, product
from pathlib import Path
from math import factorial as fac, prod

def gauges():
    rows = []
    pairs = list(combinations(range(1,6),2))
    for p in permutations(range(1,6)):
        r = [0]*10
        seq = ((0,)+p)*2
        for i in range(3):
            a,b = seq[i:i+3],seq[i+3:i+6]
            ix = pairs.index(tuple(sorted(set(a if 0 in a else b)-{0})))
            r[ix] = (-1)**sum(j>k for t in (a,b) for j,k in combinations(t,2))
        assert sum(map(abs,r))==3
        rows.append(r)
    G = [[sum(r[i]*r[j] for r in rows) for i in range(10)] for j in range(10)]
    assert all(abs(G[i][j])==(36 if i==j else 8) for i,j in product(range(10),repeat=2))
    # Classify by the multiset of unoriented edges, modulo inversion.
    dims = {}
    for n in range(2,8):
        fibres = {}
        for g in permutations(range(n)):
            key = tuple(sorted(tuple(sorted(e)) for e in enumerate(g)))
            fibres.setdefault(key,set()).add(min(g,tuple(map(g.index,range(n)))))
        dims[n]=sum(len(s)-1 for s in fibres.values())
    assert list(dims.values())==[0,0,0,0,10,175]
    return dict(gram=G,dimensions=dims)

def simplex(n):
    # Integer Gram products for nI-J. Verify the pointwise convolution
    # square against Gaussian Wick contraction on the identity row.
    G=list(permutations(range(n)))
    v={g:prod(n*(i==j)-1 for i,j in enumerate(g)) for g in G}
    b=sum(v.values())
    assert b==sum((-1)**j*fac(n)//fac(n-j)*n**(n-j) for j in range(n+1))
    wick = [sum(v[r]*v[tuple(s[i] for i in r)] for r in G) for s in G]
    assert sum(wick)==b*b
    # fraction-free exact positivity on the complement via one deleted coordinate
    if n<=5:
        gap=[[b*(g==h)-v[tuple(g.index(i) for i in h)] for g in G[1:]] for h in G[1:]]
        den=1
        while gap:
            a=gap[0][0]
            assert a>0
            def step(i,j):
                q,r=divmod(a*gap[i][j]-gap[i][0]*gap[0][j],den)
                assert not r
                return q
            R=range(1,len(gap))
            gap=[[step(i,j) for j in R] for i in R]
            den=a
    return str(F(b,n**n)**2)

def bigon():
    cases=0
    for n,k in ((2,1),(2,2),(2,3),(3,1),(3,2)):
        A=[[2+i-j if i!=j else -1 for j in range(n)] for i in range(n)]
        R=range(n)
        M=[r for r in product(range(k+1),repeat=n) if sum(r)==k]
        C=sum(prod(F(A[i][j]**m[i][j],fac(m[i][j])) for i,j in product(R,repeat=2))
              for m in product(M,repeat=n) if all(sum(c)==k for c in zip(*m)))
        assert C*fac(k)**(2*n)==sum(prod(A[i//k][j//k] for i,j in enumerate(p))
                                    for p in permutations(range(k*n)))
        cases+=1
    return cases

def joint():
    # Nonorthonormal basis (a+b,a,b,0). Compute purity in ambient coordinates.
    s=0
    for a,b,c,d in product(range(-3,4),repeat=4):
        if a==b==c==d==0: continue
        Y=[[x+y,x,y] for x,y in [(a+c,b+d),(a,b),(c,d)]]
        T=sum(i*i for r in Y for i in r)
        P=sum(sum(i*j for i,j in zip(r,t))**2 for r in Y for t in Y)
        C=sum(i**4 for r in Y for i in r)
        assert 12*C==T*T+2*P
        assert (4*C==T*T)==(a*d==b*c)
        s+=1
    return s

def hu(path):
    assert hashlib.sha256(Path(path).read_bytes()).hexdigest()=='07e726a96b1f1ef00c28dc34a53c00188a0acdee4a9566592f79a13bf0442212'
    with tarfile.open(path) as tf:
        def data(name):
            rows=csv.DictReader(io.TextIOWrapper(tf.extractfile('data/'+name+'.csv')))
            return [{k:float(v) for k,v in row.items()} for row in rows]
        z=data('hx0_closed_loop_L345')
        e=data('full_L3_Em_hx_scan_hz008')
        x=data('full_L3_A1_crossover_hx028')
        kp=data('hx0_kp30_L5')
    for r in z:
        for q in ['TC','DS']:
            assert abs(r['dS2_'+q+'_Em']-r['S2_'+q+'_Em_C1']+r['S2_'+q+'_Em_C2'])<2e-13
    assert all(abs(r['E0_DS']-r['E0_TC']-r['E0_DS_minus_TC'])<2e-12 for r in e)
    assert all(abs(sum(v for k,v in r.items() if k.startswith('p_'))-1)<1e-12 for r in x)
    return {'rows':list(map(len,[z,e,x,kp])),
            'max_abs_errors_L5':{q:max(abs(r['dS2_'+q+'_Em']-math.log(t)) for r in z if r['L']==5)
                                 for q,t in [('TC',4),('DS',2)]},
            'closest_loop_crossing':min(x,key=lambda r:abs(r['We_C1']-r['Wm_C1']))['hz'],
            'max_abs_real_S2_error':max(abs(r['icpt_S2']+math.log(2)) for r in x),
            'max_abs_KP_error':max(abs(r['gamma_KP_S2']-math.log(2)) for r in kp)}
def stairs():
    # Enumerate every cyclic row interval of length t through N=6.
    rows=[]
    for n in range(2,7):
        R=range(n)
        for t in range(1,n//2+1):
            count=connected=0
            for r in product(R,repeat=n):
                H=[[int((j-a)%n<t) for j in R] for a in r]
                if not all(sum(c)==t and sum(abs(x-c[i-1]) for i,x in enumerate(c))==2 for c in zip(*H)):
                    continue
                count+=1
                adj={}
                for i,j in product(R,repeat=2):
                    for d,e in ((1,0),(0,1)):
                        if H[i][j]!=H[i-e][j-d]:
                            v,w=(i,j),((i+d)%n,(j+e)%n)
                            adj.setdefault(v,set()).add(w)
                            adj.setdefault(w,set()).add(v)
                S={next(iter(adj))}
                while True:
                    T=S.union(*(adj[v] for v in S))
                    if S==T:break
                    S=T
                connected+=S==adj.keys()
            assert count>0 and bool(connected)==(n%t==0)
            rows.append([n,t,count,connected])
    return rows

def profiles():
    # Compare conflict and deletion optima for every labelled simple
    # graph on five vertices. Include the 3-color obstruction K5.
    R=range(5)
    edges=list(combinations(R,2))
    sets=[sum(1<<i for i,(a,b) in enumerate(edges) if c[a]==c[b])
          for c in product(range(3),repeat=5) if c[0]==0]
    hist={}
    for g in range(1<<10):
        mono=min((g&h).bit_count() for h in sets)
        d=min(m.bit_count() for m in range(32) if any(
          g&h&sum(1<<i for i,(a,b) in enumerate(edges) if not ((m>>a|m>>b)&1))==0
          for h in sets))
        assert mono==d
        hist[d]=hist.get(d,0)+1
    return hist

def transition():
    # Ordered-tuple projection checked directly through n=6.
    for n in range(2,7):
        for j in range(n+1):
            v=sum(prod(n*(i==r)-1 for i,r in enumerate(p)) for p in permutations(range(n),j))
            assert v==sum((-1)**s*math.comb(j,s)*math.perm(n-j+s,s)*n**(j-s)
                          for s in range(j+1))
    # Exact squared norms for rational c, total normalized by constant term.
    result={}
    for n in (20,80,320):
        w=F(1)
        S=[F(0),F(0)]
        for j in range(n+1):
            v=sum((-1)**s*math.comb(j,s)*math.perm(n-j+s,s)*n**(j-s) for s in range(j+1))
            assert v>=0
            for i,c in enumerate((F(3,2),F(7,4))): S[i]+=w*v*v*c**(2*j)
            w*=F((n-j)**2,(2*n-j)**2*n*(j+1))
        result[n]=[float(x) for x in S]
    return result
def reverse():
    # n=2, A all ones. Collapse forward sum by multinomial marginals.
    # For l>=20 the sum at level l is at most
    # (12*(2*k/l+1)/(k+1)^2)^l < (1/8)^l by l! >= (l/e)^l.
    out={}
    for k in [16,64,256,1024]:
        R=F(0)
        for l in range(20):
            u=sum(F(math.comb(l,i),math.perm(k+i,i)*math.perm(k+l-i,l-i)) for i in range(l+1))
            a=F(math.perm(2*k+l,l),fac(l))*u*u
            if l==1: assert a==F(4*(2*k+1),(k+1)**2)
            R+=a
        assert 8*12*(2*k+20)<20*(k+1)**2
        out[k]=float(k*(R-1))
    return out

def triangle():
    # Exact rational partial sums, round only to compare with the asymptotic.
    # |m| > 160 contributes at most 162 sum k^m/(m!)^3 for positive m>160.
    # Each Bessel series divided by its first term loses <2/(21!)^2.
    from functools import lru_cache
    @lru_cache(None)
    def factor(r):
        return sum(F(1,fac(h)*math.perm(r+h,h)) for h in range(21))
    out={}
    for k in (8,64,512,4096):
        T=sum(factor(abs(k-m))*factor(abs(m))**3*
              F(fac(k),fac(abs(k-m))*fac(abs(m))**3)
              for m in range(-160,161))*factor(k)**2
        assert F(324*k**161,fac(161)**3)<F(1,10**100)
        q=round(k**(1/3))
        out[k]=float(T)*2*math.pi*math.sqrt(3)*q/math.exp(3*q)
    return out

assert __debug__
print(json.dumps(dict(bai=gauges(),retained={n:simplex(n) for n in range(2,7)},
                      replicated=bigon(),joint=joint(),hu=hu(sys.argv[1]),
                      stairs=stairs(),conflicts=profiles(),relative=transition(),reverse=reverse(),triangle=triangle()),indent=2))
