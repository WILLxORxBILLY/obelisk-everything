"""Independent integer interpolation, Sturm sign, ordered permutation and convex reconstruction."""
import csv,itertools as it
from math import comb
from flint import fmpz_mat as Mat,fmpq_poly as P,fmpq as Q
if not __debug__:raise SystemExit(1)
def csvrows(file):return list(csv.DictReader(open(file+'.csv')))
X=P([0,1]);r=Q(1,5)
def sg(v):return int(v>0)-int(v<0)
def count(p,a,b):
    if p.degree()<1:return 0
    assert p(a)*p(b)
    chain=[p,p.derivative()]
    while True:
        t=-(chain[-2]%chain[-1])
        if not t:break
        chain.append(t)
    def jumps(u):
        z=list(filter(None,(sg(f(u)) for f in chain)))
        return sum(a*b<0 for a,b in zip(z,z[1:]))
    return jumps(a)-jumps(b)
def pos(f,a,b):
    assert f(a)>0 and f(b)>0
    assert count(f,a,b)==0
def psd(edges,size,a,b):
    for p in coefficients(edges,size):
        while p(a)==0:p//=X-a
        while p(b)==0:p//=b-X
        pos(p,a,b)
def coefficients(edges,size=6,gap=0):
    # interpolate e_i((1+5L)(G+gap/200 I)) * 200^i
    m=2*size
    cards=[]
    for k in range(m+1):
        arr=[]
        for i in range(size):
            row=[]
            for j in range(size):
                val=(200+gap)*(1+5*k) if i==j else (-200*(1+k) if frozenset((i,j)) in edges else 200*k*(1+5*k))
                row.append(-val)
            arr.append(row)
        cards.append(Mat(arr).charpoly().coeffs()[::-1])
    def interpolate(values):
        t=P([1]);g=P()
        for j in range(m+1):
            g+=t*int(values[0])
            values=[v-u for u,v in zip(values,values[1:])]
            t=t*(X-j)/(j+1)
        return g
    return [interpolate(c) for c in zip(*cards)]
idx=list(it.combinations(range(6),2))
def reo(E):return {frozenset(x) for x in E}
def parse(s):return reo(tuple(map(int,z)) for z in s.split())
def encode(E):return sum(1<<j for j,z in enumerate(idx) if frozenset(z) in E)
roots=csvrows('roots');U=[]
classes=list(csv.reader(open('classes.csv')))[1:]
admitted={}
for row in classes:
    key,n,e,num,k,*coef=map(int,row)
    E=reo(z for j,z in enumerate(idx) if key>>j&1)
    orbit=set()
    for p in it.permutations(range(6)):
        orbit.add(encode(reo((p[a],p[b]) for a,b in E)))
    assert len(E)==e and min(orbit)==key and len(orbit)==n
    U.extend(orbit)
    F=coefficients(E)
    det=F[-1]
    assert det==P(coef)*(200**6)
    while not det(0):det//=X
    while not det(r):det//=X-r
    rr=[a for a in roots if int(a['mask'])==key]
    assert count(det,Q(0),r)==num==len(rr)
    for data in rr:
        a,b=map(Q,(data['left'],data['right']))
        assert 0<a<b<r and count(det,a,b)==1
        signs=''
        for f in F[1:-1]:
            s=sg(f(a));pos(f*s,a,b)
            signs+='+' if s==1 else '-'
        assert signs==data['e1-e5 signs']
        if '-' not in signs:
            assert key not in admitted
            if e==5:assert max(sum(v in z for z in E) for v in range(6))>=3
            admitted[key]=(a,b,orbit)
    a,b=Q(2,25),Q(14,125)
    if k:
        pos(-coefficients(E,gap=7)[k],a,b)
    else:
        for f in coefficients(E,gap=-7):pos(f,a,b)
triangles=[encode(reo(it.combinations(c,2))) for c in it.combinations(range(6),3)]
assert sorted(U)==[key for key in range(32768) if all(key&t!=t for t in triangles)]
assert len(admitted)==6
print('PASS full labelled partition, 13-point determinant identities, all Sturm signs and two-sided eigenvalue gap.')
# Common denominator for x,y.
D=10*(1-X)*(1+3*X)*(1+2*X+5*X*X)
A=(1-5*X*X)*(1+2*X+5*X*X)
B=(1+5*X)**3*(1-X)
pos(D,Q(0),r)
pos(A*D.derivative()-D*A.derivative(),Q(0),r)
pos(21*A-2*D,Q(0),Q(24,1000));pos(2*D-21*A,Q(25,1000),r)
pos(15*A-D,Q(0),Q(178,1000));pos(D-15*A,Q(179,1000),r)
def vertices(N,d,E):
    def profile(c):
        L=[v-u for u,v in zip([0,*c],[*c,N])]
        return (sum(comb(v,2) for v in L),sum(L[i]*L[j] for i,j in E))
    return {profile(c) for c in it.combinations(range(1,N),d-1)}
def side(p,q,N):
    a,b=p;c,d=q
    return (c-a)*(comb(N,2)*B-b*D)-(d-b)*(comb(N,2)*A-a*D)
for N,a,b,pat,edge1 in [(7,0,25,'01 23',((2,5),(21,0))),
        (6,0,109,'01 23',((1,3),(2,5))),
        (6,109,12015,'01 02',((1,3),(2,6))),
        (6,12015,123,'01 12 23',((1,3),(2,8))),
        (6,123,179,'01 12 23 34',((1,6),(15,0))),
        (5,178,200,'01 12 23 34 04',((0,5),(10,0)))]:
    a,b=(Q(i,100000 if i==12015 else 1000) for i in (a,b))
    S={(comb(N,2),0)}
    for e,d in [('01 23',5),(pat,5 if (pat=='01 23' and N==7) or a>=Q(123,1000) else 4)]:
        edges=parse(e)
        psd(edges,d,a,b)
        S|=vertices(N,d,edges)
    p,q=edge1
    assert p in S and q in S
    pos(side(q,p,N),a,b)
    pos(q[0]*D-comb(N,2)*A,a,b)
    if a in [Q(109,1000),Q(12015,100000)]:pos(comb(N,2)*A-p[0]*D,a,b)
print('PASS six generic extension intervals by exact Sturm and occupancy.')
prev=Q(0)
for j,entry in enumerate(csvrows('phase')):
    a,b,orbit=admitted[int(entry['mask'])]
    assert a==Q(entry['left']) and b==Q(entry['right']) and prev<a
    prev=b
    edges=parse(entry['edges'])
    assert encode(edges) in orbit
    N=int(entry['order'])
    S=vertices(N,6,edges)|vertices(N,5,set())|vertices(N,5,parse('01 23'))
    if j==5:
        E=parse('01 12 23 34 04')
        psd(E,5,a,b)
        S|=vertices(N,5,E)
    pts=[tuple(map(int,entry[k].split())) for k in 'pqr']
    assert all(p in S for p in pts)
    for p,q in zip(pts,pts[1:]+pts[:1]):
        h=side(p,q,N)
        if p==pts[0]:t=sg(h(a))
        pos(h*t,a,b)
    if j==0:
        assert min(e*10+f for e,f in vertices(8,6,edges))>=30
        pos(30*D-28*(10*A+B),a,b)
    else:pos((N+1-6)*D-comb(N+1,2)*A,a,b)
print('PASS six exceptional orders and dual witnesses.')
assert Q(5)*Q(15,10000)*2==Q(35,1000)-5*Q(4,1000)
def loss(q,m):return 43*(20*q*(1-m)+6*q*q+4*q**3+q**4)+36*(2*q*q+q**4)
m=Q(249,250)
assert 4*loss(Q(1,16),m)<86*m*m-79<7
assert 172*m>171
assert Q(1,5)-Q(47,171)*(Q(5,7)**2)>Q(59,1000)
print('PASS two-sided rank, mixed-spectrum radius weights and price constants.')
