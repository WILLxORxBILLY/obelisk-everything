"""Run from e6. Carrier = D-reusable public label and one autonomous private bit beyond tag."""
from collections import Counter,defaultdict
from itertools import combinations,product
from functools import lru_cache,reduce
from math import lcm,prod,log2
from fractions import Fraction as F
from pathlib import Path
import json,csv
assert __debug__
data=json.loads(Path('inputs.json').read_text())
X=data['X']; L=data['labels']
V=range(64)
assert X==[x[1] for x in json.loads(Path('../../gate/centre.json').read_text())['phases']]
assert len(X)==512 and set(X)==set(V)
def lin(B,x):
    return reduce(int.__xor__,[c for i,c in enumerate(B) if x>>i&1],0)
D=[lin([32,16,8,52,10,9],x) for x in V]
T=[lin([1,1,2,4,8,8],x) for x in V]
H=[(x&51).bit_count()%2 for x in V]
W=[X.count(x) for x in V]
rows=list(csv.DictReader(open('../../marked/packet.csv')))
assert len(rows)==4382
for v in range(286,294):
    hits=[r for r in rows if int(r['name'])==v]
    assert [int(r['phase']) for r in hits]==list(range(512))
    assert [int(r['X6']) for r in hits]==X
    assert [int(r['four_slide']) for r in hits]==[1-2*H[x] for x in X]
def canon(R):
    a={};return [a.setdefault(z,len(a)) for z in R]
def joint(*R):
    return canon(zip(*R))
def groups(P):
    G=defaultdict(list)
    for x,y in enumerate(P):G[y].append(x)
    return list(G.values())
def labels(blocks):
    return canon([next(i for i,b in enumerate(blocks) if x in b) for x in V])
def counts(B,weight=W):
    return [(sum(weight[x] for x in b if not H[x]),sum(weight[x] for x in b if H[x])) for b in B]
def stable(P):
    return canon(P)==canon([P[y] for y in D])
def orbits(Y):
    A=[];seen=set()
    for x in range(len(Y)):
        o=[]
        while x not in seen:
            o.append(x);seen.add(x);x=Y[x]
        if o:A.append(o)
    return A
O=orbits(D)
TD=[T[D[T.index(t)]] for t in range(16)]
assert all(TD[T[x]]==T[D[x]] and H[x]==H[D[x]]==((T[x]&9).bit_count()%2) for x in V)
assert [A[0] for A in O]==[0,1,3,4,5,7,12,13,17,18,19,51]
assert sum(len(A) for A in O)==64 and all(len(A) in (1,2,4,8) for A in O)
assert [sum(W[x] for x in A)*(-1)**H[A[0]] for A in O]==[14,-55,5,40,-63,28,32,-61,86,42,-77,9]
print('Archive and five-turn projection. Signed source orbits',[(len(A),(-1)**H[A[0]]) for A in O])
def private(P):
    # Search each 4-input tag fibre at one representative of its orbit, then transport.
    z=[None]*64
    for A in orbits(TD):
        xs=[x for x in V if T[x]==A[0]]
        ys=xs
        for _ in A:ys=[D[y] for y in ys]
        for bits in product((0,1),repeat=4):
            if len({(P[x],b) for x,b in zip(xs,bits)})!=4:continue
            if canon(bits)!=canon([bits[xs.index(y)] for y in ys]):continue
            for _ in A:
                for x,b in zip(xs,bits):z[x]=b
                xs=[D[x] for x in xs]
            break
        else:return None
    assert stable(joint(T,z)) and len(set(joint(T,z,P)))==64 and None not in z
    return z
def classify(P):
    c=counts(groups(P));r=[x-y for x,y in c]
    return dict(labels=P,rows=c,U=str(1-sum(F((a-b)**2,a+b) for a,b in c)/512),
                peak=max(map(len,groups(P))),joint=max(map(len,groups(joint(P,T)))),
                free=all(a*b for a,b in c),fair=not any(r),private=private(P))
# Original E6, with exact support witnesses.
def menu(sub):
    return joint(*(L[i-1] for i in sub))
def fair(sub):
    return all(a==b for a,b in counts(groups(menu(sub))))
ids=range(1,18)
assert len(L)==17 and all(stable(p) for p in L)
assert all(fair([i]) for i in ids)
pairs=[s for s in combinations(ids,2) if fair(s)]
def expand(J,A):
    if not A:yield J;return
    for i,x in enumerate(A):
        yield from expand(J+[x],[y for y in A[i+1:] if (x,y) in pairs])
cliques=list(expand([],list(ids)))
M=[a for a in cliques if not any(set(a)<set(b) for b in cliques)]
assert len(M)==12 and all(fair(m) for m in M)
forced=[]
for k in range(1,5):
    for s in combinations(ids,k):
        P=menu(s)
        if len(set(P))==len(set(joint(P,H))):forced.append(s)
assert len(forced)==12 and all(len(s)==4 for s in forced)
assert len(set(menu(ids)))==22
print('Maximal counted menus',M)
print('Four-reader sign decoders',forced)
assert [i for i,p in enumerate(L,1) if classify(p)['joint']<=2]==[9]
assert all(private(p) is None for p in L)
# Aggregate one label-cycle candidate by orbit subset and period.
def blocks(G,k,offsets):
    return [[x for i,r in zip(G,offsets) for j,x in enumerate(O[i]) if (r+j)%k==p] for p in range(k)]
def subsets():
    for s in range(1,1<<12):
        G=[i for i in range(12) if s>>i&1]
        if len({H[O[i][0]] for i in G})!=2:continue
        for k in (1,2,4,8):
            if all(len(O[i])%k==0 for i in G):yield s,G,k
def market(kind):
    bank=defaultdict(list)
    for s,G,k in subsets():
        b=blocks(G,k,[0]*len(G))
        if kind=='equal marks' and any(a!=c for a,c in counts(b,[1]*64)):continue
        bank[G[0]].append((s,k,b))
    @lru_cache(None)
    def profile(s):
        if s==0:return {0:(0,[])}
        ans={}
        for j,k,b in bank[(s&-s).bit_length()-1]:
            if j&s!=j:continue
            for m,(r,g) in profile(s^j).items():
                v=max(r,len(b[0]))
                if m+k not in ans or ans[m+k][0]>v:ans[m+k]=v,b+g
        return ans
    return profile(4095)
curves={kind:market(kind) for kind in ('free','equal marks')}
for k,r in curves.items():
    print('Fixed label count -> smallest peak under',k,{n:v for n,(v,g) in sorted(r.items())})
    for n,(v,g) in r.items():
        p=labels(g)
        assert stable(p) and len(set(p))==n and classify(p)['free'] and classify(p)['peak']==v
# Integer comparison of defect loss and exponential negative conditional entropy.
den=lcm(*range(1,513))
@lru_cache(None)
def value(a,b):
    return (a-b)**2*(den//(a+b)),a**a*b**b,(a+b)**(a+b)
def cost(c):
    v=[value(a,b) for a,b in c]
    return sum(s[0] for s in v),prod(s[1] for s in v),prod(s[2] for s in v)
def cmp(j,i,r):
    return j[0]-i[0] if r==0 else j[1]*i[2]-i[1]*j[2]
def update(dst,key,t,b,n,r):
    if key not in dst or cmp(t,dst[key][0],r)<0:dst[key]=[t,b,n]
    elif cmp(t,dst[key][0],r)==0:dst[key][2]+=n
bank=defaultdict(dict); tested=0
for s,G,k in subsets():
    if 2 in G and k!=2 or 6 in G and k!=4:continue
    # Normalized first offset 0, same public/tag multiplicities in all positions up to a permutation.
    b=blocks(G,k,[0])
    def emit(i):
        global tested
        if any(v>2 for v in Counter(T[x] for x in b[0]).values()):return
        if i==len(G):
            tested+=1
            t=cost(counts(b))
            lst=bank[G[0]].setdefault(s,{})
            for r in (0,1):
                if r in lst and cmp(t,lst[r][0],r)>0:continue
                update(lst,r,t,[z[:] for z in b],1,r)
            return
        a=O[G[i]]
        for j in range(k):
            for u,x in enumerate(a):b[(u+j)%k].append(x)
            emit(i+1)
            for z in b:del z[-(len(a)//k):]
    emit(1)
@lru_cache(None)
def solve(S,r):
    if not S:return (0,1,1),[],1
    best={}
    for s,cand in bank[(S&-S).bit_length()-1].items():
        if s&S!=s:continue
        tail=solve(S^s,r)
        if tail is None:continue
        (a,b,c),z,n=cand[r];(e,f,g),u,j=tail
        update(best,0,(a+e,b*f,c*g),z+u,n*j,r)
    return best.get(0)
sol=[]
for r in (0,1):
    (u,p,q),b,n=solve(4095,r)
    a=labels(b);R=classify(a)
    assert n==1 and stable(a) and R['free'] and R['private'] is not None and R['joint']==2
    assert F(R['U'])==F(17038881271,17082868992)>F(507,512)
    assert q>2**507*p
    print('Optimum',r,'number',n,'U',R['U'],'C',round((log2(q)-log2(p))/512,13),R['rows'])
    sol.append(R)
assert sol[0]==sol[1]
assert tested==358024
print('Tested',tested,'cycles on',sum(map(len,bank.values())),'subsets')
free=curves['free'];flat=curves['equal marks']
P9=classify(L[8])
assert P9['fair'] and P9['joint']==2 and P9['private'] is None
assert max(free)==max(flat)==21 and min(z[0]for z in free.values())==9 and min(z[0]for z in flat.values())==16
out=dict(D=D,T=T,H=H,W=W,orbits=O,menus=M,decoders=forced,
         history=P9,best=sol[0],support={k:{n:labels(b)for n,(v,b)in r.items()}for k,r in curves.items()})
Path('front.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
