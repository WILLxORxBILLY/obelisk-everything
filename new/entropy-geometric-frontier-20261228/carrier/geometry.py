"""Rational minimum closure test and exact rotation controls."""
import json, csv, os, sys, hashlib, collections
from math import isqrt, gcd, log2
from pathlib import Path
from fractions import Fraction as F
if not __debug__: raise RuntimeError('assertions required')
os.chdir(Path(__file__).resolve().parent)
d,U,N=F(6,7),F(4,147),150528
V=1-d*d-U
def check(row):
    p,n=row
    assert min(p,n)>=0 and p+n
    return F(p-n,p+n)
def g(m):
    p=(1+float(m))/2
    return -sum(x*log2(x) for x in (p,1-p) if x)
def moments(rows):
    m=list(map(check,rows))
    total=sum(map(sum,rows))
    W=[F(sum(r),total) for r in rows]
    u=[w*(1-x*x) for w,x in zip(W,m)]
    assert sum(u)==U and sum(w*x for w,x in zip(W,m))==d
    a=sum(y*x for y,x in zip(u,m))/U
    spread=sum(y*(x-d)**2 for y,x in zip(u,m))/U
    variance=sum(w*(1-x*x-U)**2 for w,x in zip(W,m))
    assert variance+U*spread==U*(V+2*d*(d-a))
    return dict(mixed=[list(r) for r,x in zip(rows,m) if abs(x)<1],
                free=sorted(set(x for x in m if abs(x)<1)),a=a,gap=d-a,
                W=spread,omega=variance,TV=U*abs(a),
                C=round(sum(float(w)*g(x) for w,x in zip(W,m)),13),
                joint=round(sum(float(w)*(g(x)-log2(float(w))) for w,x in zip(W,m)),13),
                pointed=sum(1+(abs(x)<1) for x in set(m)),
                named=len(rows)+sum(abs(x)<1 for x in m))
pinned=['b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb',
        'b31511e6408b1c9b9683607670367b896fbfaeae2c3dcdecb4b1965411758f74']
data={}
for h,sha in zip((1,13),pinned):
    file=Path(f'../signed/atlas/partition{h}.csv')
    assert hashlib.sha256(file.read_bytes()).hexdigest()==sha
    raw=collections.Counter()
    a,b=({} for _ in range(2))
    for r in csv.DictReader(file.open()):
        i,x,s,c=map(int,(r[k] for k in ['name','rank','sign','count']))
        raw[i,x,s]+=c
        for table,key in ((a,i),(b,r['new_record'])):
            table.setdefault(key,[0,0])[int(s<0)]+=c
    assert sum(raw.values())==N*h and len(raw)==4382
    assert all(c==(512 if i<286 else 1)*h for (i,x,s),c in raw.items())
    if h==1:data['original']=moments(list(a.values()))
    data[f'H{h}']=moments(list(b.values()))
for key,row in data.items():
    assert row['a']==(0 if key=='original' else d)
    print(key,'pointed/named',row['pointed'],row['named'],'a W Omega TV',*(row[k] for k in ['a','W','omega','TV']))
assert data['H1']['pointed']==6 and data['H13']['pointed']==4
assert data['H13']['W']==0<data['H1']['W']<V
assert data['original']['C']<data['H13']['C']<data['H1']['C']
def five(h):
    for sign,P,p,v in [(1,139776,F(269,273),F(20,10647)),(-1,10752,F(17,21),F(20,63))]:
        S=P*h
        assert v==1-U-p*p and p==(sign*d+1-U)/(1+sign*d)
        den=v.denominator
        factor=den*v.numerator
        for n in range(1,S):
            D=factor*n*(S-n)
            z=isqrt(D)
            if z*z!=D:continue
            r=F(z,den)
            x,y=p-r/n,p+r/(S-n)
            if x<=-1 or y>=1:continue
            l,k=n*(1-x)/(1+x),(S-n)*(1-y)/(1+y)
            if l.denominator!=1 or k.denominator!=1 or l+k>=(N-P)*h:continue
            rows=[[n,int(l)],[S-n,int(k)],[0,int((N-P)*h-l-k)]]
            rows=[row[::sign] for row in rows]
            proof=moments(rows)
            assert proof['a']==d and proof['pointed']==5
            yield dict(rows=rows,means=[check(row) for row in rows])
def classify(h):
    if h%13==0:return dict(H=h,minimum=4)
    witness=next(five(h),None)
    return dict(H=h,minimum=5 if witness else 6,witness=witness)
costs=[classify(h) for h in range(1,18)]
assert [c['minimum'] for c in costs]==[6]*12+[4,6,6,6,5]
print('H=1..17',''.join(str(c['minimum']) for c in costs),'first five',costs[-1]['witness'])
periodic=[]
for h in range(1,40):
    j=2*(4096*h//6)
    b=(4096*h-3*j)//2
    assert b in (0,1,2) and j+b<=2048*h and 3*j+b==4096*h-b
    rows=[[3*j,j],[139776*h-3*j-b,0],[0,10752*h-j-b]]
    if b:rows.append([b,b])
    a=moments(rows)['a']
    assert a==F(3*j,8192*h) and (a==F(1,2))==(h%3==0)
    periodic.append(dict(H=h,rows=rows,gap=d-a,a=a))
print('recurrence floors',[(k['H'],str(k['gap'])) for k in periodic[:3]])
def c(n):
    s=1
    for j in range(2,isqrt(n)+1):
        if n%j:continue
        n//=j
        if n%j==0:return F(0)
        s*=1-j
    if n>1:s*=1-n
    return F(1,s)
for n in range(3,10001):
    a,b,k=[c(n//gcd(n,j)) for j in [1,2,3]]
    assert (a-k)/(2*(1-b))<=F(1,2) and (a-k==1-b)==(n==6)
print('trace comparison verified n=3..10000, equality only 6')
# Quadratic field a+b sqrt(3), exact order-12 comparison.
def add(x,y):return x[0]+y[0],x[1]+y[1]
def mul(x,y):return x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
r=(F(1,2),0); s=(0,F(1,2))
w=(F(5,14),F(5,14))
z=add((1,0),mul((-1,0),w))
assert add(mul(w,s),mul(z,r))==(d,0)
mass1,mass2=mul((4*U,0),w),mul((4*U/3,0),z)
assert U*4<1-d
print('order 12 mixed masses in Q[sqrt(3)]',mass1,mass2)
# Explicit sidebands for all periods N. Mixed equality only at phase order six.
for n in range(3,10001):
    k=1
    if n%5==0:
        m=n
        while m%5==0:m//=5
        k=next(1+j*m for j in range(5) if (1+j*m)%5==2)
    assert all(gcd(v,n)==1 for v in (k,3+2*k,3-2*k))
    assert ((3%n)*2%n==0)==(n in (3,6))
assert 4*U*d-2*U==F(40,1029)
print("unit sidebands verified n=3..10000; literal error budget",4*U*d-2*U)
samples=[]
for m in (F(0),F(15,17),F(29,35),d):
    p=(1+m)/2
    K=[[m/p,(1-p)/p],[1,0]]
    R=[[(1+m)*K[i][j]-m*(i==j) for j in range(2)] for i in range(2)]
    assert R==[[m,1-m],[1+m,-m]]
    assert max(sum(map(abs,row)) for row in R)==1+2*m
    assert p*K[0][1]==(1-p)*K[1][0]
    C=[F(1),m]
    for i in range(129):C.append(2*m*C[-1]-C[-2])
    angles=[dict(n=n,returning=C[n],coherent=C[2*n+1],read=m*(2*m*m-1)**n,
                 prob=C[n]**2) for n in range(65)]
    assert angles[1]['read']-angles[1]['coherent']==2*m*(1-m*m)
    samples.append(dict(m=m,turns=angles,signed=1+2*m,mse=4*m*(1-m)))
print('4 blocks, 260 exact trajectories, signed price and measured witnesses pass')
root=dict(data=data,costs=costs,periodic=periodic,blocks=samples,d=d,U=U,V=V,t=1-V)
text=json.dumps(root,indent=1,default=str)+'\n'
target=Path('atlas/source.json')
if '--build' in sys.argv:target.write_text(text)
assert target.read_text()==text
