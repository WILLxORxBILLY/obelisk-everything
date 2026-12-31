"""Directed independent replay. No quartic, product spectrum or Graeffe recursion."""
from itertools import combinations,permutations,product
import csv
from mpmath import iv
if not __debug__:raise RuntimeError
iv.dps=120
T=iv.mpf
def mat(k):
    z=iv.zeros(4)
    for j in range(4):
        if k==4:z[j,j]=(-1)**j.bit_count()
        else:
            m=2 if k<2 else 1
            z[j^m,j]=(-1 if k>=2 and j&2 else 1)*(iv.mpc(0,-1 if m&j else 1) if k%2 else 1)
    return z
G=[mat(k) for k in range(5)]
def spin(s):
    aa,bb,cc,dd,_=gs=[v*(1 if u=='+' else -1) for u,v in zip(s,G)]
    return iv.eye(4)+sum(gs,iv.zeros(4))/iv.sqrt(2)+iv.mpc(0,1)*(aa-bb)*(cc-dd)/200
def exterior(Z,k):
    labels=list(combinations(range(4),k))
    def determinant(a,b):
        c=0
        for p in permutations(b):
            t=(-1)**sum(x>y for x,y in combinations(p,2))
            for u,v in zip(a,p):t*=Z[u,v]
            c+=t
        return c
    return iv.matrix([[determinant(b,c)for c in labels]for b in labels])
def power(Z):
    C=[exterior(Z,k)for k in range(1,5)]
    for n in range(1,11):
        C=[U*U for U in C]
        if n<3:continue
        z=[T(0)]
        for U in C:z.append(iv.ln(abs(sum(U[k,k]for k in range(U.rows)))))
        # Enumerate all break patterns with strictly decreasing slopes.
        ok=[]
        for mask in range(8):
            p=[0]+[j for j in range(1,4) if mask>>(j-1)&1]+[4]
            r=[]
            for x,y in zip(p,p[1:]):
                t=(z[y]-z[x])/(y-x)
                if r and not r[-1]>t:break
                if any(not z[j]<z[x]+(j-x)*t for j in range(x+1,y)):break
                r.extend([t]*(y-x))
            if len(r)==4:ok.append(r)
        assert len(ok)==1
        r=[iv.exp(a/(2**n)) for a in ok[0]]
        yield T('.035')*sum(v*v for v in r)+T('.045')*sum((u-v)**2 for u,v in combinations(r,2))
names=[''.join(x)for x in product('+-',repeat=5)if x.count('-')%2==0]
base=spin(names[0])
prices=[list(power(base*spin(s)))for s in names]
curves=list(csv.reader(open('curve.csv')))[1:];modes=list(csv.reader(open('modes.csv')))[1:]
tests=list(csv.reader(open('../../survivors/fourier/example.csv')))[1:]
assert len(curves)==8 and len(modes)==128 and [r[0]for r in tests]==names
for j,(m,N,al,ah,lo,hi,old,other,wmin)in enumerate(curves):
    assert int(m)==j+3 and int(N)==2**int(m)
    t=1-T(34)/int(N)**2
    V=[p[j]for p in prices]
    s=sum(V)/16
    assert T(al)<s<T(ah)
    assert T(lo)<s*t<T(lo)+T('4e-16')
    assert T(hi)-T('4e-16')<s/t<T(hi)
    for bound,k in [(old,-2),(other,-1)]:
        y=sum(T(row[k])for row in tests)/(16*10**28)
        assert T(bound)<y and y+T('3e-28')<T(bound)+T('4e-16')
    ws=[]
    for i,r in enumerate(modes[j*16:j*16+16]):
        nn,ss,l,h,b,e=r;assert ss==names[i] and nn==m
        walsh=sum(a*(-1)**sum(u==v=='-'for u,v in zip(ss,name)) for a,name in zip(V,names))
        assert T(l)<V[i]<T(h) and T(b)<walsh<T(e)
        if i:ws.append(t*walsh)
        v=T(tests[i][-3])/10**28
        assert V[i]*t<v and v+T('3e-28')<V[i]/t
    assert all(q>T(wmin)for q in ws) and any(q<T(wmin)+T('4e-16')for q in ws)
print('Exterior powers of the actual Pauli products passed. 128 prices, 128 Walsh entries, 8 curves checked against the directed 88 ledger.')
