"""Report 50. Exact transvection orbit, nullspace, selector duals and rerandomization."""
from itertools import combinations, permutations, product
from pathlib import Path
import sys, tempfile
from flint import fmpz_mat
from sympy import Matrix as Mat, Rational as Q, eye, ones, diag, zeros
if not __debug__:raise SystemExit('enable assertions')
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
base=[0,1,2,7,11,15]
E=list(combinations(range(6),2))
def lab(a,b):return base[a]^base[b]
def eps(p):return (-1)**sum(a>b for i,a in enumerate(p) for b in p[i+1:])
def compare(a,b):return sum((a>>j&1)*(b>>(j^1)&1) for j in range(4))%2
def sign(a,b):return 1-2*compare(a,b)
def turn(a,b):return a^(b*compare(a,b))
U=Mat([[sign(i,y) for y in base[1:]] for i in range(16)])
A=(U*U.T).applyfunc(lambda v:int(v==1))
h=Mat([(a-c)*(b-d)/4 for a,b,c,d,_ in U.tolist()])
def cycle(p):
 i,j,a,b,c,d=p; z=[0]*16
 z[lab(a,b)]=z[lab(c,d)]=1
 z[lab(a,c)]=z[lab(b,d)]=-1
 return tuple(z)
S={cycle(p):p[:2] for p in permutations(range(6)) if eps(p)==1}
assert len(S)==90 and S[tuple(h)]==(5,0)
states=list(S)
D=Mat(states);R=D.applyfunc(lambda v:v**2)
assert D.row_join(R).rank()==24
kernel=(D*D.T+R*R.T).applyfunc(lambda x:x**2)
assert fmpz_mat([[int(q) for q in row] for row in kernel.tolist()]).rank()==85
Null=Mat([[int(i==v)-int(j==v) for v in range(6)] for i,j in S.values()])
assert Null.rank()==5 and kernel*Null==zeros(90,6)
print('90 laws, one-slot rank 24, two-slot rank 85, 5-dimensional nullspace')
fields=[[turn(u,a) for u in range(16)] for a in range(16)]
for i,j in E:
 p=list(range(6));p[i],p[j]=p[j],p[i]
 assert all(turn(lab(a,b),lab(i,j))==lab(p[a],p[b]) for a,b in E)
header=Path('../../cross/wide/Modes.obl').read_text().split('case frame')[0].replace('model Modes','model Record')
body='case moved = ['+','.join(f'turn(x{a},x{u})' for a in range(16) for u in range(16))+']\n'
body+='read allzero = '+str([0]*256)+'\n'
for i,a in enumerate(base[1:]):
 v=[compare(b,a) for field in fields for b in field]
 body+=f'read r{i} = compare(x{a},moved)\nread e{i} = {v}\nread d{i} = other(r{i},e{i})\nprove force(allzero,0,d{i},0)\n'
def artifact(name,data):
 p=Path(name)
 if '--write' in sys.argv:p.write_text(data)
 assert p.read_text()==data
artifact('Record.obl',header+body)
with tempfile.TemporaryDirectory(dir='.') as tmp:
 rows=check(Path('Record.obl'),Path(tmp))
for i,a in enumerate(base[1:]):assert rows[f'r{i}']==[compare(b,a) for field in fields for b in field]
print('256 native turns × 5 comparison probes')
P=zeros(16); T=zeros(90)
for field in fields:
 for i,j in enumerate(field): P[i,j]+=1
 for i,z in enumerate(states): T[i,states.index(tuple(z[j] for j in field))]+=1
assert T.T==T
r=eye(90)[:,states.index(tuple(h))]
assert [sum(int(bool(v)) for v in T**i*r) for i in range(4)]==[1,12,50,90]
x,y,z=Q(3,8),-Q(1,8),Q(5,8)
e=h.applyfunc(lambda v:v**2)-ones(16,1)/4
e0=(P/16-x*eye(16))*(P/16-z*eye(16))*e/((1-x)*(1-z))
ez=(P/16-x*eye(16))*(e-e0)/(z-x);ex=e-e0-ez
G=Mat.hstack(h,e0,ez,ex)
assert P*G==G*diag(6,16,10,6)
assert (G.T*G)/16==diag(Q(1,4),Q(1,240),Q(1,12),Q(1,10))
assert G.T*A*G/16==Mat([[-Q(1,2),0,0,0],[0,-Q(1,360),-Q(1,45),0],[0,-Q(1,45),-Q(1,36),Q(1,20)],[0,0,Q(1,20),-Q(3,20)]])
Rc=R-ones(90,16)/4
assert (Rc*A*Rc.T).diagonal()==-ones(1,90)/8*16
v=(D*A*D.T).diagonal().T/16
assert T*(v+ones(90,1)/6)==10*(v+ones(90,1)/6)
for B in (eye(16),A):assert (Rc*B*D.T).diagonal()==zeros(1,90)
print('Direct moments and retained-history decomposition passed')
nodes=[-8,-2,1,6,10,16]
basis=Mat([[n**i for n in nodes] for i in range(6)]).inv()
M=Mat.hstack(*(T**i*r for i in range(6)))*basis.T
assert T*M==M*diag(*nodes) and M*ones(6,1)==r
types={};out=['group,index,multiplicity,minus8,minus2,one,six,ten,sixteen']
for i,j in permutations(range(6),2):
 key=''.join(str(0 if t==0 else 5 if t==5 else 1) for t in (i,j))
 kind={'01':'a','15':'a','10':'b','51':'b','11':'c','05':'d','50':'e'}[key]
 vals=sorted((tuple(M[t,:]) for t,s in enumerate(states) if S[s]==(i,j)),key=lambda v:tuple(sum(q*b**i for q,b in zip(v,nodes)) for i in range(6)))
 if kind not in types:
  types[kind]=vals
  for a,v in enumerate(dict.fromkeys(vals)):out.append(','.join(map(str,[kind,a,vals.count(v),*v])))
 assert vals==types[kind]
artifact('weights.csv','\n'.join(out)+'\n')
for a,b,c in product((-1,1),(Q(0),Q(1,16)),(Q(1,7),Q(4,13))):
 def number(v):return Mat(v).dot(Mat([a,Q(1,28),b,Q(3,28),c,1]))
 U={k:list(map(number,w)) for k,w in types.items()}
 assert all(w==sorted(w) for w in U.values())
 A0,B0,C0,D0,E0=[U[k][0] for k in 'abcde']
 assert D0>2*A0 and E0+A0>B0 and A0+B0>C0
 assert 2*B0-E0-C0==(16*b-1)/120
 assert 2*B0-E0==(896*b-140*c+9)/5040
 assert U['a'][-1]-A0==(11-56*b)/840
 assert U['c'][-1]-C0==(1-16*b)/120
 assert U['e'][-1]-E0==4*(14*b+1)/105
print('Eight orbital probabilities on six eigenvalues and open-box signs passed')
# Piecewise price duals. c = low-zero price per rho minus .3; b and g are
# the squared even and odd square-root coefficients divided by rho.
slope=Q(3,28)
data=['corner,group,a,b,c,tailSlack,firstStrict,lower,upper']
for no,(c,b,g) in enumerate(product([Q(299,1000),Q(3,10)],[0,Q(1,1000000)],[0,Q(9,1000)])):
 def value(X,Z):
    return b*(Q(1,240)+Z**2/12+X**2/10)+g*X**2/4+c*(Q(1,360)+2*Z/45+Z**2/36+3*X**2/20-X*Z/10)-Q(3,20)*X**2
 def share(n):return value(x**n,z**n)
 def retained(Z):return 3*b/16+g/4+c/8-Q(1,20)-Z/10
 # integer corner 0 can induce Python's inexact division
 c,b,g=map(Q,(c,b,g))
 assert c*(Q(2,45)-slope/10)>0
 l0=value(slope,Q(1,7)); l1=value(slope,Q(4,13))
 for tag in ['lower','upper']:
    if tag=='lower':
        a=value(Q(0),Q(0));u=(share(1)-a-y*(share(0)-a))/(x-y);v=share(0)-a-u
        valid=[share(n)-a-u*x**n-v*y**n for n in range(2,11)]
        tail=c*Q(2,45)-sum([abs(u)*(x/z)**11,abs(v)*(abs(y)/z)**11,(c/10)*x**11,Q(3,20)*(x*x/z)**11])
        low=a+u*slope+v/28
    else:
        ns=[0,2,4];a,u,v=Mat([[1,x**n,y**n] for n in ns]).inv()*Mat([share(n) for n in ns])
        valid=[a+u*x**n+v*y**n-share(n) for n in [1,3,5,6,7,8,9,10]]
        tail=a-value(Q(0),Q(0))-abs(u)*x**11-abs(v)*abs(y)**11-(b/12+c/36)*z**22-c*Q(2,45)*z**11
        assert b/10+g/4+3*c/20<Q(3,20)
        high=a+u*slope+v/28
    assert tail>0 and min(valid)>0
    data.append(','.join(map(str,[no,tag,a,u,v,tail,min(valid),retained(Q(4,13)) if tag=='lower' else l0,low if tag=='lower' else high])))
 assert retained(Q(4,13))<retained(Q(1,7))<-Q(23,1000)<-Q(7,1000)<low<high<Q(2,10000)<Q(1,1000)<l0<l1
artifact('duals.csv','\n'.join(data)+'\n')
print('16 selector duals, 8 simultaneous coefficient corners, strict price separation')
for n,w,target in [([0,2,3],[3,24,64],-Q(1,1456)),([0,1,3],[3,3,64],Q(1,560))]:
 F=lambda t:sum(t**j*q for j,q in zip(n,w))/sum(w)
 assert (F(x),F(y))==(Q(3,28),Q(1,28))
 assert (896*F(Q(1,16))-140*F(z)+9)/5040==target
print('Both compression regimes attained through three calls. Convex mixing at 13/18 gives the third.')
# Full product map, including all 720 group elements before marking or forgetting.
identity=tuple(range(16));layers=[{identity:1}]
for n in range(9):
    layer={}
    for prior,q in layers[-1].items():
        for actor in fields:
            w=tuple(actor[i] for i in prior)
            layer[w]=layer.get(w,0)+q
    layers.append(layer)
maps=list(layers[-1])
assert len(maps)==720 and all(sum(row.values())==16**j for j,row in enumerate(layers))
P=fmpz_mat([[d.get(g,0) for d in layers] for g in maps])
assert P.rank()==9
def probrow(v):
 return Mat([Q(v[i],16**i) for i in range(10)])
base=[Q(1,100)]*10
base[0],base[1],base[3]=Q(2536257279,58720256000),Q(2817637889,58720256000),Q(192406027,229376000)
coeff=[Q(1)]
for t in [-14,-8,-4,-2,1,4,6,10,16]:
    coeff=[v-Q(t,16)*w for v,w in zip([0]+coeff,coeff+[0])]
assert coeff[0]==-Q(105,2097152)
assert all(probrow(row).dot(Mat(coeff))==0 for row in P.tolist())
p0=[];coupled=[]
for s in [-1,1]:
    law=Mat(base)+Mat(coeff)*Q(s,128)
    f=lambda t:sum(q*t**i for i,q in enumerate(law))
    assert min(law)>0 and f(Q(1))==1 and f(x)==Q(3,28) and f(y)==Q(1,28)
    coupled.append(f(x*x));p0.append(law[0])
assert p0[0]-p0[1]==Q(105,134217728) and coupled[0]!=coupled[1]
print('Full map walk: 720 products, exact rank 9. Same map law and different empty probabilities and shared-count tests.')
def delta(t):
 return sum(q*t**i for i,q in enumerate(coeff))
assert [delta(w)*2**54 for w in [z*z,x*x,x*z]]==[690677552565,1013840953125,288547303275]
for c,b,g in product([Q(299,1000),Q(3,10)],[Q(0),Q(1,1000000)],[Q(0),Q(9,1000)]):
 dprice=(b/12+c/36)*delta(z*z)+(b/10+g/4+3*c/20-Q(3,20))*delta(x*x)-c/10*delta(x*z)
 assert dprice<-Q(59,10**7)
print('Across the coefficient box, equal map law leaves a strict shared-count price difference.')
vertices={}
for I in combinations(range(5),3):
    p=Mat([[t**n for n in I] for t in (Q(1),x,y)]).inv()*Mat([1,Q(3,28),Q(1,28)])
    if min(p)>=0:vertices[I]=p
assert set(vertices)=={(0,i,j) for i in (1,2) for j in (3,4)}
assert sorted(sum(v*z**n for n,v in zip(I,p)) for I,p in vertices.items())==[Q(50,203),Q(41,140),Q(635,2156),Q(4,13)]
for c,b,g in product([Q(299,1000),Q(3,10)],[Q(0),Q(1,1000000)],[Q(0),Q(9,1000)]):
 d={I:sum(v*share(n) for n,v in zip(I,p)) for I,p in vertices.items()}
 assert min(d,key=d.get)==(0,1,4) and max(d,key=d.get)==(0,2,4)
assert sum(i*q for i,q in enumerate(coeff))==Q(1366875,2097152)
print('Original cutoff four: four selector vertices, sharp extrema at all eight corners. Extended mean request gap verified.')
