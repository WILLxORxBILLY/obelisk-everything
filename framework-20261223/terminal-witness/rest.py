"""The other attacks. 1. What turns a minus back, by hits only. 2. The fork rule on every small history. 3. The price for several targets. 4. Strangers and stale things in the place of the target. 5. Two looks of a reader with a sign of its own."""
import sys, itertools, collections, json
sys.path.insert(0,sys.argv[1]); from entry import B,H,HS,BANK,rels; from signed import C,mul,inv,words,RUN,act
def fewest(c,X,actors,top=8):
    """fewest hits that bring X back with the other sign; and in how many ways"""
    cur={(X,0):1}
    for n in range(1,top+1):
        nx=collections.Counter()
        for (g,s),k in cur.items():
            for a in actors:
                if B[a][g]: nx[g^a,s^c[g][a]]+=k
        if (X,1) in nx: return n,nx[X,1]
        cur=nx
    return None
print('1. fewest hits for the other sign, and the number of words: by true axes only; by any held thing')
d=json.load(open(sys.argv[2]))
for chi,nm in ((1,'residents square to -1'),(0,'residents square to +1')):
    o=[fewest(C[t,chi],128,H) for t in 'EU']; c1=collections.Counter(); c2=collections.Counter()
    for tag in 'EU':
        for p in d[tag]['paths']:
            v=p['final']; T=[j for j in range(9) if v[j] not in HS and sum(B[v[j]][h] for h in H)==2]
            for j in T[:1]: c1[fewest(C[tag,chi],v[j],H)[0]]+=1; c2[fewest(C[tag,chi],v[j],[x for i,x in enumerate(v) if i!=j])[0]]+=1
    print('  ',nm,': target 128 by axes, E and U:',o,'; 267 installed banks with a target, by axes:',dict(c1),'; by any held thing:',dict(c2))
n=0; cases=0; c=C['E',1]
def small(v,past,ev,left):
    """v: signed things; past: for each the acts that stand in it, by twos. All histories of births, hits, silent writes and removals."""
    global n,cases
    n+=1; rs=rels([x[0] for x in v[0]])
    for k in range(1,1<<len(rs)):
        r=0
        for b in range(len(rs)):
            if k>>b&1: r^=rs[b]
        t=0; pr=[(0,0)]*len(v)
        for i in range(len(past)):
            if r>>i&1: t^=past[i]; pr=[mul(c,pr[w],v[w][i]) for w in range(len(v))]
        assert all(p[0]==0 for p in pr)
        for w in range(1,len(v)):                       # world w: a sign put in at act w-1
            cases+=1; assert (pr[w][1]^pr[0][1])==(t>>(w-1)&1)
    if not left: return
    m=len(past)
    for i,j in itertools.permutations(range(m),2):
        a,b=v[0][i][0],v[0][j][0]; worlds=v+[v[0]]      # a new world: the sign goes in here
        new=[mul(c,w[j],w[i]) for w in worlds]; new[-1]=(new[-1][0],new[-1][1]^1); e=past[j]^past[i]^1<<ev
        if a^b: small([w[:j]+[x]+w[j+1:] for w,x in zip(worlds,new)],past[:j]+[e]+past[j+1:],ev+1,left-1)
        if B[a][b] and i<j and m<5: small([w+[x] for w,x in zip(worlds,new)],past+[e],ev+1,left-1)
    if m>1:
        for j in range(m): small([w[:j]+w[j+1:] for w in v],past[:j]+past[j+1:],ev,left-1)
small([[(g,0) for g in (1,2,4)]],[0,0,0],0,4)
print('2. all histories of up to four acts on three residents (births, hits, silent writes, removals):',n,'; closed products times signs put in:',cases,': each reads just what the fork rule says')
cnt=collections.Counter()
for m in range(2,6):
    for v in itertools.combinations(range(1,16),m):
        vv=[1<<0]; rs=rels(v)
        for q in range(1,min(m,4)):
            for T in itertools.combinations(range(m),q):
                if not all(any(B[v[t]][v[i]] for i in range(m) if i not in T) for t in T): continue
                mask=sum(1<<t for t in T); base=[r&mask for r in rs]
                def rank(l):
                    b=[]
                    for x in l:
                        for y in b: x=min(x,x^y)
                        if x: b.append(x)
                    return len(b)
                kids=sorted({(1<<i|1<<j)&mask for i in range(m) for j in range(i) if B[v[i]][v[j]]}-{0}); need=next(k for k in range(q+1) if any(rank(base+list(s))==q for s in itertools.combinations(kids,k)))
                assert need==q-rank(base); cnt[q,need]+=1
print('3. all banks of two to five different things on two pairs, all sets of targets that each have a hitter outside the set: (targets, kept births needed) = targets less what relations already tell:',dict(cnt))
print('4. target 128 in E, separate witness. What stands in the place of the target at the reading; the reading; whether it differs from what the word foretells')
path,T,ax=RUN['E','apart']; c=C['E',1]; v=[(g,0) for g in BANK['E']]
for k in path: act(c,v,k)
W=v[9]; X0=v[7]; A=v[6]
for nm,w in (('first route, a b c d | d a b c',(0,1,2,3,3,0,1,2)),('second route, a b c d | d c b a',(0,1,2,3,3,2,1,0))):
    x=X0
    for i in w: x=mul(c,x,v[ax[i]])
    told=x[1]^X0[1]
    for who,y in (('the true thing',x),('the true thing, a sign put in',(x[0],x[1]^1)),('a stranger of the same meaning and sign',(x[0],x[1])),('the thing as it was at the start',X0),('made from the witness: the child times A undone',mul(c,W,inv(c,A)))):
        r=mul(c,inv(c,W),mul(c,y,A)); assert r[0]==0; print('  ',nm,':',who,': reads',r[1],', foretold',told,', ','DIFFERS' if r[1]!=told else 'passes')
w=(0,1,2,3,3,2,1,0); x=X0
for i in w: x=mul(c,x,v[ax[i]])
Y=(X0[0],X0[1]^1); W2=mul(c,Y,A); print('   if the child was made from a stranger of the same meaning and the other sign: the true thing reads',mul(c,inv(c,W2),mul(c,x,A))[1],', foretold',x[1]^X0[1],': the reading is off by the sign between the two')
v2=list(v); told=0; got=[]
for call in range(6):
    w=((0,1,2,3,3,0,1,2),(0,1,2,3,3,2,1,0))[call%2]
    for i in w: v2[7]=mul(c,v2[7],v2[ax[i]])
    told^=1-call%2; got.append((mul(c,inv(c,W),mul(c,v2[7],v2[6]))[1],told))
print('   one child kept over six calls of the gate, nothing turned back: (reading, all signs so far together)',got)
print('5. a reader looks at the target before and after, with a sign of its own each time (s, then s2); the difference is right when',{(s,s2):all((t^s2)^(0^s)==t for t in (0,1)) for s in (0,1) for s2 in (0,1)})
def real(c,g,s):
    p=q=0; m=rels(g)[0]
    for i in range(len(g)):
        if m>>i&1: p^=s[i]^c[q][g[i]]; q^=g[i]
    return p
def around(c,st,back):
    """all states one hit away; back: hits undone"""
    g,s=st
    for i in range(9):
        for j in range(9):
            if i!=j and B[g[i]][g[j]]: x=mul(c,(g[j],s[j]),inv(c,(g[i],s[i])) if back else (g[i],s[i])); yield g[:j]+(x[0],)+g[j+1:],s[:j]+(x[1],)+s[j+1:]
print('6. nine places and one more hit: fewest hits to bring all meanings and the one real sign back, both routes:',end=' ')
for tag in 'EU':
    c=C[tag,1]; path,T,ax=RUN[tag,'apart']; v=[(g,0) for g in BANK[tag]]
    for k in path[:-1]: act(c,v,k)
    for w in ((0,1,2,3,3,0,1,2),(0,1,2,3,3,2,1,0)):
        x=list(v)
        for q,i in enumerate(w):
            x[7]=mul(c,x[7],x[ax[i]])
            if q==4: x[ax[4]]=mul(c,x[ax[4]],x[7])
        key=lambda st:(st[0],real(c,*st)); near=[]
        for st,back in ((tuple(zip(*x)),False),(tuple(zip(*v)),True)):
            seen={key(st):0}; cur=[st]
            for d_ in (1,2):
                nx=[]
                for a in cur:
                    for b in around(c,a,back):
                        if key(b) not in seen: seen[key(b)]=d_; nx.append(b)
                cur=nx
            near.append(seen)
        print(tag,min((n+near[1][k] for k,n in near[0].items() if k in near[1]),default='more than 4'),end=' ')
print()
