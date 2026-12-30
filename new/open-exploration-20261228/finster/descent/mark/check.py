"""Report 29 exact controls. Native F18 output, count intervals and moment ranks."""
from pathlib import Path
import csv, io, json, os, subprocess, sys
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
if not __debug__:raise SystemExit("assertions required")
write=sys.argv[1:]==['--write']
assert write or len(sys.argv)==1
def emit(name,rows):
    s=io.StringIO()
    csv.writer(s,lineterminator='\n').writerows(rows)
    if write:Path(name).write_text(s.getvalue())
    else: assert Path(name).read_text()==s.getvalue(),name
    print('PASS',name,len(rows)-1,'rows')
x,y,z=F(3,8),F(-1,8),F(5,8)
A,B=F(3,28),F(1,28)
def mode(k):return z**k
def dual(k):
    from sympy import Matrix
    t=mode(k)
    idx=(0,2,4 if k==4 else 3)
    M=Matrix([[1,x**n,y**n] for n in idx])
    a,b,c=map(F,M.inv()*Matrix([t**n for n in idx]))
    p=tuple(map(F,M.T.inv()*Matrix([1,A,B])))
    assert min(p)>0
    orient=1 if k<=2 else -1
    for n in range(7):
        v=orient*(a+b*x**n+c*y**n-t**n)
        assert v>=0 and (not v)==(n in idx)
    bound=orient*a-abs(b)*x**7-abs(c)*abs(y)**7-t**7
    assert bound>0
    assert a+b*A+c*B==sum(q*t**n for q,n in zip(p,idx))
    return [k,t,''.join(map(str,idx)),*p,a,b,c,bound,a+b*A+c*B]
duals=[dual(k) for k in range(1,5)]
emit('duals.csv',[['k','t','counts','p0','p2','plast','a','b','c','tail_gap','value'],*duals])
rows=[['k','ind_lo','ind_hi','shared_lo','shared_hi','shared_lo_attained','shared_hi_attained']]
for i in range(1,33):
    u=z**i
    q=(3+8*u)/56
    r=duals[i-1][-1] if i<=4 else F(3,112)+4*u*u/7
    l,h=(q,r) if i<=2 else (r,q)
    a,b=F(1,7)**i,F(4,13)**i
    assert l<h and (b<l if i>=2 else (a,b)==(l,h))
    rows.append([i,a,b,l,h,int(3<=i<=4),int(i<=2)])
emit('moments.csv',rows)
assert rows[2][3]==F(7,64) and rows[2][4]==F(3301,28672)
assert rows[2][3]-rows[2][2]==F(159,10816)
reg=[['source','endpoint','attained','omega','collision','mismatch','S','T','price']]
for name,w in [('independent',rows[2][1:3]),('shared_count',rows[2][3:5]),('retained_frame',[F(1),F(1)])]:
    for i,u in enumerate(w):
        h=5*(1-u)/6
        S,T=F(1,80)+11*h/400,F(9,80)+h/20
        reg.append([name,['low','high'][i],int(i or name=='retained_frame'),u,(1+2*u)/15,h,S,T,S+F(7,172)*T])
emit('regimes.csv',reg)
r=subprocess.run([os.environ['B'],'run','../../frames/Stars.obl'],text=True,capture_output=True,check=True)
q=json.loads(r.stdout)['payload']['result']
assert q['all_satisfied']
values=q['values']
turns=[sum(b<<k for k,b in enumerate(word)) for word in zip(*(values['c'+str(i)] for i in (2,1,8,4)))]
assert len(turns)==240
def move(h,x):return turns[15*h+x-1]
def meets(x,y):return x!=y and move(x,y)!=y
X=range(1,16)
stars=[set(s) for s in combinations(X,5) if all(meets(*p) for p in combinations(s,2))]
assert len(stars)==6
for h in range(16):
    f=[stars.index(set(move(h,k) for k in s)) for s in stars]
    assert sorted(f)==list(range(6))
    for k in X:
        assert (move(h,k)==k)==(k==h or h==0 or not meets(h,k))
edges={k:tuple(i for i,F in enumerate(stars) if k in F) for k in X}
assert set(edges.values())==set(combinations(range(6),2))
def colour(i,j):
    return i if j==5 else 3*(i+j)%5
color={k:colour(*v) for k,v in edges.items()}
assert all({color[k] for k in s}==set(range(5)) for s in stars)
initial=sorted(stars[0])
assert initial==[1,2,7,11,15]
# Derive the silent transition from turns, then propagate labelled angular and J rows.
matchings={frozenset([a,b,a^b]) for a,b in combinations(X,2) if not meets(a,b)}
assert len(matchings)==15
def dim(W):return (1+len(W.intersection({1,4,5}))).bit_length()-1
L={}
for M in matchings:
    c=Counter()
    for h in range(16):
        W=frozenset(move(h,x) for x in M)
        assert W in matchings
        c[dim(W)]+=1
    assert L.setdefault(dim(M),c)==c
f=[1,0,0,0,0,0]
v=[0,0,1]
for n in range(14):
    assert sum(v)==sum(f)==16**n
    # Collision for two fresh histories at n, by native edge probabilities.
    assert sum(F(f[i]+f[j],5*16**n)**2 for i,j in edges.values())==(1+2*z**(2*n))/15
    if n==0:d=[F(0)]*3
    if n<=3:d=[a+F(b,16**n)*F([3,0,24,64][n],91) for a,b in zip(d,v)]
    f=[sum(f[j] for j,s in enumerate(stars) for h in range(16) if {move(h,x) for x in s}==stars[i]) for i in range(6)]
    v=[sum(v[j]*L[j][i] for j in range(3)) for i in range(3)]
assert d==[F(3,7),F(3,7),F(1,7)]
emit('colours.csv',[['profile','star0','star1','colour']]+[[k,*edges[k],color[k]] for k in X])
for n in (3,4,5):
    marg=[Counter() for i in range(5)]
    full=[Counter() for i in range(5)]
    for s in stars:
        for v in product(s,repeat=n):
            h=sum(color[x] for x in v)%5
            marg[h][v[:-1]]+=1
            full[h][v]+=1
    assert all(m==marg[0] for m in marg)
    assert len(set().union(*full))==sum(map(len,full))
    assert all(sum(c.values())==6*5**(n-1) for c in full)
print('PASS native 240 turns, exact dimension target and collision identities, five incompatible full batches at lengths 3,4,5')
def nodes(m,r):
    D=2**m
    lam=[F(2*D//(2**i)-2**i+1,2*D) for i in range(m+1)]
    z,w=F(D+1,2*D),F(D-1,2*D)
    return sorted(set(x*z**i*w**j for x in lam for i in range(r+1) for j in range(r-i+1 if m>=3 else 1)))
table=[['m','r','rank','known_cap','detect_cap','first_duplicate_count']]
for m,r in product(range(2,17),range(9)):
    d=len(nodes(m,r))
    expected=3*(r+1) if m==2 else (m+1)*(r+2)*(r+1)//2-r*(r+1)//2
    assert d==expected
    if r<=3 and m<=6:
        seq=[1]+[0]*20
        for a in nodes(m,r):
            for i in range(1,len(seq)):seq[i]+=a*seq[i-1]
        assert min(seq)>0
    table.append([m,r,d,d-1,d-2,0 if m==2 else r*(r+1)//2])
emit('hierarchy.csv',table)
print('PASS node ranks for m=2..16 and r=0..8, initial tail signs m=2..6 r=0..3')
