"""Declared deterministic holding controls. Verify exact sharpness, including dual certificates."""
import json
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
assert __debug__
d=json.load(open('law.json'));X=d['X'];s=d['S'];Y=X[1:]+X[:1]
def sums(p):return [sum(s[j::p])for j in range(p)]
def group(mask):return [x+64*(y&mask) for x,y in zip(X,Y)]
def dot(a,b):return sum(i*j for i,j in zip(a,b,strict=True))
def dual(u,cost):
    a=[[sum(s[i]for i in range(j,512,len(u))if X[i]==x)for j in range(len(u))]for x in range(64)]
    slack=[cost*X.count(i)-dot(u,v)for i,v in enumerate(a)]
    assert min(slack)>=0
    return -dot(sums(len(u)),u),slack
u8=[0,0,1,0,1,0,1,-2]
u16=[0,1,0,0,0,0,-2,2,0,-1,0,0,0,0,2,-2]
assert dual(u8,1)[0]==60 and dual(u16,0)[0]==16
def clean(r):
    t=sums(32)
    bad={a for i,a in enumerate(r)if s[i]*t[i%32]>=0}
    return sorted({j for j,v in enumerate(t)if v}-{i%32 for i,v in enumerate(r)if v not in bad})
miss=[clean(group(m))for m in range(64)]
assert all(clean([x+64*((y&m).bit_count()%2)for x,y in zip(X,Y)]) for m in range(64))
assert min(i.bit_count()for i,v in enumerate(miss)if not v)==3
def trial(p,w):
    assert min(w)>0
    T=sum(w);r=[i%p for i,z in enumerate(w)for _ in range(z)]
    h=[s[i]for i,z in enumerate(w)for _ in range(z)]
    targets=[sum(h[j]for j,u in enumerate(r)if u==k)for k in range(p)]
    assert not any(targets)
    q=next(k for k in [2**j for j in range(10)] if k%p==0 and w==w[k:]+w[:k])
    P=sum(w[:q]);assert r==r[P:]+r[:P]
    assert all(r!=r[t:]+r[:t]for t in range(1,P)if T%t==0)
    c=sums(q);a=512//q
    u=1-Q(sum(w[j]*z*z for j,z in enumerate(c)),a*T)
    assert u==1-sum(Q(sum(h[j::P])**2,len(h[j::P]))for j in range(P))/T
    exit0=[int(j!=k)for j,k in zip(r,r[1:]+r[:1])]
    assert [sum(y*e for i,(y,e)in enumerate(zip(h,exit0))if r[i]==j)for j in range(p)]==sums(p)
    return dict(p=p,T=T,q=q,P=P,U=str(u),w=w)
cases={}
for p,rule,m in [(2,{1:10,3:5},0),(4,{1:10,17:20},0),(8,{17:16,22:10,24:10,29:4},0),(32,{38:4,92:8,227:4,277:8,291:8,298:8},7)]:
    a=trial(p,[1+rule.get(x,0)for x in group(m)])
    assert a['q']==512 and a['T']==(572 if p==8 else 552)
    cases[str(p)]=dict(**a,rule=rule,m=m)
for p in (2,4,8,16,32):
    b=sums(p)
    assert sum(map(abs,b))==40
    for q in (p*2**j for j in range(10) if p*2**j<=512):
        c=sums(q);n=512//q
        if all(not t or (t%n==0 and (-n if t>0 else n) in c[j::p]) for j,t in enumerate(b)):break
    w=[1]*q
    for j,t in enumerate(b):
        if t:w[next(i for i in range(j,q,p)if t*c[i]<0 and abs(c[i])==n)]+=abs(t)//n
    a=trial(p,w*(512//q))
    assert a['q']==q and a['T']==552
    assert a['U']==('50/69' if p<16 else '32/69')
    cases['peak'+str(p)]=a
u=trial(32,[1+dict(zip([4,5,18,26,55,57,61,517,530,534,538,556],[20,8,8,8,8,4,8,8,8,16,8,28])).get(a,0)for a in group(8)])
assert u["T"]==848
for k,v in cases.items():print(k,'ticks',v['T'],'run period',v['q'],'stable classes',v['P'],'closed U',v['U'])
print('Dual costs',dual(u8,1)[0],dual(u16,0)[0],'three next coordinates not excluded',[m for m,v in enumerate(miss)if m.bit_count()==3 and not v])
Path('waits.json').write_text(json.dumps(dict(cases=cases,dual8=u8,dual16=u16,slack=[dual(u8,1)[1],dual(u16,0)[1]],missing=miss),separators=(',',':'))+'\n')
