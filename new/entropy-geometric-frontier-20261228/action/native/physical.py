"""Exact counts in the plane, the two-letter square and the raw packet."""
from collections import defaultdict
from itertools import product
from pathlib import Path
from hashlib import sha256
import csv
if not __debug__:raise RuntimeError('enable assertions')
study=Path(__file__).resolve().parents[2]
samples=('Plane','Packet','Menus')
def bit(x):return x.bit_count()&1
def B(x,y):return bit((((x&5)<<1)^((x&10)>>1))&y)
def T(a,x):return x ^ (B(a,x)*a)
def plane():
    e,f,g,h,t=1,2,3,4,8
    first=[T(g,e),T(f,e)]
    second=[T(e,x) for x in first]
    third=[T(u,x) for u,x in zip([f,g],second)]
    future=[T(f,x) for x in first]
    a=g^t
    b=f^t^h
    place=[T(b,T(a,x)) for x in first]
    undo=[T(a,T(b,x)) for x in place]
    assert first==[f,g] and second==[g,f] and third==[e,e]
    assert place==[e^t,e^t^h] and undo==first
    assert all([T(u,x) for x in first]!=place for u in range(16))
    def col(u,S):return [B(u,x) for x in S]
    return (dict(one=col(e,first),zero=[0,0],wit=col(f,first),step=col(e,second),
                 endbit=col(e,third),endmark=col(f,third),future=col(e,future),
                 same=col(e,place),restored=col(f,place),tag=col(t,place),
                 base=col(h,place),inv=col(f,undo)),
            dict(o=0,g=g,x=f,y=g,a=a,b=b,r=place[0],s=place[1]))
def history():
    def recurse(x,trace,mapping,domain):
        if x==1 and trace:records[trace].append((mapping,domain))
        if len(trace)==12:return
        for a in (1,2,3):
            if B(a,x):
                recurse(T(a,x),trace+(B(1,x),),tuple(T(a,y) for y in mapping),
                        tuple(i for i in domain if B(a,mapping[i])))
    records=defaultdict(list)
    recurse(1,(),tuple(range(4)),(1,2,3))
    totals=defaultdict(int)
    for trace,L in records.items():
        n=len(trace)
        r=trace.count(0)
        assert all(a|b for a,b in zip(trace,trace[1:]+trace[:1]))
        assert len(L)==2**r
        assert all(m==tuple(T(1,x) if n%2 else x for x in range(4)) for m,d in L)
        assert sum(d==(1,) for m,d in L)==2**r-2*(2*r==n)
        totals[n]+=len(L)
    assert all(totals[n]==(2**n+2*(-1)**n)//3 for n in range(1,13))
    print("Plane, closed all-hit histories through 12 calls",dict(sorted(totals.items())))
    print("Singleton domain at balanced lengths",[(2*r,2**r-2)for r in range(1,7)])
# Coordinates c,a,b,l,h,t. The nonzero pairings are ca,cb,bl,ht.
def C(x,y):
    return bit((((x&1)*6)^((x&2)>>1)^((x&4)>>2)^((x&4)<<1)^
                ((x&8)>>1)^((x&16)<<1)^((x&32)>>1))&y)
def R(a,x):return x^(C(a,x)*a)
def square():
    c,a,b,l,h,t=[1<<j for j in range(6)]
    u=c^t
    v,w=R(a,u),R(b,u)
    z,j=R(b,v),R(a,w)
    m=l^a^h
    p,q=[R(m,R(l,x)) for x in (v,w)]
    assert (v,w,z,j,p,q)==(u^a,u^b,u^a^b,u^a^b,v,w^a^h)
    undo=[R(l,R(m,x)) for x in (p,q)]
    assert undo==[v,w]
    def col(x,S):return [C(x,y) for y in S]
    bare=[R(m,R(l,R(y,c))) for y in (a,b)]
    assert all(C(b,x)==0 for x in bare)
    first=[v,w]
    common=dict(u=u,v=v,w=w,z=z,m=m)
    small=(dict(start=col(c,[u,u]),sign=col(c,first),endbit=col(c,[z,j]),aa=col(a,first),
                bb=col(b,first),choice=col(l,first),finaltag=col(l,[z,j]),
                response=col(c,[p,q]),dirty=col(b,[p,q]),mark=col(t,[p,q]),
                undo=col(c,undo),bare=col(b,bare)),dict(**common,j=j,p=p,q=q))
    left=[u,v,w,z]
    right=[v,w,R(l,w),R(m,w),q]
    def reusable(S,menu,probes):
        def row(x):return tuple(C(i,x) for i in probes)
        assert all({R(i,x) for x in S}==set(S) for i in menu)
        return all((row(x)==row(y))==(row(R(i,x))==row(R(i,y)))
                   for i in menu for x,y in product(S,repeat=2))
    assert reusable(left,[a,b],[c]) and reusable(left,[a,b],[c,l])
    assert not reusable(right,[l,m],[c]) and reusable(right,[l,m],[c,l])
    menus=(dict(sign=col(c,left),label=col(l,left),sbit=col(c,right),lbit=col(l,right),
                bbit=col(b,right)),common)
    return small,menus
def counts():
    c,a,b,l,h,t=[1<<i for i in range(6)]
    D={x for x in range(64) if C(a,x) and C(b,x)}
    assert len(D)==16 and {u for u in range(64) if all(C(u,x)for x in D)}=={a,b}
    assert all({R(u,x) for x in D}==D for u in [a,b])
    assert all(C(c,R(u,x))==1-C(c,x) for u in [a,b] for x in D)
    allx=tuple(range(64))
    def guarded(word):
        G=allx
        U=set(allx)
        for u in word:
            U={x for x in U if C(u,G[x])}
            G=tuple(R(u,x) for x in G)
        return G,U
    ab=guarded((a,b))
    assert ab==guarded((b,a)) and ab[1]==D and ab[0]!=allx
    print("Local packet rank 6, common domain 16, common choices 2")
    for n in range(2,11,2):
        size=[set(),set()]
        for word in product((a,b),repeat=n):
            G,U=guarded(word)
            assert (U==D)==(len(set(word))==2)
            if U!=D:continue
            x=c
            prefixes=[]
            for u in word:
                x=R(u,x)
                prefixes.append(C(l,x))
            key=prefixes[-1]
            assert G==(ab[0] if key else allx)
            prefix=tuple(prefixes[:-1])
            assert prefix not in size[key]
            size[key].add(prefix)
        assert list(map(len,size))==[2**(n-1)-2,2**(n-1)]
        print("Calls",n,"exact D, total identity / total AB",*map(len,size))
def raw():
    src=study/'signed/atlas/partition1.csv'
    assert sha256(src.read_bytes()).hexdigest()=='b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
    with src.open() as f:rows=[tuple(map(int,r[:4])) for r in list(csv.reader(f))[1:]]
    assert len(rows)==4382 and sum(z[-1]for z in rows)==150528
    assert rows[:286]==[(i,0,1 if i<269 else -1,512)for i in range(286)]
    a,b,c,l,h,t=[1<<i for i in [9,10,12,13,14,15]]
    def cmp(x,y):
        return bit(((4095*int(bool(x&c)))^(c*bit(x&4095))^((x&b)<<3)^((x&l)>>3)^
                    ((x&h)<<1)^((x&t)>>1))&y)
    def turn(q,x):return x^(q*cmp(q,x))
    def boundary(q,A):
        w=(q>>1&63)|((q>>7)<<10)
        w|=((A^w^(w>>3))&7)<<6
        w|=(bit(w)^(q&1))<<9
        return w|c
    m=l^a^h
    assert all(turn(u,0)==0 for u in [a,b,l,m])
    for A in range(8):
        off=boundary(0,A)
        P=[off,a,b,l,h,t]
        assert all(cmp(x,y)==C(1<<i,1<<j)
                   for i,x in enumerate(P)for j,y in enumerate(P))
        for q in range(512):
            x=boundary(q,A)
            assert rows[286+A*512+q]==(286+A,q,(-1)**cmp(c,x),1)
            assert turn(a,x)==boundary(q^1,A) and turn(b,x)==boundary(q^129,A)
            assert all(cmp(u,x^a)==cmp(u,x^b) for u in [1<<j for j in range(13)])
            assert cmp(l,x^a)!=cmp(l,x^b)
            y=turn(m,turn(l,x^t))
            assert y==boundary(q^(q>>7&1),A)^t^(h*(q>>7&1))
            assert turn(l,turn(m,y))==x^t
            assert (turn(m,turn(l,x))&l)!=0
    print("4382 rows, 150528 counted, 4096 AB and listener checks, 286 inert flats")
def replay(native=None):
    local,menu=square()
    tables=dict(Plane=plane(),Packet=local,Menus=menu)
    if native is not None:
        for name,(cols,states) in tables.items():
            got=native[name]
            assert {k:v for k,v in got.items() if isinstance(v,list)}==cols
            assert {k:v['coord'] for k,v in got.items() if isinstance(v,dict) and 'coord' in v}==states
        print("Every native read and named profile agrees with its independent table")
    history()
    counts()
    raw()
    print("PASS")
if __name__=='__main__':
    replay()
