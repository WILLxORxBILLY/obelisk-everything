"""Report 21. Exact finite mathematics. No sampling or hidden geometry."""
import csv, json, sys, itertools as it
from fractions import Fraction as F
from collections import Counter,defaultdict
from pathlib import Path
from math import factorial as fac,comb,isqrt
from functools import reduce
from operator import xor
assert __debug__
def save(file,x):
    p=Path('data',file+'.json')
    s=json.dumps(x,indent=1,sort_keys=True)+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s,file
def rank(X):
    d={}
    for x in X:
        while x:
            i=x.bit_length()
            if i not in d:d[i]=x;break
            x^=d[i]
    return len(d)
def Xor(xs):return reduce(xor,xs,0)
def dot(x,y):return (x&y).bit_count()%2
B={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def gram(b,x,y):return Xor(dot(y,v)for i,v in enumerate(b)if x>>i&1)
def matrices(code):
    a=[2,1,8,4]
    for j in range(4):
        if code>>j&1:
            i,k=j//2,2+j%2
            a[i]^=1<<k;a[k]^=1<<i
    return [v^(16<<i)for i,v in enumerate(a)]+[1<<i for i in range(4)]
def mix(b,p,q,r,s):
    return sum(gram(b,u,v)<<i for i,(u,v)in enumerate(it.product([p,q],[r,s])))
# Signed charges on eight independent generators, all square +1.
def prod(b,A,C):
    d=Counter()
    for x,t in A.items():
        for y,u in C.items():
            e=sum(dot(y&((1<<i)-1),v)for i,v in enumerate(b)if x>>i&1)
            d[x^y]+=t*u*(-1)**e
    return {i:v for i,v in d.items()if v}
def flips(A):return {i:-v for i,v in A.items()}
def contact():
    cases=[]
    for j in range(16):
        b=matrices(j)
        assert rank(b)==8 and mix(b,1,2,4,8)==j
        for a,c,d,e in it.product([-1,1],repeat=4):
            u={1:a,2:c};v={4:d,8:e}
            f=lambda x,y:prod(b,x,y)
            assert f(u,u)==f(v,v)=={0:2}
            w=f(u,v);z=f(v,u)
            assert len(w)==len(z)==4 and (w==z)==(j==0) and (w==flips(z))==(j==15)
            assert f(w,z)==f(z,w)=={0:4}
            def ad(t,r,i):return f(f(t,{1<<i:1}),r)
            diff=[i for i in range(8)if ad(w,z,i)!=ad(z,w,i)]
            assert bool(diff)==(0<j<15)
            if j in (0,15):assert f(w,w)=={0:4 if j==0 else -4}
        cases.append(dict(code=j,ambient=b,UV=w,VU=z,adDifferentOn=diff,abstractRank=rank([v%16 for v in b[:4]])))
    save('cross',cases)
def rosters(n):
    E=[1<<i for i in range(n)]
    return E,[14,13,11,7]+E[4:]
def installed(n):
    b=B[n]
    def h(x,y):return gram(b,x,y)
    def T(x,y):return y^(x*h(x,y))
    assert rank(b)==n and all(h(i,i)==0 for i in range(1<<n))
    def Q(x):return sum(dot(v,x&((1<<i)-1))for i,v in enumerate(b)if x>>i&1)%2
    assert all(Q(x^y)==Q(x)^Q(y)^h(x,y) for x,y in it.product(range(1<<n),repeat=2))
    rows=[]
    for R in rosters(n):
        assert all(Q(v)==0 for v in R)
        assert rank(R)==n and all(dot(i,j)==(i==j)for i in R for j in R)
        assert T(32,7)==39
        first=[T(v,7)^7 for v in R]
        second=[T(d,39)^39 for d in first]
        s,t=Xor(first),Xor(second)
        row=dict(roster=R,first=first,second=second,S=s,C=t,reply=h(s,t))
        found=defaultdict(list)
        for p,q,r,w in it.permutations(R,4):
            if h(p,q) and h(r,w):
                found[mix(b,p,q,r,w)].append([p,q,r,w])
        row.update(ordered={str(j):len(found[j]) for j in range(16)},
                   firstSplits={str(j):v[0]for j,v in found.items() if v})
        if n==8:
            hist=Counter(tuple(sorted([p^q,r^s]))for p,q,r,s in found[15])
            row['actors']=[list(z) for z in sorted(hist)]
            assert all(Q(x)*Q(y) and v==8 for (x,y),v in hist.items())
            x,y=7,39
            assert T(32,3)==35
            square=[]
            for a in [64,32,64,32]:
                def elig(t):return [v for v in R if h(v,x) and h(v,y) and h(v^x^y,t)]
                assert elig(35)==[a]
                z=T(a,y)
                square.append([x,y,a,z]);x,y=y,z
            assert [x,y]==[7,39]
            row['square']=square
        rows.append(row)
    assert [(v['S'],v['C'],v['reply'])for v in rows]=={6:[(59,58,1),(59,48,0)],8:[(118,100,1),(118,109,0)]}[n]
    ans=dict(b=b,rows=rows)
    if n==8:
        count=Counter();witness={}
        for p,r in it.product(range(256),repeat=2):
            a=[p,p^32,r,r^64]
            if h(p,32) and h(r,64) and rank(a)==4:
                j=mix(b,*a);count[j]+=1;witness.setdefault(j,a)
        assert h(32,64)==0 and h(7,32)==h(7,64)==1
        ans.update(splits=dict(count),first=witness,edgeGrades=[7,39,103,71],
                   edgeRank=rank([7,39,103,71]),edgesCross=mix(b,7,39,39,103))
    return ans
def walk(bit):
    pairs=([(2,1),(3,0)] if not bit else [(2,0),(3,1)])+list(enumerate(([1,0,2,0],[0,2,0,1])[bit],1))
    H=[(5-a,5-b)for a,b in pairs]
    layers=[H]
    for _ in range(3):
        H=[tuple(sorted([max(0,min(5,a+u)),max(0,min(5,b+v))]))for a,b in H for u,v in [(0,-1),(0,1),(-1,0),(1,0)]]
        layers.append(H)
    return layers
def packet():
    rows=list(csv.DictReader(open('inputs/packet.csv')))
    assert len(rows)==4382 and sum(int(r['weight'])for r in rows)==150528
    assert all(int(r['weight'])==512 and int(r['four_slide'])==1-2*(i>=269) for i,r in enumerate(rows[:286]))
    T=[int(r['original']=='-1')for r in rows[286:798]]
    X=[sum(T[(i+j)%512]<<k for k,j in enumerate((0,4,2,8,6,10,1,3)))for i in range(512)]
    for i,r in enumerate(rows[286:]):
        j,t=divmod(i,512);x=X[t]
        assert int(r['phase'])==t and int(r['name'])==286+j and int(r['weight'])==1
        assert (int(r['X8']),int(r['X6']))==(x,x%64) and int(r['original'])==(-1)**T[t]
        assert int(r['four_slide'])==(-1)**dot(51,x)
    assert sum(dot(51,x) for x in X)==256
    ans={'phases':X}
    for n in B:
        Z=[x%(1<<n) for x in X];N=Counter(Z)
        assert len(N)==(64 if n==6 else 195)
        metrics=[]
        for k in range(9):
            m=Xor(1<<i for i in [0,6,2,7,1,4,3,5][:k]if i<n)
            C=defaultdict(set);bias=Counter();w=Counter()
            for x in Z:
                C[m&x].add(x);w[m&x]+=1;bias[m&x]+=(-1)**dot(51,x)
            defect=sum(F(w[u]**2-bias[u]**2,w[u]*512) for u in C)
            metrics.append(dict(mask=m,L=len(C),d=max(map(len,C.values())),weightedLeak=str(defect)))
        assert [v['d']for v in metrics]=={6:[64,32,32,16,16,8,4,2,1],8:[195,99,50,26,14,7,4,2,1]}[n]
        ans[str(n)]=dict(histogram=sorted(Counter(N.values()).items()),metrics=metrics)
    save('packet',ans)
if __name__=='__main__':
    contact()
    plant={str(i):installed(i) for i in B}
    W=[walk(i) for i in [0,1]]
    rates=[[F(sum(b<3 for a,b in walk[t]),6*4**t) for walk in W]for t in (2,3)]
    print('PairFold',rates)
    assert rates==[[F(1,32),F(1,24)],[F(7,128),F(3,64)]]
    plant.update(writers=[A[0] for A in W],counts=[[sum(b<3 for a,b in A[t])for A in W]for t in range(4)])
    save('installed',plant)
    packet()
    X=Counter(json.load(open('data/packet.json'))['phases'])
    both=[z for z in plant['8']['rows'][1]['actors'] if all(X[x]for x in z)]
    assert both==[[27,39],[29,71]] and all(X[x] for x in rosters(8)[1])
    for n in ('6','8'):
        for row in plant[n]['rows']:print(n,row['ordered'],row['firstSplits'].get('15'))
    print(plant['8']['splits'],plant['8']['first'],plant['8']['edgesCross'])
    print('PASS · 256 contact charts, full ambient effects, rosters, walkers and weighted packet')
