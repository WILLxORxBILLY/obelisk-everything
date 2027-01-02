"""Exact ten-case oracle, all panels and minimal separators. No stored charts used for generation."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import csv,json,sys
assert __debug__
S=(24,72,88,96,132,144,152,205,219,242)
T=(20,40,56,75,93,96,98,120,144,248)
R=[22,41,73,134,97,146,148,104]
E=[1<<i for i in range(8)]
P=[4,1,2,32]
def par(x):return x.bit_count()%2
def read(x,p=P):return sum(par(x&a)<<j for j,a in enumerate(p))
def wt(a,t=S):return sum(par(x&a)for x in t)
def hist(arr):return dict(sorted(Counter(arr).items()))
V=range(256)
beta=list(map(lambda a:read(a,R),V))
def move(t,a):return tuple(sorted(x^(beta[a]if par(x&a)else 0)for x in t))
def span(p):
 s=[0]
 for x in p:s+=[x^y for y in s]
 return s
def perp(w):return [i for i in V if all(not par(beta[a]&i)for a in w)]
def basis(w):
 p=[]
 for a in w:
    if a not in span(p):p.append(a)
 return p
def charts():
 q=[S];seen={S}
 for t in q:
    for a in E:
        u=move(t,a)
        if u not in seen:q.append(u);seen.add(u)
 assert len(q)==12096
 return q
def sig(t,v=P):return tuple(sorted(read(x,v)for x in t))
def bits(w):return sum({1<<x for x in w})
def dump(name,v):Path('evidence/'+name+'.json').write_text(json.dumps(v,sort_keys=True,indent=1)+'\n')
def cheap(i):
 a,b,c,d,e=[i>>j&1 for j in range(5)]
 return ((a&b)^a^e)&((c&(b^d))^b^c^d^e)^b^e
def strong(i):
 a,b,c,d,e=[i>>j&1 for j in range(5)]
 g=a&(b^d);h=c&d
 q=b^c^g^h;u=a^b^d^g;v=c^d^h
 w=u^v^(u&v)
 return q^((e^b)&(q^w))
def check(C):
 assert move(move(S,8),14)==T and move(T,32)!=T and move(S,32)==S
 assert all(wt(a,T)%4==wt(a)%4 for a in V)
 assert all(sum(par(a&x)*par(b&x)for x in t)%2==par(beta[a]&b) for t in (S,T)for a in V for b in V)
 assert set(sig(S))==set(sig(T))
 G=span(P)
 assert all(bits(sig(move(z,a)))==bits(sig(z))for z in (S,T) for a in G if wt(a)%4==2)
 assert all(bits(sig(move(S,a)))==bits(sig(move(T,a)))for a in G)
 rivals=[t for t in C if set(sig(t))==set(sig(S))]
 assert len(rivals)==26 and not any(move(S,a)in rivals[1:]for a in V if wt(a)==6)
 assert set(wt(a)for a in P)=={2} and [wt(a,T)for a in P]==[2,2,2,6]
 assert [t for t in C if all(wt(a,t)==2 for a in P)]==[S]
 assert [t for t in C if sig(t).count(0)>=4]==[S]
 assert [t for t in C if oneLap(t)==t]==[S]
 assert all(oneLap(oneLap(oneLap(oneLap(oneLap(t)))))==t for t in (S,T))
 zero=hist(sig(t).count(0)for t in C)
 data=dict(S=S,T=T,P=P,R=R,rivals=rivals,zero=zero,lap=[S,T,oneLap(T)],adjacent=move(S,8))
 print('Equal B, q and four-grade support. Weight vector',[wt(a,T)for a in P],'zero fibres',zero)
 for probe in [8,64]:
    y=P+[probe]
    rr=[sig(t,y)for t in C]
    M=[bits(i) for i in rr]
    assert sum(m==M[0]for m in M)==1
    target=M[0];empty=((1<<32)-1)^target
    dist=hist(sum(empty>>x&1 for x in z)for z in rr)
    assert sorted(dist)[1]==(4 if probe==8 else 2)
    fail=hist(sum(1 for a in z if (1<<a)&empty)for z in rr)
    costs=lower(M,probe)
    data[probe.__str__()]=dict(dist=dist,lower=costs)
    if probe!=8:continue
    assert empty==sum(strong(i)<<i for i in range(32))
    ch=hist(sum(map(cheap,z))for z in rr)
    assert ch[0]==1 and min(k for k in ch if k)==3
    cr=[z for z in rr if sum(map(cheap,z))==3][0]
    data.update(cheap=ch,cheapTable=list(map(cheap,range(32))),strongTable=list(map(strong,range(32))),three=cr)
    # Four actors retained, with exactly one extra port. All principal subpanels.
    omit=[]
    for i in range(5):
        w=y[:i]+y[i+1:];s=set(sig(S,w))
        omit.append(sum(set(sig(t,w))==s for t in C))
    data['omit']=omit
    print('Five grades',y,'single omission collisions',omit,'cheap',ch,'robust',dist)
 dump('cut',data)
def oneLap(t):
 for x in P:t=move(t,x)
 return t
def lower(M,r):
 # An acceptance predicate labelled 0 on all target patterns must hit every difference set.
 x=M[0];small=[]
 for k in sorted({v&~x for v in M[1:]},key=lambda a:(a.bit_count(),a)):
    if not any(k&v==v for v in small):small.append(k)
 assert all(small)
 s=sum(i for i in small if i.bit_count()==1)
 assert not s&x
 # A difference direction for a 2-product, 5-variable predicate must complement it.
 tests=set()
 for d in range(1,32):
    seq=[0]
    for i in range(32):
        if i<(i^d):
            seq=[z|1<<j for z in seq for j in (i,i^d)if not (x>>j&1 or s>>(j^d)&1)]
    tests.update(z for z in seq if all(z&v for v in small))
 def degree(z):
    a=[z>>i&1 for i in range(32)]
    for b in [1,2,4,8,16]:
        for i in range(32):
            if i&b:a[i]^=a[i^b]
    return max(i.bit_count()for i,v in enumerate(a)if v)
 assert tests and min(map(degree,tests))>=4
 print('Extra grade',r,'minimal excluded-pattern sets',hist(v.bit_count()for v in small),'complement degrees',hist(map(degree,tests)))
 receipt=dict(minimal=small,functions=sorted(tests))
 if r==8:
    # Only one truth table attains minimum distance four, even before the degree restriction.
    avail=[i for i in range(32)if not ((x|s)>>i&1)]
    rows=sorted({sig(t,P+[8]) for t in globalCases[1:]})
    assert len(avail)==10
    opt=[]
    for k in range(1<<len(avail)):
        z=s^sum(1<<v for j,v in enumerate(avail) if k>>j&1)
        if all(sum(z>>i&1 for i in row)>=4 for row in rows):opt.append(z)
    assert opt==[((1<<32)-1)^x] and degree(opt[0])==5
    receipt['dist4']=opt
 return receipt
def rref(n,k):
 for p in combinations(range(n),k):
  allvars=[(j,i)for j,u in enumerate(p)for i in range(u+1,n)if i not in p]
  for x in range(1<<len(allvars)):
   q=[1<<i for i in p]
   while x:
    j,i=allvars[(x&-x).bit_length()-1];q[j]|=1<<i;x&=x-1
   yield q
def classify(C):
    X=set(span(P));Y=set(perp(P))
    assert len(X)==len(Y)==16 and X&Y=={0}
    local=[a for a in V if wt(a)==2]
    assert len(local)==20 and set(local)<=X|Y
    banned={a for a in V if wt(a)==6}
    assert len(banned)==100
    W=set();n=0
    for t in rref(8,3):
        n+=1;u=tuple(sorted(span(t)))
        if not banned.intersection(u):W.add(u)
    assert (n,len(W))==(97155,3555)
    print('Dual 3-spaces',n,'excluded by hidden single turn',n-len(W),'remain',len(W))
    parts=[];success=set()
    while W:
        u=min(W);q=[u];W.remove(u)
        for v in q:
            for a in local:
                g=tuple(sorted(x^a if par(x&beta[a])else x for x in v))
                if g in W:W.remove(g);q.append(g)
        p=basis(perp(u));assert len(p)==5
        image=[1<<read(x,p)for x in V]
        ix=[sum({image[x]for x in c})for c in C]
        good=[j for j,v in enumerate(ix)if v==ix[0]]
        inside=ix.count(ix[0])
        assert inside==sum(v&~ix[0]==0 for v in ix)
        part=dict(size=len(q),panel=p,W=u,aliases=inside,other=C[good[1]]if inside>1 else None)
        for v in q:
            assert (inside==1)==(set(v)<=X or set(v)<=Y)
            if inside==1:success.add(tuple(perp(v)))
        parts.append(part)
    assert len(parts)==15 and len(success)==30
    # Four-dimensional subspaces covered by successful 5-panels.
    counts=Counter()
    for v in success:
        b=basis(v)
        for mask in range(1,32):
            counts[tuple(sorted(x for x in v if par(span(b).index(x)&mask)==0))]+=1
    saturated={k for k,v in counts.items()if v==15}
    assert saturated=={tuple(sorted(z))for z in [X,Y]}
    for z in saturated:
        p=basis(z);im=set(sig(S,p))
        assert sum(set(sig(t,p))==im for t in C)==26
    print('All 15 residual orbits',[(v['size'],v['aliases'])for v in parts])
    print('Successful panels',len(success),'incidence on 4-dimensional subspaces',hist(counts.values()))
    dump('panels',parts)
if __name__=='__main__':
    globalCases=charts()
    if len(sys.argv)>1:
        ref=set(tuple(map(int,x[:10])) for x in list(csv.reader(open(sys.argv[1])))[1:])
        assert set(globalCases)==ref
    check(globalCases);classify(globalCases)
