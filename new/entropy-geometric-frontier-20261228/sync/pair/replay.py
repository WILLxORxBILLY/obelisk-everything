"""Independent rational replay for PairFold-6-v1 and the installed contact lift."""
from fractions import Fraction as F
from math import lcm,log2,sqrt
from collections import Counter
from pathlib import Path
from itertools import combinations,product
import hashlib,os,sys,json
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError("assertions required")
def load(src,h):
    w=Path(src).read_bytes()
    assert hashlib.sha256(w).hexdigest()==h
    return json.loads(w)
r=load("six.json","d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c")
rig=load("../../capture/rig.json","544f098041ce9fdb188cb6421974fc974118c41ea4d0c90ecbaa724eb59145d9")
def dot(a,b):return sum(m*n for m,n in zip(a,b,strict=True))
def mul(A,B):return [[dot(row,col)for col in zip(*B)]for row in A]
def mat(n):return [[0]*n for _ in range(n)]
def exact(x):
    assert int(x)==x
    return int(x)
def diag(n):return [[int(i==k)for i in range(n)]for k in range(n)]
def lin(A):
    m=len(A);n=len(A[0]);D=1;i=0
    aug=[list(map(F,a+e))for a,e in zip(A,diag(m))]
    for j in range(n):
        for s in range(i,m):
            if aug[s][j]:break
        else:continue
        if i!=s:aug[s],aug[i]=aug[i],aug[s];D=-D
        f=aug[i][j];D*=f
        aug[i]=[x/f for x in aug[i]]
        for k in range(m):
            if k!=i and aug[k][j]:
                aug[k]=[y-aug[k][j]*x for x,y in zip(aug[i],aug[k])]
        i+=1
    return i,(exact(D)if n==m==i else 0),[row[n:]for row in aug]
def evolution(M,T):
    # Full lower/upper lift in place of the peer folded transition.
    n=len(M)
    W=[[M[i][j]+M[j][i]for j in range(n)]for i in range(n)]
    hist=[]
    for t in range(T+1):
        hist.append([F(sum(W[i][j]for i in range(k+1)for j in range(k+1)),2) for k in range(n-1)])
        W=[[sum(W[i+u][j+v]if 0<=i+u<n and 0<=j+v<n else W[i][j] for u,v in [(0,1),(0,-1),(1,0),(-1,0)]) for j in range(n)] for i in range(n)]
    return hist
K=range(5);C=list(combinations(K,2))
def square(n,a,b):
    m=mat(n)
    m[a][b]=m[a+1][b+1]=1;m[a+1][b]=m[a][b+1]=-1
    return m
def read(tap):return [Y[tap[0]][tap[1]]for Y in hist]
for w0 in r['six_bin_controls']+[r['original_I_II'],r['last_four']]:
    n,a,b=map(w0.get,['n','a','b'])
    for j,key in enumerate(['aligned','crossed']):
        M=mat(n);M[a][b+j]=M[a+1][b+1-j]=1
        out=evolution(M,n-2)
        for t,y in enumerate(out):
            assert [v/(2*4**t)for v in y]==list(map(F,w0[key][t]))
hist=[evolution(square(6,a,b),15)for a,b in C]
P=list(map(tuple,r['row_ti']))
assert list(map(tuple,r['column_ab']))==C
B=[read(q)for q in P]
assert B==r['integer_rows'] and [4**t for t,i in P]==r['tick_denominators']
assert [dot(w,r['signed_test']['X'])/d for w,d in zip(B,r['tick_denominators'])]==list(map(F,r['signed_test']['y']))
U=lin(B)[2]
assert [[v*d for v,d in zip(w,r['tick_denominators'])]for w in U]==[list(map(F,row))for row in r['physical_inverse']]
for j,w0 in enumerate(r['six_bin_controls']):
    assert [row[j]/(2*d) for row,d in zip(B,r['tick_denominators'])]==list(map(F,w0['installed']))
print('Physical measurements, 12 positive pairs, signed test and decoder agree with PairFold-6-v1')
def combine(col):
    A=mat(6)
    for (a,b),m in zip(C,col,strict=True):
        for i,j in product(range(2),repeat=2):A[a+i][b+j]+=(-1)**(i+j)*m
    assert not any(map(sum,A)) and not any(map(sum,zip(*A)))
    return A
def check_gap(plan,num,den):
    # Enumerate output prefixes in the open error cube. Integer preimages
    # require every row of the inverse integral on a candidate output.
    F0=F(num,den)
    winning=None
    for parity in [0,1]:
        keys=[q for q in plan if q[0]%2==parity]
        cols=[i for i,(a,b)in enumerate(C)if (a+b)%2==parity]
        _,D,W=lin([[read(q)[i]for i in cols]for q in keys])
        assert D
        L=abs(D);V=[[exact(z*L)for z in row]for row in W]
        radii=[int(F0*4**t)for t,i in keys]
        witness=None
        for yp in product(*(range(-d,d+1)for d in radii[:-1])):
            m=max(F(abs(y),4**t)for y,(t,i)in zip(yp,keys))
            shifts=[dot(row[:-1],yp)%L for row in V]
            for y in range(-radii[-1],radii[-1]+1):
                if not y and not m:continue
                if (shifts[0]+V[0][-1]*y)%L:continue
                if any((h+row[-1]*y)%L for row,h in zip(V,shifts)):continue
                assert max(m,F(abs(y),4**keys[-1][0]))==F0
                if witness is None:
                    x=[0]*10
                    for i,row in zip(cols,W):x[i]=exact(dot(row,yp+(y,)))
                    witness=x
        if witness is not None:winning=witness
    return winning
def schedule(name,p,num,den):
    b=[read(q)for q in p]
    d=lin(b)[1]
    assert d
    # Check both parity blocks even when a witness already occurs in the first.
    w=check_gap(p,num,den)
    assert w and max(abs(dot(row,w))/4**t for row,(t,i) in zip(b,p))==F(num,den)
    Qmin=sum(abs(x)for row in combine(w)for x in row)//2
    print(name,'det',d,'gap',F(num,den),'attainable from denominator',Qmin,'witness',w)
    return dict(name=name,queries=p,ranks=list(range(11)),det=d,gap=[num,den],witness=w,Qmin=Qmin)
plans=[schedule('Peer',P,1,256),
       schedule('Three sites',list(product(range(1,4),[0,2,3]))+[(4,2)],6,256),
       schedule('Two sites',list(product(range(1,6),[0,3])),12,1024),
       schedule('One site',[(t,0)for t in [1,2,3,4,5,6,7,8,9,11]],759,4**11)]

def rank(columns):
    w={}
    for row in columns:
        v=list(row)
        for j in range(len(v)):
            f=v[j]
            if not f:continue
            if j not in w:w[j]=[x/f for x in v];break
            v=[a-f*b for a,b in zip(v,w[j])]
    return len(w)
ranks={''.join(map(str,p)):[rank([read(q)for q in product(range(1,t+1),p)]) for t in range(1,16)]
       for k in range(1,6)for p in combinations(K,k)}
assert [next(t for t in range(1,16)if any(s[t-1]==10 for p,s in ranks.items() if len(p)==c))for c in range(1,6)]==[11,5,4,4,4]
assert set(p for p,s in ranks.items()if len(p)==2 and s[4]==10)=={'01','03','14','34'}
assert {p:s[-1]for p,s in ranks.items()if len(p)==1}=={'0':10,'1':7,'2':4,'3':7,'4':10}
assert [s[:4] for p,s in ranks.items() if len(p)==5]==[[4,7,9,10]]
for (p,T,x,g)in [([0,1],5,[0,0,0,-1,0,0,0,0,1,0],F(4,1024)),
                    ([0],11,plans[-1]['witness'],F(759,4**11))]:
    assert max(abs(dot(read((t,k)),x))/4**t for t,k in product(range(1,T+1),p))==g
print('All 31 cut banks through dimension 15 agree with the site barriers')
scaled=[lcm(*(x.denominator for x in c))for c in zip(*U)]
deltas=[combine([exact(x*s)for x in col])for col,s in zip(zip(*U),scaled)]
base=[[sum(max(-M[i][j],0)for M in deltas)for j in range(6)]for i in range(6)]
Q=sum(map(sum,base))
for i,M in enumerate(deltas):
    W=evolution(M,4)
    assert [W[t][k]for t,k in P]==[s*int(i==j)for j,s in enumerate(scaled)]
for u in range(1024):
    L=[[base[i][j]+sum(M[i][j] for q,M in enumerate(deltas)if u>>q&1)for j in range(6)]for i in range(6)]
    assert sum(map(sum,L))==Q and min(map(min,L))>=0
assert Q==81 and scaled==[1,1,1,1,1,1,1,3,1,4]
assert sum(81*4**t for t in range(1,5))==27540
print('1024 positive tables, denominator',Q,'scales',scaled,'substitutions',[sum(abs(x)for row in M for x in row)//2 for M in deltas])
cube=dict(Q=Q,base=base,deltas=deltas,scaled=scaled,calibration=[exact(evolution(base,4)[t][i])for t,i in P])
power=range(512);h=rig['sign'];G=rig['series'][18]['bits']
patterns=[sum(G[(i+j)%512]<<j for j in range(10))for i in power]
def H(vals):return sum(-p*log2(p) for p in vals if p)
A=F(4,147)
def price(mask):
    g=Counter(x&mask for x in patterns)
    gs=Counter(x&mask for x,r in zip(patterns,h)if r)
    ua=sum(F(4*gs[x]*(n-gs[x]),n)for x,n in g.items())/512
    ig=H(n/512 for n in g.values())
    ca=H(n/512 for x,c in g.items() for n in [gs[x],c-gs[x]])-ig
    u=ua*A
    p=(1+sqrt(F(36,49)+u))/2
    S=H([p,1-p])
    success=F(sum(max(gs[x],n-gs[x]) for x,n in g.items()),512)
    return dict(cells=len(g),largest=max(g.values()),U=u,C=float(A)*ca,S=S,total=S+float(A)*ca,bits=ig,success=success)
prefix=[price((1<<j)-1)for j in range(11)]
daily=[price(mask)for mask in range(1024)]
assert prefix[0]['U']==A and prefix[1]['U']==F(51,7168)
assert prefix[-1]['cells']==245 and prefix[-1]['largest']==17
safe=[j for j in range(1,1024,2)if daily[j]['U']==prefix[1]['U']]
print('Free refinements of first bit among all 512 supersets',safe)
for i,z in enumerate(prefix):print(i,z['cells'],z['largest'],z['U'],'%.10f'%z['total'],z['success'])
for i in range(10):
    assert any(x^(1<<i)in patterns for x in patterns)
assert safe==[1] and prefix[-1]['U']==F(673,282240)
assert all(row['success']==F(119,128)for row in prefix[1:7])
assert prefix[-1]['success']==F(247,256)
def question_sets():
    # Counted fair labels used solely in the explicit cq example.
    from math import comb
    prices=[]
    for b in range(11):
        seen=[sum(i in s for s in combinations(range(10),b))for i in range(10)]
        assert all(F(x,comb(10,b))==F(b,10)for x in seen)
        # P(error word e | prediction), according to its Hamming weight.
        err=[F(comb(10-k,b),2**(10-b)*comb(10,b)) for k in range(11)]
        law=[e*comb(10,k) for k,e in enumerate(err)]
        assert law==[F(comb(10-b,k),2**(10-b))for k in range(11)]
        assert sum(law)==1 and sum(k*p for k,p in enumerate(law))==F(10-b,2)
        secret=10-H([float(err[x.bit_count()])for x in range(1024)])
        assert abs(secret-(10-H(map(float,law))-sum(float(p)*log2(comb(10,k)) for k,p in enumerate(law))))<1e-11
        radius=F(b,10)
        def info(r):return 1-H([(1+r)/2,(1-r)/2])
        if 0<b<10:assert secret>10*info(float(radius))
        prices.append(dict(b=b,success=F(10+b,20),I=secret,chi=info(float(radius)),public=info(sqrt(radius))))

        if b<10:assert radius+F(1,10)==F(b+1,10)
    return prices
prices=question_sets()
for i,z in enumerate(prefix):
    assert z['cells']==len(set(x%(1<<i)for x in patterns))
forecast=dict(patterns=patterns,prefix=prefix,safe=safe)
data=dict(coords=C,rows=[[[exact(x)for x in read((t,k))]for k in K]for t in range(1,12)],plans=plans,
          cube=cube,packet=forecast,ranks=ranks,prices=prices)
f=Path('data.json')
txt=json.dumps(data,default=str,separators=(',',':'))+'\n'
if '--build' in sys.argv:f.write_text(txt)
assert f.read_text()==txt
print('PASS')
