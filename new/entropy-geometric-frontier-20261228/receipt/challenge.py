"""All selected settings vs the common input. Exact gauges and sharp designs."""
from pathlib import Path
import runpy
from itertools import combinations,product
R=runpy.run_path(str(Path(__file__).resolve().with_name("equilibrium.py")))
globals().update({k:v for k,v in R.items() if not k.startswith('_')})
def H(p,q):return 4*p*q/(p+q)
def rho(p,q):return 1/p+1/q
def gain(p,q,r,s):
    g=H(p+r,q+s)-H(p,q)-H(r,s)
    assert g==4*(p*s-q*r)**2/((p+q)*(r+s)*(p+q+r+s))
    return g
def residual(depth,U):return 3*(depth**2+U)**2-64*U
P=Q(1,294)
laws=[]
for mass,dep in [(a,d),(Q(12,961),Q(22,31))]:
    pos=(1-mass+dep)/538;neg=(1-mass-dep)/34
    assert pos>0 and neg>0 and 269*pos+17*neg+mass==1
    assert residual(dep,mass)==0
    assert residual(dep,mass/2)>0
    loss=gain(pos,neg,mass/16,mass/16)
    laws.append(dict(a=mass,d=dep,p=pos,q=neg,U=mass,C=mass,loss=loss,S=f(dep**2+mass),H=g(dep)))
    print('Law',mass,dep,'pair loss',loss)
# No abstention. Conditional law of label s is the count except for two
# positive flats when the selected comparison omits both. All scripts positive.
D=json.loads(Path('../glue/merge.json').read_text())
T=D['tests'];N=len(T)
assert N==4380 and all(0<=i<269<=j<286 for i,j,*_ in T)
def bias(i):return int(i==1)-int(i==2)
move=P/2
eligible=[not bias(t[0])for t in T]
assert sum(eligible)==N-2
delta=move*Q(N-2,N)
joint=lambda z,i:(P+int(eligible[z])*bias(i)*move)/N
prior=lambda i:P+bias(i)*delta
sums=[]
for i in [0,1,2,269]:
    probs=[joint(z,i)/prior(i) for z in range(N)]
    assert min(probs)>0 and sum(probs)==1
    sums.append([i,min(probs),max(probs)])
direct=[]
for z,(i,j,addr,lag,step) in enumerate(T):
    assert gain(N*joint(z,i),N*joint(z,j),P/2,P/2)==0
    direct.append(gain(prior(i),prior(j),P/2,P/2))
assert sum(x>0 for x in direct)==2
print('Selected all pass. Common prior fails',[(i,v)for i,v in enumerate(direct) if v])
# Joint rank 1 after every coarsening iff one factor independent.
def det(m):return m[0]*m[3]-m[1]*m[2]
ct=0
for labels in product(range(4),repeat=4):
    rankone=all(det([int(i in group)for i in labels])==0 for n in range(5)for group in combinations(range(4),n))
    assert rankone==((labels[:2]==labels[2:]) or (labels[0::2]==labels[1::2]))
    ct+=rankone
assert ct==28
# Distinct static laws with constant reciprocal (6), variable sign total.
assert rho(Q(1,3),Q(1,3))==rho(Q(1,4),Q(1,2))==6
def gaps(p,q,x,y):
    assert p>abs(x) and q>abs(y)
    R=A=J=K=Q(0);m=(p-q)/(p+q)
    for s in [-1,1]:
        u=p+s*x;v=q+s*y
        R+=(rho(u,v)-rho(p,q))/2
        A+=(H(p,q)-H(u,v))/2
        J+=((x/p)**2/u+(y/q)**2/v)/2
        K+=(u+v)*((u-v)/(u+v)-m)**2/2
    assert R==J and A==K and (R==0)==(x==y==0) and (A==0)==(x*q==y*p)
    return [R,A]
masks=[gaps(P,P,x*P/16,y*P/16) for x in range(-15,16)for y in range(-15,16)]
assert sum(A==0 for R,A in masks)==31
# Generate probes as [delay, positive name, negative name].
# Each active name denotes its sign event at this delay.
rec=[[0,i,269+i]for i in range(17)]
for j in I:
    if j<63:
        rec.extend([[j,17+4*j+i,286+i]for i in range(4)])
        rec.extend([[j,286+6+i,286+4+i]for i in range(2)])
    else:rec.extend([[j,290+i,286+i]for i in range(4)])
area=[[0,i,j]for i,j in D['flat']]+[[j,0,k]for k in range(286,294)for j in I]
assert len(area)==4381 and len(rec)==2191
def audit(bank):
    assert len(set(map(tuple,bank)))==len(bank)
    flats=set()
    angles=[{} for _ in range(8)]
    for j,k,l in bank:
        assert 0<=j<512 and (0<=k<269 or 286<=k<294) and 269<=l<294 and k!=l
        for name,sign in [(k,1),(l,0)]:
            if name<286:flats.add(name)
            else:
                v=angles[name-286]
                assert j not in v
                v[j]=sign
    assert len(flats)==286 and all(len(A)==512 for A in angles)
    cols=[sum(A.values()) for A in angles]
    assert 256 not in cols
    print('Panel',len(bank),'flats',len(flats),'positive lag counts',cols)
    return cols
plus=audit(rec);assert audit(area)==[0]*8
# All minus rows invert mod L via actual cyclic inverse. Check the orientation
# transformation by reconstructing random-looking nonuniform integer weights.
inv,L,conv=p['inv'],p['L'],p['conv']
def reconstruct(X,patterns):
    T=sum(X)
    Y=[sum(b[(j+i)%512]*X[i] for i in I) for j in I]
    for A in patterns:
        R=[T-y if j<A else y for j,y in enumerate(Y)]
        assert sum(R[A:])-sum(R[:A])==(256-A)*T
        if A==256:continue
        t=Q(sum(R[A:])-sum(R[:A]),256-A)
        Y1=[int(t)-y if j<A else y for j,y in enumerate(R)]
        assert Y1==Y
        v=conv(inv,Y1)
        assert [v[-i%512]for i in I]==X
reconstruct([i*i%4099+3 for i in I],[0,256,449,512])
assert p['rank']([{i:1,j:-1}for _,i,j in area[:285]])==285
save('challenge',dict(laws=laws,delta=delta,selection=sums,passing=sum(eligible),fail=[[i,v]for i,v in enumerate(direct)if v],rec=rec,area=area,plus=plus))
print('256 deterministic channels, 28 robust. 961 posterior splits. PASS')
