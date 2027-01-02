# Exact checks beside Own.lean, in separate code. One x and one y, unless said otherwise. Exact whole numbers only. Writes data.json.
import json,sys
from itertools import combinations,product
from functools import lru_cache
from pathlib import Path
H=Path(__file__).resolve().parent; sys.setrecursionlimit(10000)
x,y='x','y'; start=(x,y)
@lru_cache(None)
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
@lru_cache(None)
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
def other(a,b): return kind(a)!=kind(b) and kind(a)*kind(b)!=0
def show(a): return a if isinstance(a,str) else '['+show(a[0])+', '+show(a[1])+']'
@lru_cache(None)
def word(a):                                  # sign and letters; here x x = y y = +1, x y = - y x. Parts 13 and 14 take all squares
    if isinstance(a,str): return 0,kind(a)
    (s,p),(t,q)=word(a[0]),word(a[1]); return s^t^(p>>1&1&q),p^q
LV=[list(start)]                              # all things at most t deep
for t in range(3): LV.append(list(start)+[(a,b) for a in LV[-1] for b in LV[-1] if other(a,b)])
def upto(d): return LV[d] if d>=0 else []      # LV goes to depth 3; a run that would need more stops with an error, it is not cut off
w=(x,y); T1=(((x,y),x),w); T2=(((x,w),x),y)
# the rules: what (u, v) has to wait for
def need(rule,u,v):
    du,dv=depth(u),depth(v); out=[]
    U=[(u,z) for z in upto(dv-1) if other(u,z)]; V=[(v,z) for z in upto(du-1) if other(v,z)]
    if rule=='none': return []
    if rule=='own': return U+V
    if rule=='less': return U if du<=dv else V
    if rule=='deeper': return U if dv<=du else V
    if rule=='first': return U
    if rule=='step': return [(a,b) for a in upto(max(du,dv)-1) for b in upto(max(du,dv)-1) if other(a,b)]
RULES=('none','step','own','less','deeper','first')
# 1. every lawful record of up to 5 acts
def acts(h):
    T=list(start)+[e for e in h]; return [(a,b) for a in T for b in T if other(a,b) and (a,b) not in h]
n=0; same=0; rows={r:0 for r in RULES}
def go(h,ok,left):
    global n,same
    n+=1
    for r in RULES: rows[r]+=ok[r]
    if not left: return
    hs=set(h)
    for e in acts(h):
        u,v=e; past=lambda g,a: frozenset(q for p,q in g if p==a)
        # the act changes what u has done, and what no other thing has done; u itself is the same
        assert past(h+(e,),u)!=past(h,u) and all(past(h+(e,),a)==past(h,a) for a in start+h+(e,) if a!=u); same+=1
        k={r:ok[r] and all(q in hs for q in need(r,u,v)) for r in RULES}; assert (not k['own'] or k['less']) and (not k['own'] or k['deeper'] and k['first'])
        go(h+(e,),k,left-1)
go((),{r:True for r in RULES},5)
print('1. lawful records of up to 5 acts:',n,'| acts tried:',same,'| each changed what its first maker has done, and no other thing | records that keep each rule:',rows)
# 2. leave one act out: how far does each rule get? What may be done only grows, so the end does not depend on the order
def far(rule,out,cap):
    done=set(); T=list(start); new=True
    while new:
        new=False
        for a in list(T):
            for b in list(T):
                e=(a,b)
                if e!=out and other(a,b) and e not in done and waits(rule,a,b,done):
                    done.add(e); T.append(e); new=True; assert len(done)<cap
    return len(done),max(map(depth,T))
def waits(rule,u,v,done):
    du,dv=depth(u),depth(v); two=(rule=='own')
    if rule=='step': return all((a,b) in done for a in upto(max(du,dv)-1) for b in upto(max(du,dv)-1) if other(a,b))
    return ((not two and du>dv) or all((u,z) in done for z in upto(dv-1) if other(u,z))) and ((not two and du<=dv) or all((v,z) in done for z in upto(du-1) if other(v,z)))
outs=((y,x),(x,w),(w,x)); table={}
for r in ('own','less','step'):
    table[r]=[far(r,o,10**6) for o in outs]; print('2.',r,'| acts that can be done with one left out:',{show(o):k[0] for o,k in zip(outs,table[r])},'| deepest thing made:',[k[1] for k in table[r]],'| then nothing more can be done')
for r in ('deeper','first'):
    t=x; done=set()
    for i in range(200):
        assert other(t,y) and (depth(t)==0 or all(q in done for q in ([(t,z) for z in upto(depth(y)-1)]))); done.add((t,y)); t=(t,y)
    assert (y,x) not in done; print('2.',r,'| [y, x] left out: x, [x, y], [[x, y], y], ... each meets y next, 200 acts and no end')
# 3. the two ways
assert kind(T1)==kind(T2) and word(T1)[1]==word(T2)[1] and word(T1)[0]!=word(T2)[0]
tried=0
def one(u,v): return (((u,v),u),(u,v))
def two(u,v): return (((u,(u,v)),u),v)
def ok(a): return isinstance(a,str) or (ok(a[0]) and ok(a[1]) and other(a[0],a[1]))
for u in LV[3]:
    for v in LV[3]:
        if other(u,v):
            p,q=one(u,v),two(u,v); assert ok(p) and ok(q) and kind(p)==kind(q)==kind(u) and word(p)[1]==word(q)[1] and word(p)[0]!=word(q)[0]; tried+=1
print('3. from every act of two things at most 3 deep:',tried,'acts | both ways lawful, both mean what u means, opposite words')
# 4. how early can both be there, under each rule
def into(a): return set() if isinstance(a,str) else {a}|into(a[0])|into(a[1])
early={}
for r in ('none','less','own','step'):
    got=set(); todo=list(into(T1)|into(T2))
    while todo:
        e=todo.pop()
        if e in got: continue
        got.add(e); todo+=[q for a in e for q in into(a)]+need(r,*e)
    early[r]=len(got)
print('4. the fewest acts after which both ways are there:',early)
# 5. if what a thing has done is a part of it, and the old one stays too: [y, x] left out
def tagged(out,cap):
    A=[(x,frozenset()),(y,frozenset())]; done=set(); new=True
    while new:
        new=False
        for a in list(A):
            for b in list(A):
                if (a,b) in done or (a[0],b[0])==out or not other(a[0],b[0]): continue
                q=need('less',a[0],b[0]); who=a if depth(a[0])<=depth(b[0]) else b
                if all(z in who[1] for _,z in q):
                    done.add((a,b)); new=True
                    for c in (((a[0],b[0]),frozenset()),(a[0],a[1]|{b[0]})):
                        if c not in A: A.append(c)
                    if len(done)>=cap: return None
    return len(done),len(A),len({a[0] for a in A})
t=tagged((y,x),100000); print('5. what it has done counted as a part, the old one staying, [y, x] left out | acts, things, different makings:',t,'| one case, it stops'); assert t
# 6. nets with more start items: after any act an odd ring is there, and both ways are lawful
c=0
for m in (2,3,4):
    E=list(combinations(range(m),2))
    for bits in product((0,1),repeat=len(E)):
        G=[[0]*m for _ in range(m)]
        for (i,j),b in zip(E,bits): G[i][j]=G[j][i]=b
        B=lambda p,q: sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
        for p in range(1,1<<m):
            for q in range(1,1<<m):
                if B(p,q):
                    assert B(q,p) and B(p,p^q) and B(q,p^q); z=p
                    for g in (q,p,p^q): assert B(z,g); z^=g
                    e=z; z=p
                    for g in (p^q,p,q): assert B(z,g); z^=g
                    assert z==e; c+=1
print('6. every net on 2 to 4 start items, every two others:',c,'| the ring of three is there, both ways can be done and end alike')
# 7. each two once, in step (Audit48.OnceInStep): every record of up to 7 acts. Never both ways round, and never even when x and y change names
@lru_cache(None)
def swap(a): return {'x':'y','y':'x'}[a] if isinstance(a,str) else (swap(a[0]),swap(a[1]))
seen=set(); m=0
def once(h,left):
    global m
    k=frozenset(h)
    if k in seen: return
    seen.add(k); m+=1; T=list(start)+list(h)
    assert not any((b,a) in k for a,b in k) and not (T1 in k and T2 in k)
    if k: assert {swap(a) for a in k}!=k
    if not left: return
    for a in T:
        for b in T:
            if other(a,b) and (a,b) not in k and (b,a) not in k and all((p,q) in k or (q,p) in k for p in T for q in T if other(p,q) and max(depth(p),depth(q))<max(depth(a),depth(b))): once(h+((a,b),),left-1)
once((),7); print('7. each two once: sets of up to 7 acts',m,'| never both ways round; never the same when x and y change names')
for t in range(4): assert {swap(a) for a in LV[t]}==set(LV[t])
print('7. each two in both orders: all that is at most 0, 1, 2, 3 deep is the same when x and y change names')
# 8. the row of x: with how many of the things there is it other? More than one just when x and y have met, in whichever order
c8=0
def row8(h,left):
    global c8
    T=list(start)+list(h); assert (sum(other('x',a) for a in T)>=2)==(('x','y') in h or ('y','x') in h); c8+=1
    if left:
        for e in acts(h): row8(h+(e,),left-1)
row8((),4); print('8. records of up to 4 acts:',c8,'| x is other to more than one thing there just when x and y have met')
# 9. with x x = y y = +1: when is no minus there? Every lawful record of up to 5 acts: just when all acts go by one lead (x before x + y before y), or all against it
def clean(T):
    w={}
    for a in T:
        if w.setdefault(kind(a),word(a)[0])!=word(a)[0]: return False
    return True
LEAD={(1,2),(1,3),(3,2)}; tot=free=0; seen=set()
def go9(h,left):
    global tot,free
    k=frozenset(h)
    if k in seen: return
    seen.add(k); tot+=1; c=clean(list(start)+list(h)); p=[(kind(a),kind(b)) for a,b in h]
    assert c==(all(e in LEAD for e in p) or all((b,a) in LEAD for a,b in p)); free+=c
    if left:
        for e in acts(h): go9(h+(e,),left-1)
go9((),5); print('9. squares +1: lawful sets of up to 5 acts:',tot,'| without a minus:',free,'| just those where all acts go by one lead, or all against it')
# 10. each two once, in step: how many sets of acts have no minus
F={frozenset()}; line=[]
for m in range(1,10):
    G=set()
    for k in F:
        T=list(start)+list(k); left=[(a,b) for a in T for b in T if other(a,b) and (a,b) not in k and (b,a) not in k]; d=min(max(depth(a),depth(b)) for a,b in left)
        G|={k|{e} for e in left if max(depth(e[0]),depth(e[1]))==d}
    F=G; line.append((m,len(F),sum(clean(list(start)+list(k)) for k in F)))
print('10. each two once: acts, sets, sets without a minus:',line)
b=(w,y); V1=(((x,y),b),w); V2=(((x,w),b),y); A=into(V1)|into(V2); assert all(other(*e) for e in A) and not any((q,p) in A for p,q in A) and kind(V1)==kind(V2) and word(V1)[0]!=word(V2)[0]
print('10. on x act y, b, c, or c, b, y (c = [x, y], b = [c, y]):',len(A),'acts, each two once, same meaning, opposite words')
# 11. every law that goes by what the two mean (64: which of the six ordered pairs of meanings act). Done to the end, up to 3 deep: is a minus there?
PAIRS=[(a,b) for a in (1,2,3) for b in (1,2,3) if a!=b]; sk={1:2,2:1,3:3}; res=[]
for bits in product((0,1),repeat=6):
    M={p for p,b in zip(PAIRS,bits) if b}; T=list(start)
    for _ in range(3): T=list(start)+[(a,b) for a in T for b in T if (kind(a),kind(b)) in M]
    names=any((sk[a],sk[b]) not in M for a,b in M); acts_=len(T)>2; res.append((acts_,not names,clean(T),M))
act=[r for r in res if r[0]]; free=[r for r in act if r[2]]
assert not any(r[1] for r in free) and all(r[3]<=LEAD or {(b,a) for a,b in r[3]}<=LEAD or {(1,2),(2,1)}-r[3] for r in free)
print('11. laws by meaning:',len(res),'| under which anything is done:',len(act),'| the same when x and y change names:',sum(r[1] for r in act),', each brings a minus | without a minus:',len(free),', none the same when x and y change names')
full=[r for r in free if all((a,b) in r[3] or (b,a) in r[3] for a,b in PAIRS)]; print('11. without a minus, and each two others act in one order at least:',len(full),[sorted(r[3]) for r in full])
# 12. how much of "all of it" has to be done: two acts
for h in (((x,y),(y,x)),): assert not clean(list(start)+list(h))
D1=[(a,b) for a in LV[1] for b in LV[1] if other(a,b)]; assert all((b,a) in D1 for a,b in D1)
print('12. first round: acts [x, y] and [y, x], and a minus is there | all acts at most 1 deep:',len(D1),', in',len(D1)//2,'pairs, each pair a minus')
# 13. any start, any squares: no minus just when one table (a sign for each meaning, plus for the start items) agrees with every act
def explore(n,edges,sq,cap):
    G=[[0]*n for _ in range(n)]
    for i,j in edges: G[i][j]=G[j][i]=1
    B=lambda p,q: sum(G[i][j] for i in range(n) if p>>i&1 for j in range(n) if q>>j&1)&1
    b=lambda p,q: (sum(G[i][j] for i in range(n) if p>>i&1 for j in range(i) if q>>j&1)+sum(sq[i] for i in range(n) if p&q&1<<i))&1
    seen=set(); tot=free=0
    def go(h,T,left):
        nonlocal tot,free
        k=frozenset(h)
        if k in seen: return
        seen.add(k); tot+=1; s={}; c=all(s.setdefault(m,e)==e for m,e,_ in T); free+=c; t={1<<i:0 for i in range(n)}
        assert c==all(t.setdefault(u[0]^v[0],t[u[0]]^t[v[0]]^b(u[0],v[0]))==t[u[0]]^t[v[0]]^b(u[0],v[0]) for u,v in h)
        if left:
            for u in T:
                for v in T:
                    if B(u[0],v[0]) and (u,v) not in k: go(h+((u,v),),T+((u[0]^v[0],u[1]^v[1]^b(u[0],v[0]),(u[2],v[2])),),left-1)
    go((),tuple((1<<i,0,i) for i in range(n)),cap); return tot,free
runs=sets=clear=0; two=set()
for s_,cap in ((2,5),(3,3),(4,3)):
    E=list(combinations(range(s_),2))
    for bits in product((0,1),repeat=len(E)):
        if not any(bits) or (s_==4 and sum(bits)>3): continue
        for sq in product((0,1),repeat=s_):
            if s_==4 and sq not in ((0,)*4,(1,)*4): continue
            t_,f_=explore(s_,[e for e,b_ in zip(E,bits) if b_],sq,cap); runs+=1; sets+=t_; clear+=f_
            if s_==2: two.add((t_,f_))
print('13. independent starts and squares tried:',runs,'| sets of acts:',sets,'| without a minus:',clear,'| just those with a table that agrees | one x and one y, all four squares:',two)
# 14. one x and one y: which way round, by the squares
for sq in product((0,1),repeat=2):
    b=lambda p,q: ((p>>1&1&q)+(sq[0]&p&q)+(sq[1]&(p>>1)&(q>>1)))&1
    w=[sorted((p,q) for p in (1,2,3) for q in (1,2,3) if p!=q and (t3*(p==3))^(t3*(q==3))^b(p,q)==t3*(p^q==3)) for t3 in (0,1)]
    assert {(q,p) for p,q in w[0]}==set(w[1]) and all(({(p,q),(q,p)}&set(w[0])).__len__()==1 for p in (1,2,3) for q in (1,2,3) if p!=q)
    turn={1:2,2:3,3:1}; fair={(turn[p],turn[q]) for p,q in w[0]}==set(w[0]); print('14. x x =','-+'[1-sq[0]]+'1, y y =','-+'[1-sq[1]]+'1: first before second',w[0],'or all the other way | a round, nobody first:',fair); assert fair==(sq==(1,1))
(H/'data.json').write_text(json.dumps(dict(records=n,keep=rows,left_out={r:{show(o):k[0] for o,k in zip(outs,v)} for r,v in table.items()},early=early,once=line[-1]),separators=(',',':'))+'\n')
