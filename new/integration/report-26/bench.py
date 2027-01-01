"""One persistent source, a serial reader and its autonomous mirror. No reverse labels."""
from law import *
from fixture import S,U,F,I,bank,P,letters,bit,spells
from itertools import product
from math import factorial
names={w:i for i,w in enumerate(F)}
groups=[sorted(zip(x['words'],[0,1]),key=lambda v:-len(v[0])) for x in U]
R=[(j,y) for j,u in enumerate(U)for y,w in enumerate(u['words'])if w]
rows=[(1,len(a),len(b)) for (a,u),(b,v) in groups]
hist=Counter((a,b)for n,a,b in rows)
m=metrics(hist);h=len(F)
assert h==820 and len(R)==452

# Canonical source atom. The public address contains exactly one complementary context.
# Convert the bound signed action via direct successful contexts to agree with the stored orientation.
def contact(key,addr):
    if key is None or key[0]!=addr:return 0
    return key[1]+1
def make(k,universal=False):
    sched=schedule(rows,k);p=sched['bill']
    labels={};active=[];roots=[];child={};rootsOf={};nodes=[]
    # -w-1 represents ready w. Nonnegative nodes have one named test.
    for z in range(k):
        local=panel(sched,z)
        fallback=None;tests=[]
        for i,items in local:
            targets={}
            for side,r in items:
                a,t=groups[i][side];w=a[r];targets[t+1]=-1-names[w]
                assert w not in labels and encode(sched,i,side,r)==z
                labels[w]=z
            if len(items)==1 and i==local[-1][0]:fallback=next(iter(targets.values()))
            else:tests.append([i,targets])
        first=len(nodes)if tests else fallback
        assert first is not None
        roots.append(first);rootsOf[first]=z
        for j,(i,v) in enumerate(tests):
            base=len(nodes)
            to=base+1 if j<len(tests)-1 else fallback
            if to is not None:v[0]=to
            nodes.append((i,v))
            for val,y in v.items():
                assert y not in child
                child[y]=(base,val)
        active.append([None if fallback is None else -1-fallback,[v[0]for v in tests]])
    assert len(nodes)==p['Q'] and len(child)+k==len(nodes)+h and not (set(child)&set(roots))
    seen=set();views=set();total=0;depth=0;freq=Counter()
    for w in F:
        key=S[w];tip=roots[labels[w]];depth0=0
        while tip>=0:
            assert (key,tip)not in seen
            seen.add((key,tip))
            a,edges=nodes[tip];tip=edges[contact(key,a)]
            depth0+=1
        assert F[-1-tip]==w and tip not in views
        views.add(tip)
        # Start at the answer alone. Compute the inverse test address from the wire entering this state.
        cursor=tip;d=0
        while cursor in child:
            u,v=child[cursor];a,edges=nodes[u]
            assert v==contact(key,a) and edges[v]==cursor
            cursor=u;d+=1
        assert d==depth0 and rootsOf[cursor]==labels[w]
        freq[d]+=1;depth=max(depth,d);total+=d
    assert total==p['V']==len(seen) and depth==p['B']
    if universal:
        # Extend every layer to a permutation on the very same control alphabet.
        # At a missing denial branch use a present arm as default. Change by swapping
        # the two output destinations in a disjoint star for each node.
        D=len(nodes)
        def wire(v):return v if v>=0 else D-1-v
        perm=[wire(e.get(0,next(iter(e.values()))))for _,e in nodes]
        perm+=sorted(set(range(D+h))-set(perm))
        assert sorted(perm)==list(range(D+h))
        touched=0
        for key in [None]+R:
            g=perm.copy()
            for u,(a,e)in enumerate(nodes):
                t=contact(key,a);x=e.get(t)
                if x is None:continue
                x=wire(x);base=perm[u]
                if base!=x:
                    y=pinv[x]if key else perm.index(x)
                    g[u],g[y]=g[y],g[u]
                assert g[u]==x
            pinv=[0]*(D+h)
            for u,x in enumerate(perm):pinv[x]=u
            assert sorted(g)==list(range(D+h))
            for t,(u,v)in child.items():
                assert v!=contact(key,nodes[u][0]) or g[u]==wire(t)
            touched+=len(g)
        print('Null plus every private table, total permutation cells',touched)
    return dict(price=p,freq=sorted(freq.items()),labels=[labels[w]for w in F],routes=active)
def addr(w):
    paid=letters(w.replace('E',''))
    x=signature(paid,4);p=sum(a>b for j,a in enumerate(paid)for b in paid[j+1:])%2
    return x,p,w.find('E'),address(x,p,w=paid)
def word(record):
    x,p,t,j=record
    s=spells(address(x,p,j=j))
    return s if t<0 else s[:t]+'E'+s[t:]
def pop(record):
    x,p,t,j=record;L=sum((a>0)+(a>2)for a in x)
    if t==L:return (x,p,-1,j),'E'
    from inventory import branches
    for a,key,q,size in branches(x,p):
        if j<size:return (key,q,t,j),chr(65+a)
        j-=size
    raise ValueError('empty prefix')
# Right signed products on the actual nine-role installation. Upper sign bits are coefficients
# of the eight independent input orientations, low bit is the cocycle constant.
def C(x,y):return sum(bit(x,a)*bit(y,b)for a,b in [(6,33),(9,18),(105,106),(151,255)])%2
def mul(v,u,rev=False):
    x,r=v;y,s=u
    return x^y,r^s^C(x,y)^(C(y,y) if rev else 0)
def transactions(plan):
    keyToWord={(S[w],plan['labels'][j]):w for j,w in enumerate(F)}
    assert len(keyToWord)==h
    # Install only a recoding to the interval rank, not a table of reverse letters.
    split={(S[w],plan['labels'][j]):addr(w)for j,w in enumerate(F)}
    trials=events=stationary=0;windows=set()
    for roster in (0,1):
        v=[(x,2<<j)for j,x in enumerate(([1,2,4,8]if not roster else[14,13,11,7])+[16,32,64,128])]
        old=v[:]
        v.append(mul(v[0],v[1]));assert not bit(v[8][0],v[6][0])
        seq=['68']+['85 01 51 12 26','85 53 36 01 51'][roster].split()
        for s in seq:
            a,b=map(int,s);assert bit(v[a][0],v[b][0])==(s!='68')
            v[b]=mul(v[b],v[a])
        actors={c:v[i]for c,i in zip('ABCDE',[6,1,8,5,2+roster])}
        def forward(x,c,back=False):
            assert bit(x[0],actors[c][0])==(c!='E')
            return x if c=='E'else mul(x,actors[c],back)
        for full,sg in bank.items():
            series=[v[7]]
            for c in full:series.append(forward(series[-1],c))
            assert series[-1]==(128,v[7][1]^sg)
            for a in range(10):
                for b in range(a,10):
                    w=full[a:b];real=series[a];captured=''
                    for c in w:
                        # atomic commitment of the held operands and the receipt including E
                        real=forward(real,c);captured+=c
                        assert captured in names
                        events+=1;stationary+=int(c=='E')
                    assert real==series[b]
                    pair=S[captured],plan['labels'][names[captured]]
                    # Reader computed from pair only, never gets w or the historical context.
                    k,z=pair;fallback,probes=plan['routes'][z]
                    out=fallback;fired=[]
                    for i in probes:
                        trit=contact(k,i);fired.append(trit)
                        if trit:
                            [out]=[names[s]for s in U[i]['words'][trit-1] if plan['labels'][names[s]]==z]
                            break
                    assert F[out]==w
                    for pos in reversed(range(len(fired))):assert contact(k,probes[pos])==fired[pos]
                    encoded=split[pair];returned=''
                    while encoded!=((0,)*4,0,-1,0):
                        encoded,c=pop(encoded)
                        real=forward(real,c,True);returned+=c
                    assert real==series[a] and returned==w[::-1]
                    for c in full[:a][::-1]:real=forward(real,c,True)
                    assert real==v[7]
                    windows.add((full[:a],w));trials+=1
        for s in seq[::-1]:
            a,b=map(int,s);v[b]=mul(v[b],v[a],True)
        assert v.pop()==mul(v[0],v[1]) and v==old
    return dict(trials=trials,distinctStartBlock=len(windows),commits=events,stationary=stationary)
def build():
    plans=[make(K(m,b),b==20)for b in range(21)]
    c=transactions(plans[-1])
    assert all(word(addr(w))==w for w in F)
    print('Service',c,'sizes',Counter(map(len,F)))
    # Independent check of Blueprint's paired terminal difference
    for n in range(1,13):
        for p in range(1,n+1):
            a,b=counts((3,)*p+(4,)*(n-p))
            assert a-b==factorial(n-1)*p
    print('Full bill',plans[-1]['price'],'path lengths',plans[-1]['freq'])
    print('Total length',sum(map(len,F)))
    emit('trace',dict(plans=plans,totals=c,load=sum(len(w)+1 for w in F),
        prefix=[[-1,-1]if not w else[names[word(pop(addr(w))[0])],ord(pop(addr(w))[1])-65]for w in F]))
    emit('exact',[price(hist,k)for k in range(m['C'],h+1)])
if __name__=='__main__':build()
