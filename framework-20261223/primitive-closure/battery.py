"""The native battery for Closure.lean. Agent-written, Jan 1, 2027. Own code; whole numbers and fractions only, no chance. python3 -I battery.py packet.csv
Banks: the two rank-six and two rank-eight rosters E and U of Origin (2b239121e, resident/route.py), the comparison tables copied from there. packet.csv: the 512 phases (2b2d9ef66, git blob b49b1144).
Writes battery.json for the pictures."""
import sys, itertools, collections, json, csv
from fractions import Fraction as Fr
from pathlib import Path
out={}; say=print
par=lambda x:x.bit_count()&1
def form(J):
    n=len(J); L=[0]*(1<<n)
    for x in range(1,1<<n): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
    return [[par(L[x]&y) for y in range(1<<n)] for x in range(1<<n)]
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}; B={n:form(J[n]) for n in J}
E={n:[1<<i for i in range(n)] for n in J}; U={n:[14,13,11,7]+E[n][4:] for n in J}
def rank(vs):
    b=[]
    for v in vs:
        for w in b: v=min(v,v^w)
        if v: b.append(v)
    return len(b)
# signed words: a thing is (sign bit, meaning) over a frame; the product of a and b gets the sign c(a,b), with c(a,b)+c(b,a)=B(a,b)
def signed(n):
    """a frame of pairs e_i,f_i for B, found step by step; c(a,b)= sum of f-part of a times e-part of b"""
    b=B[n]; left=list(range(1,1<<n)); pairs=[]
    while left:
        e=left[0]; f=next(v for v in left if b[e][v]); pairs.append((e,f)); left=[v for v in left if not b[e][v] and not b[f][v]]
    ec=[sum(b[v][f]<<i for i,(e,f) in enumerate(pairs)) for v in range(1<<n)]; fc=[sum(b[v][e]<<i for i,(e,f) in enumerate(pairs)) for v in range(1<<n)]
    c=lambda a,v: par(fc[a]&ec[v])
    assert all((c(a,v)^c(v,a))==b[a][v] for a in range(1<<n) for v in range(1<<n)); return c,pairs,ec,fc
SG={n:signed(n) for n in J}
def mul(n,x,y): return (x[0]^y[0]^SG[n][0](x[1],y[1]),x[1]^y[1])
def prod(n,l):
    r=(0,0)
    for a in l: r=mul(n,r,a)
    return r
# 1. sums of parents on all 16 cross patterns, in the rank-eight frame
want=set(itertools.product((0,1),repeat=4)); b=B[8]
def quads(pool,n,own=True):
    b=B[n]; c=collections.Counter(); ex={}
    P=[p for p in itertools.combinations(pool,2) if b[p[0]][p[1]]]
    for (x,y),(z,w) in itertools.combinations(P,2):
        if len({x,y,z,w})<4 or rank([x,y,z,w])<4: continue
        M=(b[x][z],b[x][w],b[y][z],b[y][w]); k=sum(M); c[k]+=1; ex.setdefault(M,(x,y,z,w)); ex.setdefault((M[0],M[2],M[1],M[3]),(z,w,x,y))
    return c,ex
_,ex=quads(range(1,64),8); assert want<=set(ex),len(ex)
rows=[]
for M in sorted(want):
    x,y,z,w=ex[M]; laws=set()
    for a1,a2,b1,b2 in itertools.product((1,-1),repeat=4):
        L=collections.Counter(); R=collections.Counter()
        for p,a in ((x,a1),(y,a2)):
            for q,d in ((z,b1),(w,b2)):
                s,m=mul(8,(0,p),(0,q)); L[m]+=a*d*(-1)**s; s,m=mul(8,(0,q),(0,p)); R[m]+=a*d*(-1)**s
        assert len(L)==4 and set(L)==set(R); laws.add(tuple(sorted({L[m]*R[m] for m in L})))
    assert len(laws)==1; law=laws.pop(); rows.append((M,law)); assert (len(law)==1)==(len(set(M))==1) and (len(law)>1 or law[0]==(-1)**M[0])
    assert all((mul(8,(0,p),(0,q))!=mul(8,(0,q),(0,p)))==bool(b[p][q]) for p in (x,y) for q in (z,w))
say('1. 16 cross patterns, each with 16 choices of signs: one number for both orders in',[M for M,l in rows if len(l)==1],'with',[l[0] for M,l in rows if len(l)==1],'; none in the other',sum(len(l)>1 for M,l in rows))
out['patterns']=[dict(M=M,laws=l,example=ex[M]) for M,l in rows]
# 2. which patterns do the installed residents have?
out['census']={}
for n in (6,8):
    for nm,F in (('E',E[n]),('U',U[n])):
        c,e=quads(F,n); out['census'][f'{nm}{n}']=dict(roster=F,by_number_of_others=[c[k] for k in range(5)],all_other=e.get((1,1,1,1)),all_silent=e.get((0,0,0,0)))
        say('2. rank',n,nm,'pairs of contacts by how many of the four cross comparisons say other, 0 to 4:',[c[k] for k in range(5)],'; all other e.g.',e.get((1,1,1,1)),'; all silent e.g.',e.get((0,0,0,0)))
# 3. use again, or leave a sign: every real handoff
tot=collections.Counter()
for n in (6,8):
    b=B[n]
    for F in (E[n],U[n]):
        for y in range(1,1<<n):
            act=[v for v in F if b[v][y]]
            for a in act:
                for v in act:
                    if v==a: continue
                    again=b[a][y^v]; sign=int(mul(n,(0,a),(0,v))!=mul(n,(0,v),(0,a))); tot[again,sign]+=1
                    assert (b[v][y^a]==1)==(sign==0)   # the gate of Origin 59: v also hits the value before
say('3. all handoffs a then v on both ranks and rosters, (a can act again, a and v leave a sign):',dict(tot)); out['handoffs']={str(k):v for k,v in tot.items()}
# 4. the real cycle
b=B[8]; T=[7,39,103,71]; A=[32,64,32,64]; w=(0,7); line=[]
for i,a in enumerate(A):
    assert b[a][T[i]]; w=mul(8,(0,a),w); line.append((a,T[i],w[1],w[0])); assert w[1]==T[(i+1)%4]
say('4. the cycle: act, from, to, sign',line,'; 32 and 64 other:',b[32][64],'; references 3 and 35 beside 32, 64:',[(b[t][32],b[t][64]) for t in (3,35)])
six=[7,39,55,23]; b6=B[6]; assert all(b6[six[i]^six[(i+1)%4]][six[i]] for i in range(4)); say('   rank six: acts',[six[i]^six[(i+1)%4] for i in range(4)],'other:',b6[32][16])
say('   what 35 reads at the four places:',[b[35][t] for t in T],'; the sign of 35 with the last two acts:',[b[35][T[i]^T[(i+2)%4]] for i in range(4)],'; by moving 35 past them:',[int(prod(8,[(0,35),(0,A[i]),(0,A[(i+1)%4])])!=prod(8,[(0,A[i]),(0,A[(i+1)%4]),(0,35)])) for i in range(4)])
orders={prod(8,[(0,a) for a in p]) for p in set(itertools.permutations(A))}; say('   all orders of the four acts give',len(orders),'signed result; of 14, 64 in U:',len({prod(8,[(0,14),(0,64)]),prod(8,[(0,64),(0,14)])}))
out['cycle']=dict(line=line,read35=[b[35][t] for t in T],read3=[b[3][t] for t in T])
# 4b. the same four acts, kept in two ways: as words (a thing is the product of its makers), and as sums of the parents that Origin 62 (313e6bcb2) finds in the square: 32 = 3 + 35, 64 = 4 + 68
# the cover asks that each parent squares to +1. So each thing gets a factor i where its word squares to -1; coefficients are whole numbers a + b i, kept as pairs
c8=SG[8][0]; turn4=lambda a,k: (a,(-a[1],a[0]),(-a[0],-a[1]),(a[1],-a[0]))[k%4]
def times(p,q):
    o={}
    for m,a in p.items():
        for k,d in q.items():
            v=m^k; z=turn4((a[0]*d[0]-a[1]*d[1],a[0]*d[1]+a[1]*d[0]),c8(m,m)+c8(k,k)-c8(v,v)+2*c8(m,k)); o[v]=(o.get(v,(0,0))[0]+z[0],o.get(v,(0,0))[1]+z[1])
    return {k:v for k,v in o.items() if v!=(0,0)}
assert all(times({a:(1,0)},{a:(1,0)})=={0:(1,0)} for a in range(256)) and all(times({a:(1,0)},{v:(1,0)})=={k:(x*(-1)**b[a][v],y*(-1)**b[a][v]) for k,(x,y) in times({v:(1,0)},{a:(1,0)}).items()} for a in range(1,256,5) for v in range(1,256,3))
star=(3,35,4,68); assert all(b[x][y] for x,y in itertools.combinations(star,2)) and rank(star)==4 and 3^35==32 and 4^68==64
laps=set()
for s1,s2,s3,s4 in itertools.product((1,-1),repeat=4):
    P={3:(s1,0),35:(s2,0)}; Q={4:(s3,0),68:(s4,0)}; lap=times(times(times(Q,P),Q),P); calm=times(times(times(Q,Q),P),P)
    assert set(lap)==set(calm)=={0} and lap[0][1]==calm[0][1]==0; laps.add(Fr(lap[0][0],calm[0][0]))
wl,wc=prod(8,[(0,a) for a in (64,32,64,32)]),prod(8,[(0,a) for a in (64,64,32,32)]); assert wl[1]==wc[1]==0
say('4b. the lap 32, 64, 32, 64 beside 32, 32, 64, 64. Kept as words:',(-1)**(wl[0]^wc[0]),'; kept as sums of the parents, all 16 choices of signs:',[str(v) for v in laps],'; the turns and all readings are the same'); out['two_ways']=dict(words=(-1)**(wl[0]^wc[0]),sums=[int(v) for v in laps])
# 5. stopped, substituted, undone: what each reading sees
def hist(l,src):
    s=(0,7); seen=[[b[t][7] for t in (3,35)]]
    for a in l: s=mul(8,(0,a),s); seen.append([b[t][s[1]] for t in (3,35)])
    return dict(comparisons=seen,meaning=s[1],sign=s[0],source=src)
H={'genuine, 32 then 64':hist([32,64],'35 made by 32 on 3'),'the other order, 64 then 32':hist([64,32],'35 made by 32 on 3'),'stopped after 32':hist([32],'35 made by 32 on 3'),'no act':hist([],'35 made by 32 on 3'),'undone, 32 then 32':hist([32,32],'35 made by 32 on 3'),'twin reference':hist([32,64],'35 made by 128 on 163')}
assert b[32][3] and b[128][163] and 163^128==35
for k,v in H.items(): say('5.',k,v)
V={k:hist(l,'') for k,l in (('U: 14 then 64',[14,64]),('U: 64 then 14',[64,14]))}
x,y=(mul(8,(0,14),(0,64)),mul(8,(0,64),(0,14))); say('5. U, made things: [14,64]',x,'[64,14]',y,'same meaning, opposite:',x[1]==y[1] and x[0]!=y[0]); out['histories']=H; out['made']=dict(a=x,b=y)
# 6. Origin's three menus again, with own code; then: how many lasting runs have two acts in a row that leave a sign?
def runs(ordered,undo):
    b=B[8]
    def see(x,y,v): e=[(b[x][j],b[y][j],b[v][j]) for j in (3,35)]; return (b[x][v],)+tuple(e if ordered else sorted(e))
    views={}
    def row(F,x,y):
        k=(F[0],x,y)
        if k not in views: views[k]=[(u,see(x,y,u)) for u in F if b[y][u]]
        return views[k]
    def go(F,x,y,rule,seen,path):
        if (x,y) in seen: yield path,seen[x,y],rule; return
        R=row(F,x,y)
        for v,s in R:
            if not undo and v==x^y: continue
            new={}; ok=True
            for u,l in R:
                want=u==v
                if rule.get(l,want)!=want or new.get(l,want)!=want: ok=False; break
                new[l]=want
            if ok: yield from go(F,y,y^v,{**rule,**new},{**seen,(x,y):len(path)},path+[v])
    return [((p,i),(q,k)) for p,i,r in go(E[8],7,39,{},{},[]) for q,k,_ in go(U[8],7,39,r,{},[])]
out['menus']=[]
for nm,o,u,claim in (('no undo, reference unordered',0,0,(12,1)),('undo allowed, reference unordered',0,1,(347,1)),('no undo, reference ordered',1,0,(629,5))):
    R=runs(o,u); full=[r for r in R if r[0][1]==r[1][1]==0]; assert (len(R),len(full))==claim,(len(R),len(full))
    def signs(p,i): loop=p[i:]; return sum(b[loop[k]][loop[(k+1)%len(loop)]] for k in range(len(loop)))
    a=sum(1 for r in R if any(signs(*w) for w in r)); f=sum(1 for r in full if any(signs(*w) for w in r)); both=sum(1 for r in R if all(signs(*w) for w in r))
    out['menus'].append(dict(menu=nm,runs=len(R),leave_sign=a,sign_in_both_worlds=both,returning=len(full),returning_with_sign=f))
    say('6.',nm,':',len(R),'lasting pairs of runs (Origin:',claim[0],'); with a sign between two acts in a row of the loop, in a world:',a,', in both:',both,'; coming back to the first cut:',len(full),', of these with a sign:',f)
    # the hidden sign of a loop: each act is there an even number of times. Bring the same acts side by side; each change of order of two others changes the sign once
    def hidden(loop):
        assert all(k%2==0 for k in collections.Counter(loop).values()); word=prod(8,[(0,a) for a in loop]); still=prod(8,[(0,a) for a in sorted(loop)]); assert word[1]==still[1]==0
        t=sum(b[loop[i]][loop[j]] for i in range(len(loop)) for j in range(i+1,len(loop)) if loop[i]>loop[j])%2; assert t==(word[0]^still[0]); return t
    H2=collections.Counter((hidden(p[i:]),hidden(q[k:])) for (p,i),(q,k) in full); A2=collections.Counter((hidden(p[i:]),hidden(q[k:])) for (p,i),(q,k) in R)
    say('   hidden sign of the loop (E, U), runs that come back to the first cut:',dict(H2),'; all lasting runs:',dict(A2)); out['menus'][-1].update(hidden_returning={str(k):v for k,v in H2.items()},hidden_all={str(k):v for k,v in A2.items()},returning_runs=[dict(E=p,U=q,hidden=(hidden(p),hidden(q)),signs=(signs(p,0),signs(q,0))) for (p,i),(q,k) in full])
    for (p,i),(q,k) in full: say('   loop E',p,'U',q,'hidden',hidden(p),hidden(q))
# 6b. without any gate: the shortest loop of hits, no act undone at once, that brings back both values and changes the hidden sign
def hide(F,n,mask,a): return sum(B[n][F[a]][F[j]] for j in range(a+1,len(F)) if mask>>j&1)%2
def shortest(F,n,want,starts=None):
    """over all starts (x,y) with x+y a resident that hits y; state: last act, acts there an odd number of times, hidden sign"""
    b=B[n]; best=None
    for y0 in range(1,1<<n):
        for a0 in range(n):
            if not b[F[a0]][y0]: continue
            if starts and (y0^F[a0],y0) not in starts: continue
            first=(a0,0,0); prev={first:None}; todo=[first]; d=0; end=None
            while todo and end is None and (best is None or d<best[0]):
                new=[]; d+=1
                for s in todo:
                    last,mask,t=s; y=y0
                    for j in range(n): y^=F[j]*(mask>>j&1)
                    for a in range(n):
                        if a==last or not b[F[a]][y]: continue
                        q=(a,mask^(1<<a),t^hide(F,n,mask,a))
                        if q==(a0,0,want): prev[q,'end']=s; end=(q,s,a); break
                        if q not in prev: prev[q]=(s,a); new.append(q)
                    if end: break
                todo=new
            if end and (best is None or d<best[0]):
                path=[F[end[2]]]; s=end[1]
                while prev[s] is not None: path.append(F[prev[s][1]]); s=prev[s][0]
                best=(d,y0^F[a0],y0,path[::-1])
    return best
out['shortest']={}
for n in (6,8):
    for nm,F in (('E',E[n]),('U',U[n])):
        k,h=shortest(F,n,0),shortest(F,n,1); out['shortest'][f'{nm}{n}']=dict(kept=k,changed=h); say('6b. rank',n,nm,'shortest loop that keeps the sign (length, value before, value, acts):',k,'; that changes it:',h)
for nm,F in (('E',E[8]),('U',U[8])): h=shortest(F,8,1,{(7,39)}); out['shortest'][nm+'8 from 7,39']=h; say('   from 7, 39 in',nm,':',h)
L=[(len(w[i:]),w,i,nm) for (p,i),(q,k) in runs(1,0) for w,i,nm in ((p,i,'E'),(q,k,'U')) if (lambda l:sum(B[8][l[a]][l[c]] for a in range(len(l)) for c in range(a+1,len(l)) if l[a]>l[c])%2)(w[i:])]
m=min(L); out['gated']=dict(length=m[0],run=m[1],enters=m[2],world=m[3],lengths=dict(collections.Counter(l[0] for l in L))); say('   with the local rule and the oriented reference, shortest loop that changes the sign:',m,'; lengths',dict(collections.Counter(l[0] for l in L)))
# 6c. any roster as a graph: readings are all there is to see of the target. Is there a loop of hits that brings all readings and all acts back in pairs and changes the sign? shortest?
def flip(m,N):
    """N[i]: bit mask of what i is other to. state: readings, acts there an odd number of times, sign"""
    best=None
    for r0 in range(1,1<<m):
        seen={(r0,0,0)}; todo=[(r0,0,0)]; d=0
        while todo and (best is None or d<best):
            d+=1; new=[]
            for r1,k,t in todo:
                for a in range(m):
                    if r1>>a&1:
                        q=(r1^N[a],k^1<<a,t^((k>>(a+1)&N[a]>>(a+1)).bit_count()&1))
                        if q==(r0,0,1): best=d if best is None else min(best,d)
                        if q not in seen: seen.add(q); new.append(q)
            todo=new
    return best
def girth(m,N):
    """shortest odd ring; None if two colours are enough"""
    best=None
    for s in range(m):
        dist={(s,0):0}; todo=[(s,0)]
        for v,o in todo:
            for w in range(m):
                if N[v]>>w&1 and (w,1-o) not in dist: dist[w,1-o]=dist[v,o]+1; todo.append((w,1-o))
        if (s,1) in dist: best=dist[s,1] if best is None else min(best,dist[s,1])
    return best
tested=collections.Counter()
for m in range(1,6):
    Eg=list(itertools.combinations(range(m),2))
    for mask in range(1<<len(Eg)):
        N=[0]*m
        for k,(i,j) in enumerate(Eg):
            if mask>>k&1: N[i]|=1<<j; N[j]|=1<<i
        f,g=flip(m,N),girth(m,N); assert f==(None if g is None else 2*g),(m,N,f,g); tested[g]+=1
ring=[(m,flip(m,[1<<(i+1)%m|1<<(i-1)%m for i in range(m)])) for m in range(3,9)]
say('6c. all',sum(tested.values()),'rosters of 1 to 5 residents: a sign can change just when there is an odd ring, and the shortest loop is twice the ring; by shortest odd ring:',{str(k):v for k,v in tested.items()},'; rings of 3 to 8:',ring)
for n in (6,8):
    for nm,F in (('E',E[n]),('U',U[n])): say('   rank',n,nm,'shortest odd ring:',girth(n,[sum(B[n][a][c]<<k for k,c in enumerate(F)) for a in F]))
out['rosters']=dict(tested={str(k):v for k,v in tested.items()},rings=ring)
# 6d. the fewest acts for which the same acts can happen in two orders, each act a hit, and the signs are opposite
def two_orders(m,N,top):
    best=None
    for r0 in range(1,1<<m):
        rows=[((),r0,0)]; 
        for d in range(1,top+1):
            if best is not None and d>=best: break
            new=[]; seen={}
            for l,r1,t in rows:
                for a in range(m):
                    if r1>>a&1: new.append((l+(a,),r1^N[a],t^(sum(N[a]>>q&1 for q in l if q>a)&1)))
            for l,_,t in new:
                if seen.setdefault(tuple(sorted(l)),t)!=t: best=d; break
            rows=new
    return best
fewest=collections.Counter()
for m in range(1,6):
    Eg=list(itertools.combinations(range(m),2))
    for mask in range(1<<len(Eg)):
        N=[0]*m
        for k,(i,j) in enumerate(Eg):
            if mask>>k&1: N[i]|=1<<j; N[j]|=1<<i
        g=girth(m,N); f=two_orders(m,N,5); assert f==g,(m,N,f,g); fewest[f]+=1
say('6d. all',sum(fewest.values()),'rosters: the fewest acts that can happen in two orders with opposite signs is the shortest odd ring:',{str(k):v for k,v in fewest.items()},'(none: no such pair up to 5 acts)'); out['two_orders']={str(k):v for k,v in fewest.items()}
def walk(acts,y):
    o=[]
    for a in acts: assert B[8][a][y]; y^=a; o.append(y)
    return o
say('   U, rank eight, target 39: hits 14, 11, 32 give',walk((14,11,32),39),'; hits 32, 11, 14 give',walk((32,11,14),39),'; signs opposite:',prod(8,[(0,x) for x in (32,11,14,39)])[0]!=prod(8,[(0,x) for x in (14,11,32,39)])[0])
# 7. completed and experienced
b=B[8]; D2=[(u,v) for u in U[8] for v in U[8] if b[u][v]]; total=sum((-1)**mul(8,(0,u),(0,v))[0] for u,v in D2)
say('7. U, all first makings in both orders:',len(D2),', sum of signs',total,'; one order of each:',sum((-1)**mul(8,(0,u),(0,v))[0] for u,v in D2 if u<v),'; visits on the cycle after 4k acts:',[Fr(1,4)]*4,', after 4k+1, k=10:',[str(Fr(11 if i==0 else 10,41)) for i in range(4)]); out['completed']=dict(makings=len(D2),sum=total)
# 7b. between the cuts. Installed parts that wait: U of rank eight, each resident a part, who touches whom by the comparison, ties by place in the list. Orders picked by a fixed rule that favours one part as far as the waiting lets it
def dist(N,m):
    D=[[0 if i==j else 99 for j in range(m)] for i in range(m)]
    for i in range(m):
        q=[i]
        for v in q:
            for w in range(m):
                if N[v]>>w&1 and D[i][w]==99: D[i][w]=D[i][v]+1; q.append(w)
    return D
waits={}
for nm,F in (('E',E[8]),('U',U[8])):
    N=[sum(B[8][a][c]<<k for k,c in enumerate(F)) for a in F]; Dm=dist(N,8); W=max(map(max,Dm)); worst=Fr(0); far=0; reached=collections.Counter()
    for love in range(8):
        for mode in (0,1):                       # 0: the loved part first, then those near it; 1: the loved part last
            n=[0]*8
            for T in range(1,4001):
                ready=[i for i in range(8) if all(n[i]<n[j] or (n[i]==n[j] and i<j) for j in range(8) if N[i]>>j&1)]
                i=min(ready,key=lambda i:((Dm[love][i],i) if mode==0 else (-Dm[love][i],i))); n[i]+=1
                for a in range(8):
                    for c in range(8): assert abs(n[a]-n[c])<=Dm[a][c]; reached[Dm[a][c]]=max(reached[Dm[a][c]],abs(n[a]-n[c]))
                far=max(far,max(abs(8*n[i]-T) for i in range(8))); assert far<=8*W
    waits[nm]=dict(width=W,most_apart_by_distance=dict(reached),most_8n_minus_T=far); say('7b.',nm,'waiting: widest distance',W,'; most acts apart at distance 0,1,2,..:',[reached[k] for k in sorted(reached)],'; 8 x (acts of a part) less all acts, at most',far,'in 16 orders of 4,000 acts (the bound is',8*W,')')
free=[0]*8
for T in range(4000): free[0]+=1
say('    without the waiting one part may do all:',free)
# the growing register of one pair: each ordered pair of others makes one thing, once
def grow(rule,steps):
    """kinds 0,1,2 = x, y, x+y. rule 'depth': all of one depth, then the next (rounds). rule 'kinds': the kinds wait for each other, oldest pair first"""
    have=[1,1,0]; hi=lo=None
    if rule=='depth':
        old=[0,0,0]; seen=[]
        for _ in range(steps):
            new=[2*have[(k+1)%3]*have[(k+2)%3] for k in range(3)]; have=[[1,1,0][k]+new[k] for k in range(3)]
            if have[0]: seen.append(Fr(have[2],have[0]))
        return [round(float(v),4) for v in seen[-4:]]
    most=0; made=[0,0,0]
    for _ in range(steps):
        ready=[k for k in range(3) if all(have[k]<have[j] or (have[k]==have[j] and k<j) for j in range(3) if j!=k)]; k=ready[0]
        assert 2*have[(k+1)%3]*have[(k+2)%3]>made[k]      # an unused pair is there
        have[k]+=1; made[k]+=1; most=max(most,max(have)-min(have)) if _>0 else most
    return most,have
say('    one pair, things that stay and are made: shares of x + y to x after whole rounds',grow('depth',12),'; if the three kinds wait for each other, most apart after the first act:',grow('kinds',30000))
waits['rounds']=grow('depth',12); waits['kinds']=grow('kinds',30000); out['waiting']=waits
# 8. the 512 phases
if len(sys.argv)>1:
    R=[r for r in csv.DictReader(open(sys.argv[1])) if r['phase']!='']; same=sum((-1)**par(51&int(r['X6']))==int(r['four_slide']) for r in R); r51=next(a for a in range(64) if all(B[6][a][v]==par(51&v) for v in range(64)))
    by=collections.defaultdict(set); [by[int(r['X6'])].add(int(r['original'])) for r in R]
    say('8. 512 phases, 8 names:',len(R),'rows; the four-slide sign is the comparison with the thing',r51,'in',same,'; the original sign is fixed by the six-bit meaning at',sum(len(v)==1 for v in by.values()),'of',len(by),'meanings'); out['phase']=dict(rows=len(R),by_comparison=same,thing=r51,fixed_meanings=sum(len(v)==1 for v in by.values()))
# 9. PairFold (v6 core, Readings/PairFold.lean): folding forgets who is first, and the law never needs it
def nb(n,g,i): return (g(i+1)-g(i) if i+1<n else 0)+(g(i-1)-g(i) if i else 0)
def tick(n,m): return [[m[i][j]+Fr(1,4)*(nb(n,lambda a:m[a][j],i)+nb(n,lambda c:m[i][c],j)) for j in range(n)] for i in range(n)]
fold=lambda m:[m[i][j]+m[j][i] if i<j else m[i][i] for i in range(len(m)) for j in range(i,len(m))]
for n in (6,8):
    m=[[Fr(1+(3*i+5*j)%7,1) for j in range(n)] for i in range(n)]; k=[[m[j][i] for j in range(n)] for i in range(n)]; odd=lambda a:[a[i][j]-a[j][i] for i in range(n) for j in range(i)]; f=o=0
    for t in range(12): f+=fold(m)==fold(k); o+=m!=k and odd(m)==[-v for v in odd(k)]; m=tick(n,m); k=tick(n,k)
    say('9. PairFold on',n,'bins: a table and the same with first and second exchanged, 12 ticks: equal after folding',f,', different and opposite before folding',o)
json.dump(out,open(Path(__file__).with_name('battery.json'),'w'),indent=0,default=str)
