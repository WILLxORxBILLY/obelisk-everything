"""Independent exact enumeration of legal amplifier banks. No sampling."""
import json,hashlib
from fractions import Fraction as F
from itertools import combinations,product,combinations_with_replacement
from pathlib import Path
assert __debug__
blob=Path('../../complement/contacts.json').read_bytes()
sha=hashlib.sha256(blob).hexdigest()
assert sha=='1fc049363c8e8d5910e180604b70d5e4789986b25c548315b66ea768cdfdb0bb'
banks=json.loads(blob)
def K(A,B):
    d,x,z=A;e,u,v=B
    return 4*(z*u-x*v),4*(z*e-d*v),4*(d*u-x*e)
def norm(P):return P[1]**2+P[2]**2
def legal(P):return P[0]>0 and P[0]**2<=norm(P)<=1
def gain2(P):return 16*(norm(P)-P[0]**2)
def mul(r,P):return tuple(r*x for x in P)
def chord(A,B):return (A[1]-B[1])**2+(A[2]-B[2])**2
def two(r):return (r.numerator&-r.numerator).bit_length()-(r.denominator&-r.denominator).bit_length()
def census(S,budget,closed=False):
    def terms(pairs):
        for A,B in pairs:
            P=K(A,B)
            if P[0]<0:P=mul(-1,P)
            if legal(P) or (closed and P[0]==0 and norm(P)<=1):
                yield P
                if P[0]==0:yield mul(-1,P)
    pair=combinations_with_replacement if closed else combinations
    def contact(X):return list(terms(pair(X,2)))
    a=contact(S)
    ancestry=[(P,H)for H in a for P in terms((X,H)for X in S)]
    b=[P for P,H in ancestry]
    families=[a,b]
    if budget==4:
        families+=[contact(a),list(terms(product(S,b))),list(terms(ancestry))]
    result=[]
    for family in families:
        top=max(map(gain2,family),default=0)
        assert top<1
        result.append([len(family),str(top)])
    return result
def role(S,i,h,j):
    n=len(S)
    eps=1 if n==24 and i in (0,12) else -1
    x=(i+eps)%n;y=(i+eps*h)%n
    X,B,A=S[x],S[i],S[y]
    def cross(P,Q,check=True):
        R=K(P,Q)if eps<0 else K(Q,P)
        if check:assert legal(R)
        return R
    M=cross(X,B);T=B
    b=8*chord(X,B)
    for k in range(1,j+1):
        T=cross(M,T)
        assert T==mul(b**k,B)
    D=cross(A,T)
    a=8*b**j*chord(A,B)
    assert a>1>b>0 and two(a)>0 and two(b)>0
    assert gain2(M)==b*b and gain2(D)==a*a
    assert cross(D,B,False)==mul(a,B) and not legal(mul(a,B))
    assert legal(cross(D,mul(1/a,B))) and not legal(cross(D,mul((1+1/a)/2,B),False))
    assert cross(M,mul(1/a,B))==mul(b/a,B)
    assert not legal(K(B,D)if eps<0 else K(D,B))
    return dict(i=i,X=x,A=y,reflected=eps>0,a=str(a),b=str(b),small=str(b**j),
                gain_orders=[two(a),two(b)],M=list(map(str,M)),D=list(map(str,D)))
def linked(A,B):
    # sin(theta/2) >= 1/4, theta not pi
    return F(1,4)<=chord(A,B)<4
out=dict(sha=sha)
for n,h,j in [(24,3,2),(26,4,2),(50,12,1),(52,13,1)]:
    S=[(F(1),F(x),F(z))for x,z in banks[str(n)]['points']]
    assert all(norm(s)==1 for s in S)
    rr=[role(S,i,h,j)for i in range(n)]
    L=[{i for i,v in enumerate(S)if linked(u,v)}for u in S]
    common=min(len(a&b)for a,b in product(L,L))
    assert common>0
    c=census(S,2+j)
    out[n]=dict(h=h,j=j,rows=rr,dag=2+j,census=c,minimum_common_bridges=common)
    print(n,'DAG',j+2,'candidates',[x[0]for x in c],'minimum bridge count',common)
    if n==26:
        cc=census(S,4,True)
        out[n]['closed']=cc
        print('26 closed counts',[x[0]for x in cc])
Path('bank.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
