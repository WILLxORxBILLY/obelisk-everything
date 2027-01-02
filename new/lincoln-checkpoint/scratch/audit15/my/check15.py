# audit 15: counts, nameless pickers with counts, .obl's own order, and the five routes beyond one pair
import itertools, random
B2=lambda u,v:u!=v and u and v
T1=lambda a,x:x^a if B2(a,x) else x
# ---------- 1. counts: what happens, by item rule
def run(pick,item,steps,start=(1,2)):
    items=[(m,k) for k,m in enumerate(start)]; have=set(); new=0; last=0      # an item is (meaning, number); `have`: pairs of numbers already made
    for n in range(steps):
        c=tuple(sum(i[0]==m for i in items) for m in (1,2,3)); p=pick(c)
        if p is None: break
        I=[i for i in items if i[0]==p[0]]; J=[j for j in items if j[0]==p[1]]
        i,j=item(I,J,have)
        if (i[1],j[1]) not in have: have.add((i[1],j[1])); items.append((i[0]^j[0],len(items))); new+=1; last=n+1
    return new,last
oldest=lambda I,J,have:(I[0],J[0]); newest=lambda I,J,have:(I[-1],J[-1])
def kindest(I,J,have):
    for i in I:
        for j in J:
            if (i[1],j[1]) not in have: return i,j
    return I[0],J[0]
prs=[(1,2),(2,1),(1,3),(3,1),(2,3),(3,2)]
def A(c): return {2:(1,2),0:(2,3),1:(3,1)}[sum(c)%3]
def rare(c): return min([p for p in prs if c[p[0]-1] and c[p[1]-1]],key=lambda p:(c[p[0]-1]+c[p[1]-1],p))
for nm,it in (('oldest',oldest),('newest',newest),('kindest',kindest)):
    print('counts, item rule',nm,'| A (total by threes): new, last at',run(A,it,60),'| rarest pair:',run(rare,it,60))
# random pickers on counts, and on counts capped at k
def rnd(seed,cap):
    q=random.Random(seed); memo={}
    def pick(c):
        k=tuple(min(x,cap) for x in c) if cap else c
        if k not in memo: memo[k]=q.choice([p for p in prs if c[p[0]-1] and c[p[1]-1]])
        return memo[k]
    return pick
for cap in (1,2,3,5,None):
    r=[run(rnd(s,cap),kindest,250) for s in range(60)]
    print('60 random pickers, counts capped at',cap,'kindest items, 250 acts: most new',max(a for a,_ in r),'| latest new thing at act',max(b for _,b in r))
r=[run(rnd(s,None),oldest,250) for s in range(200)]; print('uncapped counts, oldest item of each meaning: most new',max(a for a,_ in r))
# ---------- 2. nameless pickers that see counts, in the complete world x, y, x+y
def group():
    g={(1,2,3)}
    while True:
        h=g|{tuple(T1(a,x) for x in p) for p in g for a in (1,2,3)}
        if h==g: return g
        g=h
G=group(); print('relabellings',len(G))
def fixed(c,ordered):   # pairs that every relabelling keeping the counts leaves alone
    st=[g for g in G if all(c[g[m-1]-1]==c[m-1] for m in (1,2,3))]
    out=[]
    for p in (prs if ordered else [(1,2),(1,3),(2,3)]):
        im={tuple(g[m-1] for m in p) if ordered else tuple(sorted(g[m-1] for m in p)) for g in st}
        if len(im)==1: out.append(p)
    return out
for c in ((1,1,1),(1,1,2),(1,2,3),(2,2,1)): print('counts',c,'nameless pick possible: ordered',fixed(c,True),'unordered',fixed(c,False))
# "the rarest pair", unordered, is nameless at (1,1,2)
# ---------- 3. .obl's own order (least index first), each pair once: endless, but not fair
def lex(steps):
    items=[1,2]; done=set(); lead=set()
    for _ in range(steps):
        i,j=next((i,j) for i in range(len(items)) for j in range(len(items)) if B2(items[i],items[j]) and (i,j) not in done)
        done.add((i,j)); lead.add(i); items.append(items[i]^items[j])
    return len(items)-2,lead,(1,0) in done
print(".obl's order, each pair once, 300 acts: new, leaders, is (y, x) ever done:",lex(300))
# ---------- 4. the five routes on two pairs (GF(2)^4)
def form(u,v): return ((u&1)&(v>>1&1))^((u>>1&1)&(v&1))^((u>>2&1)&(v>>3&1))^((u>>3&1)&(v>>2&1))
V=range(16); t4=lambda a,x:x^a if form(a,x) else x
W=[frozenset(s) for k in range(2,5) for s in itertools.combinations(range(1,16),k)]
W+= [frozenset(random.Random(i).sample(range(0,16),5+i%8)) for i in range(400)]
P=lambda M:[(p,q) for p in M for q in M if form(p,q)]
every=lambda M,p,q:True
noCopy=lambda M,p,q:p^q not in M
def closedFirst(M,p,q): return p^q in M or not any(a^b in M for a,b in P(M))
silentStops=lambda M,p,q:not any(not form(p,w) and not form(q,w) for w in M)
bothStops=lambda M,p,q:not any(form(p,w) and form(q,w) for w in M)
def tests(L):
    r={}
    x,y=1,2; r['acts at x,y']=L(frozenset((1,2)),1,2)
    r['acts at x,y,x+y']=any(L(frozenset((1,2,3)),p,q) for p,q in P((1,2,3)))
    r['acts at every start / total pick']=all(any(L(M,p,q) for p,q in P(M)) for M in W if P(M))
    r['never stopped']=all(L(M|{w},p,q) for M in W[:1500] for w in range(16) for p,q in P(M) if L(M,p,q))
    r['pair only']=len({bool(L(M,p,q)) for M in W for p,q in P(M)})==1
    r['ALL']=all(L(M,p,q) for M in W for p,q in P(M))
    r['nameless']=all(L(frozenset(t4(a,m) for m in M),t4(a,p),t4(a,q))==L(M,p,q) for M in W[:700]+W[-100:] for a in range(1,16) for p,q in P(M))
    return r
for nm,L in (('every',every),('noCopy',noCopy),('closedFirst',closedFirst),('stopped by a silent one',silentStops),('stopped by one other to both',bothStops)): print('%-30s'%nm,{k:int(v) for k,v in tests(L).items()})
