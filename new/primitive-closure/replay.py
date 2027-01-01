"""Exact replay, integers only. Shares no code with Closure.lean. Writes data.json for the atlas."""
import json,random,re
from collections import Counter
from itertools import permutations, combinations,product
from pathlib import Path
H=Path(__file__).resolve().parent
rnd=random.Random(47)
# ---- signed words on n start items with a comparison table G: (minus, set of letters in list order)
def times(G,a,b):
    m=a[0]^b[0]
    for j in range(len(G)):
        if b[1]>>j&1:
            for i in range(j+1,len(G)):
                if a[1]>>i&1: m^=G[i][j]
    return m,a[1]^b[1]
def kind(t): return 1<<t if isinstance(t,int) else kind(t[0])^kind(t[1])
def form(G,p,q): return sum(G[i][j] for i in range(len(G)) if p>>i&1 for j in range(len(G)) if q>>j&1)&1
def word(G,t,c=None): return ((c[t] if c else 0),1<<t) if isinstance(t,int) else times(G,word(G,t[0],c),word(G,t[1],c))
def size(t): return 0 if isinstance(t,int) else 1+size(t[0])+size(t[1])
def net(n):
    G=[[0]*n for _ in range(n)]
    for i,j in combinations(range(n),2): G[i][j]=G[j][i]=rnd.randint(0,1)
    return G
def run(G,k):
    there=list(range(len(G))); h=[]
    for _ in range(k):
        can=[(u,v) for u in there for v in there if form(G,kind(u),kind(v)) and (u,v) not in h]
        if not can: break
        e=rnd.choice(can); h.append(e); there.append(e)
    return h
# 1. turning makings round in a whole record
worlds=turns=0
for _ in range(3000):
    G=net(rnd.randint(2,5)); h=run(G,rnd.randint(1,9)); pick={frozenset(e) for e in h if rnd.random()<.5}
    def turn(t):
        if isinstance(t,int): return t
        a,b=turn(t[0]),turn(t[1]); return (b,a) if frozenset(t) in pick else (a,b)
    def odd(t): return 0 if isinstance(t,int) else odd(t[0])^odd(t[1])^(frozenset(t) in pick)
    g=[turn(e) for e in h]; there=set(range(len(G)))
    for e in g:
        assert e[0] in there and e[1] in there and e not in there and form(G,kind(e[0]),kind(e[1])); there.add(e)
    assert [kind(e) for e in g]==[kind(e) for e in h]
    for e,f in zip(h,g):
        a,b=word(G,e),word(G,f); assert a[1]==b[1] and a[0]^b[0]==odd(e); turns+=1
    worlds+=1
print('1. worlds turned round',worlds,'made things compared',turns,'lawful, told the same, one minus for each making turned: all')
# 2. which signs need a reference
same=need=0
for _ in range(4000):
    n=rnd.randint(2,4); G=net(n); h=run(G,7)
    if len(h)<2: continue
    a,b=rnd.sample(h,2); moved={word(G,a,c)[0]^word(G,b,c)[0]^word(G,a)[0]^word(G,b)[0] for c in product((0,1),repeat=n)}
    assert (moved=={0})==(kind(a)==kind(b)); same+=moved=={0}; need+=moved!={0}
print('2. pairs of things whose sign to each other needs no reference',same,'and pairs that need one',need,': just those made from different start items, by twos')
# 3. whole levels: half of each meaning's made things have each sign
for t in range(4):
    G=[[0,1],[1,0]]; L=[0,1]
    for _ in range(t): L=[0,1]+[(u,v) for u in L for v in L if form(G,kind(u),kind(v))]
    c=Counter((word(G,x)[1],word(G,x)[0]) for x in L if not isinstance(x,int))
    assert all(c[m,0]==c[m,1] for m in (1,2,3)); print('3. level',t,'made things by meaning and sign',dict(sorted(c.items())))
# 4. one run that goes on, with any signs one likes
G=[[0,1],[1,0]]; runs=0
for d in product((0,1),repeat=10):
    a=b=0; s=0
    for w in d:
        a=(a,1); b=(b,1) if w==s else (1,b); s=w
        assert kind(a)==kind(b) and word(G,a)[0]^word(G,b)[0]==w
    runs+=1
print('4. runs of ten acts told the same, one for each of the',runs,'lists of ten signs')
# 5. the sixteen cross patterns, with the literal sums U = x + y, V = z + w (each times 1/sqrt 2)
def poly(G,A,B):
    r={}
    for (a,p) in A:
        for (b,q) in B:
            m,s=times(G,(0,a),(0,b)); r[s]=r.get(s,0)+(-1)**m*p*q
    return {k:v for k,v in r.items() if v}
rows=[]
for a,b,c,d in product((0,1),repeat=4):
    G=[[0,1,a,b],[1,0,c,d],[a,c,0,1],[b,d,1,0]]
    meets=form(G,3,12)
    for s in product((1,-1),repeat=4):
        U=[(1,s[0]),(2,s[1])]; V=[(4,s[2]),(8,s[3])]; x,y=poly(G,U,V),poly(G,V,U)
        one=1 if x==y else -1 if x=={k:-v for k,v in y.items()} else 0
        if s==(1,1,1,1): first=one
        assert one==first
    assert one==(1 if a+b+c+d==0 else -1 if a+b+c+d==4 else 0) and meets==(a+b+c+d)%2 and not (meets and one)
    rows.append(dict(p='%d%d%d%d'%(a,b,c,d),meets=meets,common=one))
print('5. sixteen patterns: what the pairs make can meet in',sum(r['meets'] for r in rows),', one common sign in',[r['p'] for r in rows if r['common']],', both in',sum(r['meets'] and r['common']!=0 for r in rows))
# 6. the real squares
def real(n):
    t=(H/'native'/'source'/('Actual%d.obl'%n)).read_text(); P=re.search(r'port \[([^\]]*)\]',t).group(1).split(','); C=json.loads(re.search(r'compare = (\[\[.*?\]\])',t).group(1))
    I=[P.index('v%d'%(1<<i)) for i in range(n)]; G=[[C[i][j] for j in I] for i in I]; B=lambda a,b: form(G,a,b)
    assert [C[P.index('left')][j] for j in I]==[B(7,1<<i) for i in range(n)] and [C[P.index('aux')][j] for j in I]==[B(3,1<<i) for i in range(n)]
    return B
sq=[]
for n,x,a,v in ((8,7,32,64),(6,7,32,16)):
    B=real(n); T=lambda g,z: z^g*B(g,z); A=(a,v)
    for o in (A,A[::-1]):
        z=x; L=[x]
        for g in o*2: assert B(g,z); z=T(g,z); L.append(z)
        assert z==x; sq.append(dict(rank=n,order=o,lap=L,read={t:[B(t,y) for y in L] for t in (3,35)},gate={t:B(t,a^v) for t in (3,35)}))
    assert B(a,v)==0 and sq[-2]['lap'][2]==sq[-1]['lap'][2] and sq[-2]['lap'][1]!=sq[-1]['lap'][1]
    print('6. rank',n,'orders',[q['lap'] for q in sq[-2:]],'| 3 and 35 tell the displaced values apart',[sq[-2]['read'][t][1]!=sq[-1]['read'][t][1] for t in (3,35)],'| the gate bit B(t, a + v)',list(sq[-1]['gate'].values()))
# 7. the star of Origin 62 on rank 8: the literal sums against the products
B=real(8); S=(3,35,4,68); assert all(B(p,q) for p,q in combinations(S,2)) and (S[0]^S[1],S[2]^S[3],S[0]^S[2])==(32,64,7)
G=[[int(i!=j) for j in range(4)] for i in range(4)]; U=[(1,1),(2,1)]; V=[(4,1),(8,1)]
def mul(ws):
    r=[(0,1)]
    for w in ws: r=list(poly(G,r,w).items())
    return dict(r)
assert mul([U,V,U,V])=={0:-4} and mul([U,U])=={0:2} and mul([V,V])=={0:2}
xw,aw,vw=(0,5),times(G,(0,1),(0,2)),times(G,(0,4),(0,8)); z=xw
for g in (aw,vw,aw,vw): z=times(G,z,g)
assert z==xw
print('7. one lap on the star (3, 35 | 4, 68): the four literal sums multiply to -1, and the target word turned by the four products comes back with +1')
# 8. two orders recombined, with what is left over the same or not
def found(r0,r1,s): return {(c,r):(r==r0)+(-s if c else s)*(r==r1) for c in (0,1) for r in {r0,r1}}
for r1,name in ((0,'the same'),(1,'different')):
    f={s:found(0,r1,s) for s in (1,-1)}; shown=all(f[1][1,r]==0 and f[-1][0,r]==0 for r in {0,r1}); print('8. left over',name,'| sums (sector, left over):',{s:f[s] for s in f},'| the sector says the sign',shown); assert shown==(r1==0)
    if r1:
        for r in (0,1):
            for p,q in product(range(-3,4),repeat=2): assert abs(p*f[1][0,r]+q*f[1][1,r])==abs(p*f[-1][0,r]+q*f[-1][1,r])
# 9. two acts on one x: both orders can be done, or the words would have a minus. Never both. All nets on three and four start items, all things at most one deep
both=minus=0
for n in (3,4):
    E=list(combinations(range(n),2))
    for bits in product((0,1),repeat=len(E)):
        G=[[0]*n for _ in range(n)]
        for (i,j),b in zip(E,bits): G[i][j]=G[j][i]=b
        T=list(range(n))+[(i,j) for i in range(n) for j in range(n) if G[i][j]]
        k={t:kind(t) for t in T}
        for x in T:
            for a in T:
                for v in T:
                    if a==v: continue
                    av=form(G,k[x],k[a]) and form(G,k[x]^k[a],k[v]); va=form(G,k[x],k[v]) and form(G,k[x]^k[v],k[a]); m=word(G,((x,a),v))[0]^word(G,((x,v),a))[0]
                    assert m==form(G,k[a],k[v]) and not (av and va and m); both+=bool(av and va); minus+=m
print('9. two acts on one thing: both orders can be done in',both,'cases, a minus stands between the words in',minus,', both at once in 0')
# 10. and with the left-over recombined too
for s in (1,-1):
    f=found(0,1,s); q={(c,d):f[c,0]+(-1)**d*f[c,1] for c in (0,1) for d in (0,1)}; assert all(bool(q[c,d])==((c==d)==(s==1)) for c,d in q)
print('10. route and left-over recombined together: they agree for the same word, and differ for the opposite one')
# 11. three acts and more: an odd ring of actors, or no minus. Every graph of one to five actors, every way a target can stand to them, every allowed run with each actor at most so often
def signs(n,A,cap):
    got=0
    for r in range(1<<n):
        seen={((0,)*n,0)}; todo=list(seen)
        while todo:
            c,s=todo.pop(); b=r
            for i in range(n):
                if c[i]&1: b^=A[i]
            for i in range(n):
                if b>>i&1 and c[i]<cap:
                    k=(c[:i]+(c[i]+1,)+c[i+1:],s^(sum(c[j] for j in range(i+1,n) if A[i]>>j&1)&1))
                    if k not in seen: seen.add(k); todo.append(k)
        got+=any((c,1-s) in seen for c,s in seen)
    return got
ring=two=0
for n,cap in ((1,3),(2,4),(3,3),(4,2),(5,2)):
    E=list(combinations(range(n),2)); known=set()
    for e in product((0,1),repeat=len(E)):
        L=[x for x,b in zip(E,e) if b]; key=min(tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in L)) for p in permutations(range(n)))
        if key in known: continue
        known.add(key); A=[sum(1<<j for j in range(n) if (min(i,j),max(i,j)) in L) for i in range(n)]
        colours=any(all((m>>i^m>>j)&1 for i,j in L) for m in range(1<<n)); assert (signs(n,A,cap)>0)==(not colours); two+=colours; ring+=not colours
print('11. more acts, on all graphs of one to five actors:',ring,'have an odd ring and each can leave a minus;',two,'have two colours and none does')
B=real(8); way={}
for w in ((14,11,32),(32,11,14)):
    z=39; path=[z]
    for g in w: assert B(z,g); z^=g; path.append(z)
    way[w]=path
p,q=way.values(); G=[[B(i,j) for j in (39,14,11,32)] for i in (39,14,11,32)]; a=word(G,(((0,1),2),3)); b=word(G,(((0,3),2),1)); assert p[-1]==q[-1] and a[1]==b[1] and a[0]!=b[0]
lap=word(G,(((((( 0,1),2),3),1),2),3)); assert lap==(1,1)
print('11. rank eight, target 39:','; '.join(' then '.join(map(str,w))+' goes '+', '.join(map(str,x)) for w,x in way.items()),'| same end, opposite words | held at the end',p[-2],'or',q[-2],'| 14, 11, 32 done twice comes back to 39 with -1')
(H/'data.json').write_text(json.dumps(dict(patterns=rows,squares=sq),separators=(',',':'))+'\n')
