"""Measure the minimum polar extension of each mixed prefix, before any seven-call patch.
Only the two four-plane policy trees are imported. No previous solutions enter.
"""
from collections import Counter
from functools import cache
from itertools import combinations, product
import json
from pathlib import Path
D=Path(__file__).resolve().parent
P=D.parent.parent/'internal'/'mixed'
trees=[json.loads((P/f).read_text()) for f in ('tree.json','other.json')]
a4=(1,2,4,8)
a6=a4+(16,32)
pairs4=list(combinations(a4,2))
pairs6=list(combinations(a6,2))
V=range(16)
Z=range(64)

def lin(x,y):return (x&y).bit_count()&1
def mon(x,pairs):
    return sum(1<<i for i,(a,b) in enumerate(pairs) if a&x and b&x)
def mapbits(v):
    L=[0]
    for a in v:L+=[x^a for x in L]
    return L
m4=[mon(x,pairs4) for x in V]
m6=[mon(x,pairs6) for x in Z]
def B(g,x,y):return lin(g,m4[x]^m4[y]^m4[x^y])
def Q(g,q,x):return lin(g,m4[x])^lin(q,x)
def pf(g):return sum((g>>i)&(g>>(5-i))&1 for i in range(3))&1
def lam(g,x,y):
    return lin(g,sum(1<<(5-j) for j in range(6) if ((m4[x]^m4[y]^m4[x^y])>>j)&1))
def relation(g,x,y):return pf(g)^lam(g,x,y)
def H(g,x,y,u,v):
    return B(g,u%16,v%16)^(u>>4&1)*(v>>5)^(v>>4&1)*(u>>5)^(
        (u>>4&1)*lin(x,v)^(v>>4&1)*lin(x,u)^(u>>5)*lin(y,v)^(v>>5)*lin(y,u))
def mask(g,x,y,address):
    return sum(H(g,x,y,address[i],address[j])<<z for z,(i,j) in enumerate(pairs6))

# Independent verification over all original 6x6 alternating laws.
whole=(1<<32768)-1
cols=[(whole//(1+(1<<k)))<<k for k in (1<<i for i in range(15))]
@cache
def eq(u,v):
    row=m6[u]^m6[v]^m6[u^v]
    M=0
    for i,z in enumerate(cols):
        if row>>i&1:M^=z
    return M
def population():
    M=whole
    for u in range(1,64):
        hit=0
        for e in a6:hit|=eq(u,e)
        M&=hit
    return M
prior=population()
assert prior.bit_count()==13888
def intersect(L,A=prior):
    for u,v in L:A&=eq(u,v)
    return A
def critical(base,items,want):
    # Independently delete each delivered item. Each surviving rival must include truth.
    views=[base]
    for panel in items:views.append(views[-1]&panel)
    assert views[-1]==want
    suffix=prior
    for u,panel in zip(reversed(views[:-1]),reversed(items)):
        assert (suffix&u)!=want
        suffix&=panel

@cache
def residual(c):
    G=[g for g in Z if all(B(g,x,y) for x,y in c)]
    assert len(G)==4
    g,=[h for h in G if pf(h)]
    return (g,*[h for h in G if h!=g])
# Coordinates i in each nibble are 1 when a true prior cross hit is handed over.
def span(m):
    return [z for z in V if not z&m]
@cache
def directions(G,m):
    X=span(m&15);Y=span(m>>4)
    g=G[0]
    pairs=[(x,y) for x in X for y in Y if lam(g,x,y)]
    cubic=any(lam(g^h,x,y) for h in G[1:] for x in X for y in Y)
    if not pairs or not cubic:return None
    x,y=next((x,y) for x,y in pairs if any(lam(g^h,x,y) for h in G[1:]))
    t,=[h for h in G[1:] if lam(h,x,y)]
    return x,y,t

def cut(a,m,x):
    # Impose all x' in X are proportional to x. The true cross column is zero.
    i=x&-x
    return [(a,(48^a)^e^(i*lin(e,x))) for e in a4 if e!=i and not e&m]

@cache
def recipe(G,m):
    d=directions(G,m)
    X=m&15;Y=m>>4;r=8-m.bit_count()
    if d is None:return cut(16,X,0)+cut(32,Y,0)
    x,y,t=d
    K=[v for v in V if v and not lin(x,v) and not lin(y,v)]
    g=G[0]
    assert len(K)==3 and B(g,*K[:2]) and B(t,*K[:2])
    V0=[v for v in V if not any(B(g,v,k) for k in K)]
    e,=[v for v in V0 if lin(x,v) and not lin(y,v)]
    f,=[v for v in V0 if lin(y,v) and not lin(x,v)]
    z,w=next((z,w) for z,w in product(K,repeat=2) if z!=w and B(t^g,f^z,e^w))
    T=cut(16,X,x)+cut(32,Y,y)+[(16^f^z,32^e^w)]
    assert len(T)==r-1
    return T
@cache
def best(G,m):
    # Maximize old hits among all proofs with exactly twelve actual positives.
    return max((u for u in range(m+1) if not u&~m and directions(G,u)),
               key=lambda u:u.bit_count())

def budget(G,m):
    # For b sent archived tests, fewest fresh tests. The first return value
    # allows thirteen delivered tests, the second requires exactly twelve.
    a=m.bit_count();s=best(G,m).bit_count()
    assert s<=6
    return [(min(8-min(a,b),7-min(s,b)),7-min(s,b)) for b in range(9)]

def trial(g,q,first,other):
    # The pivot replies are t=first, beta=other. SIMULATE actual role calls through
    # the measured frame. Q(c) is kept separate from the decoder.
    t=first;beta=other^Q(g,q,1)
    tree=trees[t&beta]
    steps=[];hits=[];pc=0
    while pc>=0:
        i,j,l,h=tree[pc]
        if j>0:
            b=B(g,i,j);v=b
            steps.append((i,j,b))
            if b:hits.append((i,j))
        else:
            use=t^int(j<0)
            b=Q(g,q,i^t)^(use*other)
            steps.append(((i^t)^(use*32),0,b))
            v=b^(use*beta)
        pc=h if v else l
    assert pc==-1 and len(hits)==4 and len(steps)<=10
    c=tuple(sorted(hits))
    assert g==residual(c)[0]
    return c,steps

def frames():
    # In physical coordinates the pivot must be the first hit on row 1.
    for row in range(1,32):
        col=row&-row;c=2*col
        other=[e for e in a6[1:] if e!=c]
        A=sum(1<<i for i,e in enumerate(other) if 2*row&e)
        for C in V:
            m=A|(C<<4)
            frame=[w^(c*lin(A,e))^lin(C,e) for w,e in zip(other,a4)]+[1,c]
            # The controller maps from local address to original, and the auditor
            # uses the inverse inclusion of original-coordinate basis vectors.
            addr=mapbits(frame)
            inv=[addr.index(u) for u in Z]
            W=[(1,w) for w in other]+[(c,w) for w in other]
            yield m,c,W,addr,inv

def show_counter(c):return [[*key,n] for key,n in sorted(c.items())]

def run():
    groups=Counter();sample={}
    for g,q,t,u in product(Z,V,range(2),range(2)):
        wt=sum(Q(g,q,v) for v in V)
        if wt!=(10 if t&u else 6):continue
        c,steps=trial(g,q,t,u)
        groups[c,len(steps)]+=1
        sample.setdefault((c,len(steps)),(q,t,u,steps))
    assert sum(groups.values())==1008
    msgs=sorted({k[0] for k in groups})
    assert len(msgs)==71
    # Check the Pfaffian factorization against the independent radical scan.
    for g,x,y in product(Z,V,V):
        h=mask(g,x,y,Z)
        assert relation(g,x,y)==(prior>>h&1)
    res=Counter();new=Counter();full=Counter();old=Counter();total=Counter()
    examples={};ncase=nsupp=nold=0
    signed6=Counter();exact=Counter()
    for c in msgs:
        G=residual(c)
        charges=[a for a,b in budget(G,255)]
        assert charges[:6]==[7,6,5,4,3,2] and charges[7:]==[1,0]
        assert charges[6] in (1,2)
    signedbudget={c:[a for a,b in budget(residual(c),255)] for c in msgs}
    for m,c,W,addr,inv in frames():
        for cert in msgs:
            G=residual(cert)
            g=G[0];row=mask(g,0,0,inv)
            goal=1<<row
            pivot=(1,c)
            base=[pivot]+[(addr[x],addr[y]) for x,y in cert]
            bare=intersect(base)
            assert bare.bit_count()==424 and bare&goal
            a=[eq(x,y) for x,y in W]
            signed=[(p if m>>i&1 else ~p) for i,p in enumerate(a)]
            critical(bare,signed,goal)
            # Acceptance is by positive equations alone. Nothing about routing is
            # supplied to the verifier. The old hits really were recorded.
            i=best(G,m)
            for use in {m,i}:
                prep=[w for j,w in enumerate(W) if use>>j&1]
                patch=[(addr[x],addr[y]) for x,y in recipe(G,use)]
                assert len(prep)+len(patch)==(7 if directions(G,use) else 8)
                assert len(set(patch))==len(patch)
                assert all((eq(x,y)&goal) for x,y in patch+prep)
                critical(intersect(prep,bare),[eq(x,y) for x,y in patch],goal)
                if use==i:
                    assert len(prep)+len(patch)==7
                    # Delete each recycled row too. The fresh rows have already
                    # been tested by the preceding call.
                    critical(intersect(patch,bare),[eq(x,y) for x,y in prep],goal)
                nsupp+=len(patch)
            nold+=8;ncase+=1
        for (cert,l),n in groups.items():
            G=residual(cert)
            k=m.bit_count()
            f=len(recipe(G,m));t=len(recipe(G,best(G,m)))
            assert f<=t<=7
            signed6[signedbudget[cert][6],]+=n;exact[11+l+t,]+=n
            res[k,f,t]+=n;new[f,]+=n;full[t,]+=n
            old[18+l,]+=n;total[11+l+f,]+=n
            key=(k,f,t)
            if key not in examples:
                q,t0,u,steps=sample[cert,l]
                def act(z):return Q(G[0],q,z&15)^((z>>4&1)*t0)^((z>>5)*u)^int(z>=48)
                charge=sum(act(inv[a])<<j for j,a in enumerate(a6))
                v=best(G,m)
                examples[key]=dict(k=k,minimum=f,exact12=t,h=mask(G[0],0,0,inv),q=charge,
                    signedBudget=signedbudget[cert],positiveBudget=budget(G,m),
                    prefix=[(1,y,H(G[0],0,0,16,inv[y])) for y in a6[1:]]+
                           [(x,y,H(G[0],0,0,32,inv[y])) for x,y in W[4:]]+
                           [(1,0,t0),(addr[33],0,act(33))]+[(addr[x],addr[y],b) for x,y,b in steps],
                    base=[(1,c)]+[(addr[x],addr[y]) for x,y in cert],
                    old=[pair for j,pair in enumerate(W) if m>>j&1],
                    new=[(addr[x],addr[y]) for x,y in recipe(G,m)],
                    use12=[pair for j,pair in enumerate(W) if v>>j&1],
                    new12=[(addr[x],addr[y]) for x,y in recipe(G,v)])
    assert ncase==35216 and sum(new.values())==499968 and max(total)==(28,)
    for item in examples.values():
        h,q=item['h'],item['q']
        def raw(z):return lin(h,m6[z])^lin(q,z)
        assert sum(map(raw,Z))==28
        for x,y,b in item['prefix']:
            assert b==(raw(x) if y==0 else raw(x)^raw(y)^raw(x^y))
        for pre,fresh in [('old','new'),('use12','new12')]:
            for x,y in item['base']+item[pre]:assert (x,y,1) in item['prefix']
            assert intersect(item['base']+item[pre]+item[fresh])==1<<h
        assert item['positiveBudget'][-1]==(item['minimum'],item['exact12'])
    assert sum(new.values())==sum(full.values())==sum(signed6.values())
    report=dict(caseCount=ncase,signedSixCost=show_counter(signed6),exact12total=show_counter(exact),aggregate=show_counter(res),added=show_counter(new),
                exact12=show_counter(full),baseline=show_counter(old),recycled=show_counter(total),
                oldDeletions=nold,freshDeletions=nsupp,examples=[examples[k] for k in sorted(examples)])
    (D/'results.json').write_text(json.dumps(report,indent=2)+'\n')
    for k,v in report.items():
        if k!='examples':print(k,v)
if __name__=='__main__':run()
