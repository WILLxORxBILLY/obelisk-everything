"""Finite graph, feasibility and risk certificates, with plotting data."""
import io,runpy,contextlib,json,sys
from pathlib import Path
from fractions import Fraction as Q
from itertools import product
if not __debug__:raise RuntimeError('enable assertions')
with contextlib.redirect_stdout(io.StringIO()):A=runpy.run_path('unread/verify.py')
B=A['B'];x=A['x'];w=A['w'];geom=A['geom']
c=[z/3 for z in x];a=[1-3*z for z in c];p=[w,1-w]
k=c[1]/a[1]
T=sum(2*z/(1-2*z)for z in c)
risk=(B(Q(3,10))+k/10)/(1+k+(1-k)*T)
assert c[0]/a[0]<k and T<Q(1,2) and Q(1,5)<risk<Q(201,1000)
t=[risk/(s*(1-2*b)) for s,b in zip(p,c)]
v=(risk-Q(1,10)-risk*T)/(p[1]*a[1])
assert all(0<z<1 for z in t+[v]) and p[1]*c[1]*(1+v)<risk and p[0]*c[0]<risk
print("Read minimax risk",risk.show(),"B",T.show(),"mate acceptance",v.show())
print("Two predecessor probabilities",*[z.show() for z in t])
assert w*(1-2*c[0])/2<Q(1,5) and (1-w)*(1-2*c[1])/4<Q(1,5)
print("Three directed types certify 1/5 error.")
D=json.loads(Path('../reuse/cycle.json').read_text());bits=D['F'];gaps=list(range(16,129,16));starts=dict(zip(gaps,D['counts'][0]))
def val(g):return (g&-g).bit_length()-1
def graph(G):
    side={}
    for a0 in range(256):
        if a0 in side:continue
        todo=[a0];side[a0]=0
        while todo:
            u=todo.pop()
            for g in G:
                for v0 in ((u+g)%256,(u-g)%256):
                    if v0 not in side:side[v0]=1-side[u];todo.append(v0)
                    if side[v0]==side[u]:return False
    return True
def bit(i,j):return i>>j&1
passed=0
for mask in range(1,256):
    G=[v0 for j,v0 in enumerate(gaps) if bit(mask,j)]
    assert graph(G)==(len(set(map(val,G)))==1)
    if graph(G):passed+=1
for d in gaps[:-1]:
    j=val(d);m=128//(d&-d)
    assert (m*d)%256==128 and m%2==0
    for side,s in product(range(2),repeat=2):
        assert sum(bit(i,7)==side and bit(i,j)==s for i in range(256))==64
    for i in range(256):
        assert bit(i,j)!=bit((i+d)%256,j)
        assert bit(i,7)!=bit((i+128)%256,7)
print("All 255 nonempty gap supports checked;",passed,"admit two bits. Every 128 + other contains the odd cycle.")
words=list(map(int,json.loads(Path('../cycle/native/words.json').read_text())['trace']))
assert len(words)==512 and all((words[i]^words[(i+4)%512]^words[(i+6)%512]^words[(i+10)%512])==bits[i] for i in range(512))
from math import comb
assert all(bit(i,j)==comb(i,1<<j)%2 for j in range(9)for i in range(512))
def asfloat(z):return (z.l+z.h)/(2*A['M'])
def row(j,l):
    s=geom(starts[j],starts[l]);h=(int(j==128)*A['u']+int(l==128)*A['v'])
    return dict(gap75=j,gap76=l,lowA=starts[j],lowB=starts[l],U=asfloat(s[0]),C=asfloat(s[1]),score=asfloat(s[2]),H=asfloat(h),
         two=val(j)==val(l),bestDelay=(j,l)!=(128,128))
rows=[row(j,l)for j,l in product(gaps,repeat=2)]
feasible=[r for r in rows if r['two'] and r['bestDelay']]
assert max(feasible,key=lambda z:z['score'])['gap75']==96
assert min(feasible,key=lambda z:z['score'])['gap76']==80
print("Two later bits, sharp unread risk. Optimal and minimal real S+C",geom(198,198)[2].show(),geom(186,186)[2].show())
def classify(S,delta):
    probs=[0.0]*512
    for share,index,g0,mate,pred in S:
        b=asfloat(c[index]);q=1-3*b
        for guess,yes in ((0,1),(256,mate),((-g0)%256,pred),((-g0)%256+256,pred)):
            for i in (guess,guess^256,(guess+g0)%512,((guess+g0)%512)^256):
                probs[i]+=share*yes*(q if i==guess else b)
    assert abs(max(1-probs[0],max(probs[1:]))-delta)<1e-13
classify([(asfloat(p[j]),j,[32,96][j],asfloat(v) if j else 0,asfloat(t[j])) for j in (0,1)],asfloat(risk))
classify([(asfloat(w),0,16,0,.5),(asfloat(1-w)/2,1,48,0,.5),(asfloat(1-w)/2,1,80,0,.5)],.2)
assert (1-x[0]*Q(4,3))>Q(3,5) and (1-x[1]*Q(4,3))<Q(3,5)
u=sum(s*(1-(1-4*z/3).sq())for z,s in zip(x,p))
c0=sum(s*A['entropy'](1-4*z/3)for z,s in zip(x,p))
t0=sum(s*(1-(1-4*z/3).sq()).sqrt()for z,s in zip(x,p))
print("One sign. Max 512F",(1+t0).show(),"U/w",u.show(),"C/w",c0.show())
print("Closed layer factors 1+512+256+512 and 1+512+256+256+512.")
out=dict(rows=rows,readRisk=asfloat(risk),predecessors=list(map(asfloat,t)),mate=asfloat(v),nodes=list(map(asfloat,x)),
 weights=list(map(asfloat,p)),overlaps=[asfloat(A[z])for z in ('u','v')],split76=asfloat(A['f']),
 singleton=asfloat(A['E']),threshold=asfloat(A['limit']),pair=[asfloat(t0),asfloat(u),asfloat(c0)])
path=Path('joint.json')
src=json.dumps(out,sort_keys=True,indent=1)+'\n'
if '--build'in sys.argv:path.write_text(src)
assert src==path.read_text()
