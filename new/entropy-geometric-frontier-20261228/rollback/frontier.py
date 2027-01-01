"""Rational cut-six optimization using the series from Report 40."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb
import json
from pathlib import Path
assert __debug__
n=72
l=sum(2*Q(1,3)**(2*i+1)/(2*i+1)for i in range(n))
h=l+3*Q(1,3)**(2*n+1)
half=Q(1,2)
v=sum(half**i/(2*i+1) for i in range(n))
s0=v/(2*h)
s1=(v+2*half**n/(2*n+1))/(2*l)
@lru_cache(None)
def f(x):
    assert 0<=x<=1
    if x==1:return (Q(0),Q(0))
    y=sum(x**j/(2*j*(2*j-1))for j in range(1,n+1))
    e=x**(n+1)/((2*n+2)*(2*n+1)*(1-x))
    return max(0,1-(y+e)/l),1-y/h
from collections import Counter,defaultdict
from itertools import product
def bins(n,b,d,a):return tuple((q,k) for q,k in [(n+d,a),(n-d,b-a)] if q)
def spectrum(T):return tuple(sorted((w,Q(z,w)**2) for w,z in T))
def V(T):return sum(w*x for w,x in T)/512
def C(T,k):return sum(w*f(x)[k]for w,x in T)/512
def score(T):return [C(T,k)+f(1-V(T))[k]for k in (0,1)]
def bounds(a):return [a[0]*10**15//1,-(-a[1]*10**15//1)]
def desc(T):return dict(U=str(1-V(T)),C=bounds([C(T,k)for k in (0,1)]),score=bounds(score(T)))
def screen(spec,seed):
    t=half
    T=spectrum(sum((bins(*q,*r) for q,r in zip(spec,seed)),())*2)
    opt=score(T)[0];bound=2*f(t)[1]-opt
    print('attainment',desc(T))
    cuts=[];mins=[]
    for m,b in spec:
        candidates=[];num=0
        for i,j in product(range(m+b//2+1),range(m-b//2+1)):
            num+=1;d=i+j-m;a=i-j
            D=spectrum(bins(m,b,d,a))
            if sum(w*(x-t)**2 for w,x in D)/(512*12*h)>bound:continue
            gap=sum(w*(f(t)[0]-f(x)[1]+min(s*(t-x) for s in (s0,s1))) for w,x in D)/512
            if gap<=bound:candidates.append((gap,d,a,D))
        cuts.append(candidates);mins.append(min(r[0]for r in candidates))
        print('local',m,b,num,len(candidates))
    G=[[r for r in R if r[0]+2*sum(mins)-m<=bound]for R,m in zip(cuts,mins)]
    def feasible(x):return sum(r[1]*(1 if len(spec)==2 or i%2==0 else -1)for i,r in enumerate(x))==0
    valid=[]
    for x in product(*G):
        if feasible(x) and sum(r[0]for r in x)+sum(mins)<=bound:
            valid.append((tuple((r[1],r[2])for r in x),sum((r[3]for r in x),())))
    allspec=Counter(tuple(sorted(u+v))for _,u in valid for _,v in valid)
    assert T in allspec
    for u in allspec:
        if u!=T:assert score(u)[1]<opt
    winners=[(p,q)for p,u in valid for q,w in valid if tuple(sorted(u+w))==T]
    print('survivors',list(map(len,G)),len(valid),len(allspec),'winners',len(winners))
    return desc(T),winners
small,w1=screen([(70,0),(58,0)],[(1,49),(-1,41)])
large,w2=screen([(36,4),(34,4),(28,4),(30,4)],[(-3,-23),(-2,-22),(-2,-18),(-3,-19)])
assert len(w1)==64 and len(w2)==16
def cost(x):return sum(max(abs(d-e),abs(a-4))for p in x for (d,a),e in zip(p,(2,-2)))
def moves(x):return sum(d+n for p in x for (d,a),n in zip(p,(36,34,28,30)))
assert min(map(cost,w1))==164 and min(map(moves,w2))==236
assert all(all(abs(d)==1 and abs(a)==n for r in x for (d,a),n in zip(r,(49,41)))for x in w1)
assert len([x for x in w2 if moves(x)==236])==1
def ratio(n,d,a):return Q(n*a*a,n*n-d*d) if abs(d)<n else Q(0)
def options(n,d):return [(a,ratio(n,d,a)) for a in range(d%2,n-d+1,2)]
Z=defaultdict(list)
for d in range(59):
    for (a,x),(b,y)in product(options(70,d),options(58,d)):Z[x+y].append((d,a,b))
cases=sorted({tuple(sorted((u,v))) for r in list(Z)for u in Z[r]for v in Z.get(128-r,[])})
print('half radius cases modulo symmetry',len(cases),cases[:10])
def Fhalf(p):
    d,a,b=p
    return spectrum(bins(70,0,d,a)+bins(58,0,-d,b))
def Dh(x):return Fhalf(x[0])+Fhalf(x[1])
def entropy_product(T):
    z=Q(1)
    for w,x in T:
        import math
        a=math.isqrt(int(w*w*x))
        assert a*a==w*w*x
        p=(w+a)//2;q=w-p
        z*=Q(w**w,p**p*q**q)
    return z
best=max(cases,key=lambda x:entropy_product(Dh(x)))
print('best half',best,desc(Dh(best)), 'interior',sum(all(a<70-d and b<58-d for d,a,b in p)for p in cases))
assert sum(entropy_product(Dh(x))==entropy_product(Dh(best))for x in cases)==2
raw=json.load(open('../service/phase.json'))['laws']['raw']['routes']
def k(x):return (x&3).bit_count()%2
def q(x):return k(x)^(x>>3)
def o(x):return x>>1&1
def s(x):return x.bit_count()%2
def stats(Y,receipt=False,both=False):
    groups=defaultdict(lambda:[0,0])
    for x,y in zip(raw,Y):groups[y%4,y>>3 if both else None,int(x!=y) if receipt else None][s(y)]+=1
    return desc(spectrum(tuple((a+b,a-b)for a,b in groups.values())))
def build(name,targets=None):
    counts=Counter(raw);caps={}
    for x in range(16):
        aligned=1-2*(s(x)^o(x))
        if name=='joint':
            j=2*q(x)+o(x);u=(33,32,26,27)[j];v=(-23,-22,-18,-19)[j]
            c=(u+aligned*v)//2
        else:
            d,a,b=targets[k(x)]
            m=58 if q(x)else 70
            h=m+(-1)**(o(x)+q(x))*d
            target=(h+aligned*(b if q(x)else a))//2
            c=max(0,counts[x]-target)
        assert 0<=c<=counts[x];caps[x]=c
    seen=Counter();Y=[]
    for x in raw:
        p=seen[x];seen[x]+=1
        e=seen[x]*caps[x]//counts[x]-p*caps[x]//counts[x]
        Y.append(x^(3*e))
    assert Counter(y%4 for y in Y)=={i:128 for i in range(4)}
    return dict(edits=sum(caps.values()),routes=Y,caps=caps,readings=[stats(Y,u,v)for v in [False,True]for u in [False,True]])
designs={'half':build('half',best),'least':build('least',[(1,49,41)]*2),'joint':build('joint')}
assert designs['least']['edits']==164 and designs['joint']['edits']==236
assert designs['least']['readings'][2]==small and designs['joint']['readings'][2:]==[small,large]
assert designs['half']['readings'][2]['U']=='1/2'
for name,Y in designs.items():print(name,Y['edits'],Y['readings'])
assert [a['U'] for a in designs['joint']['readings'][:2]]==['2071/4096','16465/32568']
Path('frontier.json').write_text(json.dumps(dict(half=cases,best=best,winners=[w1,w2],designs=designs),separators=(',',':'))+'\n')

# Cumulative rule, including the dependent row. No real arithmetic for switches.
from math import comb,prod,isqrt
def near(x): # nearest x/sqrt(2), x nonnegative
    z=isqrt(x*x//2)
    return z+(2*x*x>(2*z+1)**2)
def allot(K):
    m={}
    for r in (36,34,30):
        m[r]=[(r+2)*K//2-near((r+4)*K//2),(r-2)*K//2+near((r-4)*K//2)]
    m[28]=[m[34][i]+m[30][i]-m[36][i]for i in (0,1)]
    return m
def sim(K):
    T=allot(K)
    c=[];d=[];e=[];p=[]
    for a,b in [(36,34),(28,30)]:
        S=0;B=0
        for j,r in enumerate((a,b)):
            u,v=T[r];L=u+v;z=u-v
            assert 0<=u<=(r+2)*K and 0<=v<=(r-2)*K
            c.extend([(L,z),(2*r*K-L,4*K-z)])
            S+=L*(-1)**(j+1)
            B+=z
        d.extend([(2*a*K+S,4*K-B),(2*b*K-S,B-4*K)])
    for i in range(2):
        for j in range(2):
            e.append(tuple(sum(c[4*k+2*i+j][r]for k in (0,1))for r in (0,1)))
        p.append(tuple(sum(d[2*k+i][r]for k in (0,1))for r in (0,1)))
    assert all(n==128*K for n,z in p)
    return [[list(t)for t in v]*2 for v in (p,e,d,c)]
assert [desc(spectrum(R))for R in sim(1)]==designs['joint']['readings']
for i in range(1,1001):
    u=allot(i);w=allot(i-1)
    assert all(0<=u[m][j]-w[m][j]<=m+2-4*j for m in u for j in range(2))
for x,k0 in designs['joint']['caps'].items():
    assert k0==allot(1)[[36,34,28,30][2*q(x)+o(x)]][s(x)^o(x)]
num,den=[prod(map(comb,[70,70,58,58],z))**2 for z in [[38,34,30,26],[60,11,49,8]]]
capacity=-(-num//den)
assert (capacity-1).bit_length()==197
print('unknown order capacity',capacity,'states 197 bits')
curves=[[K,sim(K)] for K in range(1,513)]
report=json.loads(Path('frontier.json').read_text())
report.update(curves=curves,capacity=str(capacity))
Path('frontier.json').write_text(json.dumps(report,separators=(',',':'))+'\n')
