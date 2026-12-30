"""Report 22. Exact composition, independent local tables and controller checks."""
from collections import defaultdict, deque, Counter
from fractions import Fraction as Q
from pathlib import Path
from itertools import product, chain
import sys, json, hashlib, csv
if not __debug__: raise RuntimeError("Assertions required")
root=Path(__file__).resolve().parent
examples=('Joined','Apart','Move','Pair','Shear','Guard')

def local(out):
    # Independent reconstruction, followed by comparison to the native columns.
    L={}
    for key in ('Joined','Apart'):
        t=defaultdict(list)
        for i in range(4):
            a,b=i&1,i>>1
            l,r=(a^b,a^b) if key=='Joined' else (a,b)
            for k,v in dict(firstReady=1,secondReady=1,left=l,right=r,
                rightAfter=r^(key=='Joined'),p0=a,q0=b,fusedReady=0,fused=l^r,zero=0).items():
                t[k].append(v)
        L[key]=dict(t)
    t=defaultdict(list)
    for i in range(8):
        u,v,w=i&1,i>>1&1,i>>2
        for k,f in dict(u=u,v=v,w=w,nextU=1-u,nextV=1-v,nextW=1-w,
                  sign=u^v^w,nextSign=1^u^v^w,odd=1,even=0,zero=0).items():t[k].append(f)
    L['Move']=dict(t)
    t=defaultdict(list)
    for a,b,c,d in product(range(2),repeat=4):
        y,z=a^b,c^d
        for k,f in dict(first=a,next=b,third=c,last=d,one=1,zero=0,y=y,z=z,bridge=b^c,
                 parity=y^z,plus=(1-y)*z,minus=y*z,union=y|z,replay=a,fused=a^b^c^d).items():
            t[k].append(f)
    L['Pair']=dict(t)
    t=defaultdict(list)
    for i,j,k in product(range(2),repeat=3):
        for a,v in dict(a=i,b0=j,g=k,nextA=i^j,nextB=j,nextG=k^j,live=1,
                     nextLive=1,sign=i^j,nextSign=i,zero=0,firstBit=1,secondBit=1).items():
            t[a].append(v)
    L['Shear']=dict(t)
    L['Guard']=dict(u=[0,1,0,1],v=[0,0,1,1],firstHit=[0,1,0,1],gone=[0]*4,zero=[0]*4,
                    **{k:[0,1,0,0] for k in ('secondHit','alive','retained','sign','expect')})
    if out is not None:
        for k,r in L.items():
            for a,v in r.items(): assert out[k][a]==v,(k,a)
        return out
    return L

def encode(M):
    def triple(x,i,j,k):return M['sign'][((x>>i)&1)+2*((x>>j)&1)+4*((x>>k)&1)]
    def code(x):
        R=sum(triple(x,j,j+3,j+6)<<j for j in range(3))
        n=(R.bit_count()&1)^triple(x,9,10,11)
        assert n==x.bit_count()&1
        return 512*R+2*((x&63)+64*(x>>10))+n
    forward=[code(x) for x in range(4096)]
    assert sorted(forward)==list(range(4096))
    return forward

def active(x):return x%4096
def sign(x):return active(x).bit_count()&1

def pulse(x,y):
    # Binary active encoding. Endpoint test selects an odd actor or the identity.
    assert x//4096==y//4096
    t=x^y
    assert t==0 or t.bit_count()&1
    assert x^((t.bit_count()&1)*t)==y

def fixed_word(enc,L):
    inv=sorted(range(4096),key=enc.__getitem__)
    def step(x):
        i=enc[x]
        return inv[(i//512)*512+((i%512)>>1)+256*(i&1)]
    # Binary elimination giving a list of receiver and source leaf indices.
    vec=[step(1<<j)for j in range(12)]
    rows=[sum(((v>>i)&1)<<j for j,v in enumerate(vec))for i in range(12)]
    pairs=[]
    def add(i,j):
        assert i!=j
        pairs.append((i,j));rows[i]^=rows[j]
    for k in range(12):
        if not (rows[k]>>k)&1:
            add(k,next(j for j in range(k+1,12)if rows[j]>>k&1))
        for i in range(12):
            if i!=k and rows[i]>>k&1:add(i,k)
    assert rows==[1<<j for j in range(12)]
    pairs.reverse()
    def act(x,g):
        for i,j in pairs:
            k=((x>>i&1)<<2)+((x>>j&1)<<1)+g
            x^=(L['nextA'][k]^L['a'][k])<<i
            assert L['nextB'][k]==(x>>j)&1 and L['nextLive'][k]==1
            g=L['nextG'][k]
        return x,g
    for x in range(4096):
        for g in [0,1]:
            y,h=act(x,g)
            assert y==step(x) and h==g^sign(x)^sign(y)
    print('Fixed ambient F18 realization',len(pairs),'additions',3*len(pairs),
          'transvections, 8192 inputs')
    return pairs

def original(enc,L):
    dec=sorted(range(4096),key=enc.__getitem__)
    data=[]
    for a in range(8):
        bank=dec[512*a:512*(a+1)]
        step={x:bank[(j>>1)+256*(j&1)] for j,x in enumerate(bank)}
        # First factor sends all changed signs to their targets.
        f={x:y for x,y in step.items() if sign(x)!=sign(y)}
        for s in range(2):
            X=[x for x in bank if sign(x)==s and sign(step[x])==s]
            Y=[step[x] for x in bank if sign(x)==1-s and sign(step[x])==1-s]
            assert len(X)==len(Y)==128
            f.update(zip(X,Y))
        g={f[x]:step[x] for x in bank}
        assert set(f)==set(f.values())==set(g)==set(g.values())==set(bank)
        words=Counter()
        for x in bank:
            pulse(x,f[x]);pulse(f[x],g[f[x]])
            assert g[f[x]]==step[x]
            y=x;bits=[]
            for tick in range(10):
                bits.append(sign(y))
                y=step[y]
                if tick==8:assert x==y
            words[tuple(bits)]+=1
            assert bits[0]==bits[9]
        assert len(words)==512==len(set(w[:9] for w in words))
        def tally(y,z):
            return [sum(n for w,n in words.items() if (w[0]^w[1],w[y]^w[z])==(j,k))
                     for j,k in product(range(2),repeat=2)]
        assert tally(2,3)==[128]*4
        data.append(dict(address=a,counts=tally(2,3),length9=len(words),
                         length10=len(words),TV10='1/2'))
    assert L['Joined']['rightAfter'][0]!=L['Apart']['rightAfter'][0]
    return data

def partition(H,enc):
    f=root.parent/'signed'/'atlas'/('partition%d.csv'%H)
    h=hashlib.sha256(f.read_bytes()).hexdigest()
    assert h=={1:'b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb',
               13:'b31511e6408b1c9b9683607670367b896fbfaeae2c3dcdecb4b1965411758f74'}[H]
    labels={};flats=Counter();C=Counter()
    for i in range(286):
        c='A' if i<(16 if H==1 else 24) else ('B' if i<25 and H==1 else 'F'+str(i))
        C[i,0,1 if i<269 else -1,c]+=512*H
        flats[c]+=512*H
    for x in range(4096*H):
        i=enc[active(x)]
        if H==1:
            j=i//2
            c=('A' if j<1056 else 'B') if i%2==0 else ('A' if j<578 else 'B' if j<1103 else 'hidden-')
        else:c='A' if i%2==0 or x//4096<7 else 'hidden-'
        C[286+i//512,i%512,(-1)**(i%2),c]+=1
        labels[x]=c
    with f.open() as r:
        expected=Counter()
        for a,b,s,m,c in list(csv.reader(r))[1:]:
            expected[int(a),int(b),int(s),c]+=int(m)
    assert C==expected
    assert len({k[:2] for k in C})==4382 and sum(C.values())==150528*H
    print('Packet',H,4382,'mass',sum(C.values()),h)
    return labels,flats

def degree_flow(P,N,r):
    # Demand degree 1 or 2 everywhere and exactly 2r edges counted with multiplicity.
    E=defaultdict(list);C=Counter()
    def arc(u,v,m,M):
        C[u]-=m;C[v]+=m
        a=[v,M-m];b=[u,0]
        a.append(b);b.append(a);E[u].append(a);E[v].append(b)
        return b
    A={(x,y):arc(x,y,0,2) for x in sorted(P) for k in range(12) if (y:=x^(1<<k)) in N}
    for x in sorted(P):arc(-1,x,1,2)
    for y in sorted(N):arc(y,-2,1,2)
    arc(-2,-1,2*r,2*r)
    s,t=-3,-4;need=0
    for x,n in list(C.items()):
        if n>0:arc(s,x,0,n);need+=n
        elif n<0:arc(x,t,0,-n)
    flow=0
    while True:
        d={s:0};q=deque([s])
        while q:
            u=q.popleft()
            for v,c,b in E[u]:
                if c>0 and v not in d:d[v]=d[u]+1;q.append(v)
        if t not in d:break
        last=Counter()
        def go(u,n):
            if u==t:return n
            while last[u]<len(E[u]):
                a=E[u][last[u]];v,c,b=a
                if c and d[u]+1==d[v]:
                    f=go(v,min(c,n))
                    if f>0:
                        a[1]-=f;b[1]+=f;return f
                last[u]+=1
            return 0
        while (f:=go(s,need)):flow+=f
    assert flow==need
    arcs=[(x,y) for (x,y),b in A.items() for _ in range(b[1])]
    assert len(arcs)==2*r and set(chain(*arcs))==P|N
    # Paths first, then cycles, alternating edge colours with equal totals.
    inc=defaultdict(list)
    for i,(a,b) in enumerate(arcs):inc[a].append(i);inc[b].append(i)
    seen=set();out=[[],[]];z=0
    for u in sorted(inc,key=lambda i:len(inc[i])):
        while (i:=next((j for j in inc[u] if j not in seen),None)) is not None:
            a,b=arcs[i];seen.add(i);out[z].append((a,b));z=1-z
            u=a^b^u
    assert len(seen)==len(arcs)
    return out

def construct(H,c,P,N,r,enc):
    # Each command is a reversible matching. H=13 retains each external copy.
    if H==13:
        u=sorted(P);assert len(u)==7*2048
        return [[(x,x^(1<<9)) for x in u[:r]],[(x,x^(1<<9)) for x in u[-r:]]],0
    if c=='A':return degree_flow(P,N,r),0
    small={y for y in N if enc[y]//2>=1024}
    blocked={x for x in P if not any((x^(1<<i)) in N-small for i in range(12))}
    assert (len(small),len(blocked))==(79,544)
    mates=[[(y^(1<<i),y)for y in sorted(small)] for i in [0,11]]
    pos={x for x,y in chain(*mates)}
    assert pos<=blocked and len(pos)==158
    out=degree_flow(P-blocked,N-small,r-len(small))
    for i in range(2):out[i]+=mates[i]
    return out,len(blocked)-2*len(small)

def relax_leaf(pair,P,N,miss):
    # Replace exactly the unavoidable number by non-leaf moves.
    if not miss:return pair
    dest=sorted(P-set(x for x,y in chain(*pair)))
    assert len(dest)>=miss
    dest=dest[:miss]
    count=Counter(x for x,y in chain(*pair))
    out=[[],[]]
    for i in range(2):
        for x,y in pair[i]:
            if dest and count[x]==2:
                count[x]-=1;x=dest.pop()
            out[i].append((x,y))
    assert not dest
    return out

def histogram(pair,P,N,r,flat_count,L,transport=False):
    maps=[]
    for arm in pair:
        f={a:b for x,y in arm for a,b in [(x,y),(y,x)]}
        assert len(arm)==r and len(f)==2*r
        for x,y in arm:
            assert x in P and y in N
            pulse(x,y);pulse(y,x)
            assert f[f[x]]==x and f[f[y]]==y
        maps.append(f)
    A,B=maps;T=Counter({(0,0):flat_count});score=0
    J={}
    if transport:
        left=sorted(P-set(A)-set(B))
        both=sorted(N&set(A)&set(B))
        assert len(left)<=len(both)
        for x,y in zip(left,both):
            J[x]=y;J[y]=x;pulse(x,y)
    for x in P|N:
        u=A.get(x,x);w=J.get(u,u);v=B.get(w,w)
        # Sign slots x,u,w,v have one shared endpoint exactly when u=w.
        k=8*sign(x)+4*sign(u)+2*sign(w)+sign(v)
        a,b=L['y'][k],L['z'][k]
        assert (a,b)==(x!=u,w!=v)
        T[a,b]+=1
        score+=2*(L['plus'][k]-L['minus'][k])
    K=T[1,1]
    assert K==len(set(A)&set(B))-len(J)//2
    assert T[1,0]==T[0,1]==2*r-K and score==4*(r-K)
    return dict(K=K,bridgePairs=len(J)//2,counts=[T[a]for a in product(range(2),repeat=2)],score=score,
                nonleaf=sum((x^y).bit_count()!=1 for x,y in chain(*pair)),
                hash=hashlib.sha256(repr(pair).encode()).hexdigest(),
                sample=[a[:5]for a in pair])

def connected(P,N):
    left=P|N;groups=[]
    while left:
        x=min(left);left.remove(x);q=[x];C={x}
        while q:
            a=q.pop()
            for j in range(12):
                b=a^(1<<j)
                if b in left:left.remove(b);q.append(b);C.add(b)
        groups.append((sorted(C&P),sorted(C&N)))
    return groups

def paths(P,N,expected):
    groups=connected(P,N)
    hist=Counter((len(p),len(n)) for p,n in groups)
    assert hist==expected
    if len(hist)==1:return None
    # Each method applies two sets of endpoint swaps and, if granted, an
    # unobserved permutation between them. Compile each swap to leaf steps.
    records=[]
    for bridge in [False,True]:
        total=0;K=0;script=[];counter=0
        for p,n in groups:
            if not n:continue
            if len(n)==4:
                r=4 if counter<(77 if bridge else 51) else 3
                counter+=1
            elif len(n)==16:r=16
            else:r=83 if bridge else 109
            pool=set(p+n)
            A=list(zip(p[:r],n[:r]));B=list(zip(p[-r:],n[-r:]))
            u=set(chain(*A));v=set(chain(*B));s=sorted(pool-u-v);t=sorted(u&v)
            aux=list(zip(s,t)) if bridge else []
            def apply(swaps):
                motion={x:x for x in pool}
                for x,y in swaps:
                    q=deque([x]);prev={x:None}
                    while y not in prev:
                        a=q.popleft()
                        for j in range(12):
                            b=a^(1<<j)
                            if b in pool and b not in prev:prev[b]=a;q.append(b)
                    steps=[];a=y
                    while a!=x:steps.append((a,prev[a]));a=prev[a]
                    for a,b in steps+steps[-2::-1]:
                        assert (a^b).bit_count()==1
                        script.append((a,b))
                        motion[a],motion[b]=motion[b],motion[a]
                assert len(set(motion.values()))==len(pool)
                assert all(motion[x]==y and motion[y]==x for x,y in swaps)
                assert sum(x!=y for x,y in motion.items())==2*len(swaps)
                return motion
            F=apply(A);J=apply(aux);G=apply(B)
            overlaps=sum((F[x]!=x and J[F[x]]!=G[J[F[x]]]) for x in pool)
            cover=(min(len(pool),4*len(n)) if bridge else
                   min(len(p),2*len(n))+len(n))
            assert 4*r-overlaps==cover
            K+=overlaps;total+=r
        assert total==480 and K==(692 if bridge else 729)
        records.append(dict(K=K,leafSwaps=len(script),
                        hash=hashlib.sha256(repr(script).encode()).hexdigest()))
    print('Bin B component optima',records)
    return records

def bin_data(H,c,L,labels,flats,enc):
    allActive={x for x,k in labels.items() if k==c}
    P={x for x in allActive if sign(x)==0 and x//4096<7}
    N={x for x in allActive if sign(x)==1}
    p,n=len(P),len(N)
    M=flats[c]+len(allActive);frozen=M-p-n
    m=1-Q(2*n,M)
    t=(1-m*m)/2;W=t*2*m*m
    r=M*t/2
    assert r.denominator==1
    r=int(r)
    ideal=M*t*t
    leaf,miss=construct(H,c,P,N,r,enc)
    miss-=max(0,p-2*r)
    actual=relax_leaf(leaf,P,N,miss)
    a=histogram(actual,P,N,r,frozen,L)
    b=histogram(leaf,P,N,r,frozen,L)
    j=histogram(actual,P,N,r,frozen,L,True)
    same=histogram([leaf[0],leaf[0]],P,N,r,frozen,L)
    assert a['nonleaf']==miss and b['nonleaf']==0
    assert same['K']==2*r and same['score']==-4*r
    low=max(0,2*r-p)+max(0,2*r-n)
    assert j['K']==4*r-p-n and a['K']==low and b['K']==low+miss
    assert 2*r-n>ideal and flats[c]>M*(1-t)**2
    for row in (j,a,b):
        assert W-Q(row['score'],M)==4*(row['K']-ideal)/M
        assert row['K']>ideal
    g=None
    if H==1:
        g=paths(P,N,{(1056,578):1} if c=='A' else
                {(1,0):225,(4,4):96,(80,16):2,(223,109):1})
    # Sharp tradeoff with second comparison calibrated.
    uncal=r-ideal
    assert W*M/4==uncal and 0<uncal<r
    aux=uncal.denominator
    y=min(r,n-r+ideal,(p+n+ideal)/2-r)
    assert y<r and y*aux==int(y*aux)
    assert max(0,y+r-p)+max(0,y+r-n)==ideal
    # Construct by opposite segments within each sign. For the seven mobile
    # external copies, apportion across copies so that each has enough overlap.
    chunks=[(p,n,r*aux,int(y*aux))] if H==1 else [
        (2048,2048,(2048 if i<6 else 1024)*aux,
         (int((y-1024)*aux) if i==0 else 1024*aux if i==6 else 0))
        for i in range(7)]
    total=0
    for xp,xn,xr,xy in chunks:
        assert max(xr,xy)<=min(xp,xn)*aux
        total+=sum(max(0,xr+xy-x*aux) for x in (xp,xn))
    assert total==ideal*aux and sum(z[-1] for z in chunks)==y*aux
    for swp in [int(y),int(y)+1]:
        if H==1:
            K=max(0,swp+r-p)+max(0,swp+r-n)
            assert K-ideal==swp-y
        else:
            assert 1024<=swp<=3072
            assert 2*(swp-1024)-ideal==2*(swp-y)
    # Independent comparison pivots with an unrestricted bridge would need
    # at least this much extra mobile mass. This threshold exceeds 0.
    extra=frozen-M*(1-t)**2
    assert extra==j['K']-ideal>0
    assert ideal.denominator==aux
    # Pair level calibration can be obtained by each matching separately.
    assert M*m*m*(1-m*m)==4*(r-ideal)
    print('H',H,c,'N',M,'active',p,n,'frozen',frozen,'pairs',r,'ideal',ideal,
          'min overlap',low,'one-leaf',b['K'],'W',W,'attainable',Q(a['score'],M),
          'uncalibrated auxiliary',aux,'nearest first rate',2*y/M)
    return dict(pathChecks=g,H=H,bin=c,N=M,p=p,n=n,flat=flats[c],frozen=frozen,r=r,m=m,t=t,W=W,
                ideal=ideal,overlap=low,leafOverlap=b['K'],proxy=Q(a['score'],M),
                leafProxy=Q(b['score'],M),tv=2*(low-ideal)/M,leafTV=2*(b['K']-ideal)/M,
                aux=aux,uncalibrated=uncal,nearest=2*y/M,extra=extra,shortfall=miss,
                allHolds=Q(frozen,M),law=a,leaf=b,repeated=same,transport=j,separated=j['K'],
                transportProxy=Q(j['score'],M),transportTV=2*(j['K']-ideal)/M)

def guards(enc):
    # e_0,...,e_11 followed by listener coordinates then s.
    s=1<<24
    def hit(x,y):
        return (((x>>24)*y)^((y>>24)*x)^((x>>12)&y)^((y>>12)&x)) # masked below
    def B(x,y):
        return (hit(x,y)&4095).bit_count()&1
    def prod(a,x):return a^x if B(a,x) else 0
    out=[]
    for t in range(16):
        # Target t contains the 3 address bits, then the parity.
        actors=[];prefix=0
        for j,mask in enumerate((73,146,292,4095)):
            a=mask<<12
            if j==3 and not B(a,prefix):a^=513
            if (t>>j&1)^B(a,prefix)^1:a^=512
            prefix^=a
            actors.append(a)
        actors.append(prefix)
        count=Counter()
        for i,x in enumerate(enc):
            w=i|s
            for h,a in enumerate(actors):
                w=prod(a,w)
                if w:count[h]+=1
            assert w==((s|i) if ((x//512)+8*(x%2))==t else 0)
        assert list(count.values())==[2048,1024,512,256,256]
        out.append(dict(target=t,actors=actors,live=list(count.values())))
    print('Four guards and one restoring production per sign cell. All 65536 cases.')
    return out


def compose(out=None):
    L=local(out);enc=encode(L['Move'])
    original_data=original(enc,L)
    print('Nine independent signs at each old active address. TV at ten is 1/2.')
    bins=[];totals=[]
    for h in [1,13]:
        labels,flats=partition(h,enc)
        here=[bin_data(h,k,L['Pair'],labels,flats,enc) for k in ('AB' if h==1 else 'A')]
        bins.extend(here)
        def total(k):return sum(row[k]*row['N'] for row in here)/(150528*h)
        U=sum(2*row['t']*row['N'] for row in here)/(150528*h)
        assert U==Q(4,147)
        assert total('W')-total('proxy')==2*total('tv')
        assert total('W')-total('leafProxy')==2*total('leafTV')
        totals.append({k:total(k) for k in ('W','proxy','tv','leafProxy','leafTV','transportProxy','transportTV')})
        print('H',h,'overall W',total('W'),'best two pivots',total('proxy'),
              'one leaf per move',total('leafProxy'),'joint TV',total('tv'))
    data=dict(guards=guards(enc),fixedWord=fixed_word(enc,L["Shear"]),bins=bins,totals=totals,original=original_data,
              columns={k:{a:r[a]for a in ('left','right','rightAfter','fused')}for k,r in L.items()if k in ['Joined','Apart']})
    s=json.dumps(data,indent=2,default=str)+'\n'
    target=root/'native.json'
    if '--write' in sys.argv or '--build' in sys.argv:target.write_text(s)
    assert target.read_text()==s
    print('PASS')

if __name__=='__main__':compose()
