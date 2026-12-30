"""Integer controls, rational two-vector Gram identities, and noncommuting volume checks."""
import sys,json
from pathlib import Path
from fractions import Fraction as Q
from itertools import product
from math import comb
from sympy import Matrix,diag,eye,Rational as R

def export(k,x):
    p=Path('certificates/'+k+'.json')
    s=json.dumps(x,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s

def pair(h,h0,g):
    assert 0<h0<h<g<=1
    z=(g+h-2*h0)/(2*(1-h0))
    j=h0+(h-h0)/z
    assert 0<z<1 and h0<j<1
    # all six Gram entries of (s,i), including the unused complementary gate
    def dot(s,i,t,k):
        return (1-z)*(1-(s!=t)*h0)+(-1)**(i+k)*z*(1-(s!=t)*j)
    for s,i,t,k in product(range(2),repeat=4):
        v=dot(s,i,t,k)
        assert v==dot(t,k,s,i) and -1<=v<=1
        if i==k:assert v==1-(s!=t)*h
        if i==s and k==t:assert v==1-(s!=t)*g
    return z,j
table=[]
for n in range(3,22):
    for x,y,z in __import__('itertools').combinations(range(1,n+1),3):
        pair(Q(y,n),Q(x,n),Q(z,n))
for u in range(1,17):
    h=Q(1,2**(u+2))
    h0=h*Q(63,64)
    g=h+Q(1,16)
    z,j=pair(h,h0,g)
    table.append(list(map(str,[h,h0,g,z,j])))
# Exact small routing variant with F(H) = H + 1/8.
# Run all route traces and rederive H from the erased list of gate dates.
T=8
alpha=Q(31,32)
H0=Q(1,1024)
def advance(t,H):
    z,j=pair(alpha**t*H,alpha**(t+1)*H,alpha**(t+1)*(H+Q(1,8)))
    return z,j/alpha**(t+1)
seen={}
def trace(t,g,events,H):
    if H>=Q(1,2):
        assert 2*(1-alpha**t*H)**2<1
        return 1
    h=H0
    count=0
    for date,past in events:
        h+=(past-count)*Q(1,8)
        _,h=advance(date,h)
        count=past
    h+=(g-count)*Q(1,8)
    assert h==H==seen.setdefault((t,g,events),H)
    if t==T:return 1
    z,j=advance(t,H)
    return 1+trace(t+1,g,events,H)+trace(t+1,g,events+((t,g),),j)+trace(t+1,g+1,events,H+Q(1,8))
routes=trace(1,0,(),H0)
# Cropped determinant on rotated bases. x=e^-a, y=e^-u, b=e^-b.
cases=[]
for k in [7,12,18]:
    x,y,b=R(1,2**k),R(1,2**(4*k)),R(1,2**(2*k))
    for u,v,w in [(3,4,5),(5,12,13),(8,15,17)]:
        rot=Matrix([[u,-v],[v,u]])/w
        for lam in [R(1,2),R(1,4),R(1,8)]:
            A=diag(y,lam)
            P=A+rot*diag(3*b,2*b)*rot.T
            assert P*A!=A*P and P[0,0]>=b
            def det(K):return (K+y*eye(2)).det()/(K+x*eye(2)).det()
            ratio=det(P)/det(A)
            assert ratio>=x*b/(6*y)>1
            cases.append([k,u,v,w,str(lam),str(ratio)])
assert 76*6*100+3*5*100<100*5*100
export('precision',dict(gram=table,volume=cases,routes=routes,labels=len(seen)))
print(sum(comb(n,3) for n in range(3,22)), 'Gram triples,',routes,'routing prefixes,',len(seen),'active labels,',len(cases),'noncommuting comparisons')
