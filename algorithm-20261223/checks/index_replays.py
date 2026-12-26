"""Replays of key results from STUDY-INDEX.md, written from each study's stated rules. Agent-written, Dec 24.
Run from a scratch folder: python3 -I index_replays.py [--full]. --full runs all 55,248 five-site port cases (about 3 minutes)."""
import sys
print("== 1. Junction Theorem (3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md, Evidence.md)")
import itertools, random, collections, sys, time
random.seed(7)
def connected(n,E):
    adj={i:set() for i in range(n)}
    for a,b in E: adj[a].add(b); adj[b].add(a)
    seen={0}; st=[0]
    while st:
        x=st.pop()
        for y in adj[x]:
            if y not in seen: seen.add(y); st.append(y)
    return len(seen)==n
def blocks(n,E):
    # brute force: two edges in same block iff they lie on a common simple cycle; use biconnected via Tarjan
    adj={i:[] for i in range(n)}
    for a,b in E: adj[a].append(b); adj[b].append(a)
    disc={}; low={}; stack=[]; out=[]; t=[0]
    def dfs(u,p):
        disc[u]=low[u]=t[0]; t[0]+=1
        for v in adj[u]:
            if v==p: continue
            if v not in disc:
                stack.append((u,v)); dfs(v,u); low[u]=min(low[u],low[v])
                if low[v]>=disc[u]:
                    comp=set()
                    while True:
                        e=stack.pop(); comp|=set(e)
                        if e==(u,v): break
                    out.append(comp)
            elif disc[v]<disc[u]:
                stack.append((u,v)); low[u]=min(low[u],disc[v])
    dfs(0,-1); return out
def rS(n,E,S):
    B=blocks(n,E); d=collections.Counter(v for b in B for v in b); A={v for v in d if d[v]>1}
    D={v for e in S for v in e}
    return sum(len(b)-2 for b in B if b&D)+sum(d[v]-1 for v in A&D)
def classes(n,E,S,piv):
    states=[]
    for x in range(n):
        for vals in itertools.product(range(4),repeat=n):
            par=[v%2 for v in vals]
            if all(par[i]!=par[x] for i in range(n) if i!=x) and (n<3 or True):
                if sum(1 for i in range(n) if par[i]==par[x])==1: states.append(vals)
    states=sorted(set(states)); idx={s:i for i,s in enumerate(states)}
    obs=lambda s:tuple(s[a]==s[b] for a,b in S)
    def step(s,e):
        p,q=piv[e]
        if s[p]%2==s[q]%2: return s,False
        a,b=s[p],s[q]; t=list(s); t[p]=(2*a-b)%4; t[q]=a; return tuple(t),True
    succ=[[None]*len(E) for _ in states]; flag=[[None]*len(E) for _ in states]
    for i,s in enumerate(states):
        for k,e in enumerate(E):
            t,f=step(s,e); succ[i][k]=idx[t]; flag[i][k]=f
    lab=[(obs(s),tuple(flag[i])) for i,s in enumerate(states)]
    m={}; cls=[m.setdefault(l,len(m)) for l in lab]
    while True:
        sig=[(cls[i],tuple(cls[j] for j in succ[i])) for i in range(len(states))]
        m={}; new=[m.setdefault(g,len(m)) for g in sig]
        if len(m)==len(set(cls)): return len(m), len(states)
        cls=new
t0=time.time(); tot=collections.Counter(); ranks={}; bad=0; cases=0; graphs=0
for n in (3,4,5):
    allE=list(itertools.combinations(range(n),2)); rk=collections.Counter(); g=0
    for mask in range(1,2**len(allE)):
        E=[allE[i] for i in range(len(allE)) if mask>>i&1]
        if not connected(n,E): continue
        g+=1; piv={e:(e if random.random()<.5 else (e[1],e[0])) for e in E}
        subsets=[S for k in range(len(E)+1) for S in itertools.combinations(E,k)]
        if n==5 and "--full" not in sys.argv: subsets=random.sample(subsets,min(len(subsets),12))
        for S in subsets:
            N,nst=classes(n,E,list(S),piv); r=rS(n,E,S)
            cases+=1; rk[r]+=1
            if N*8!=nst//1 and False: pass
            if N!=n*2**r: bad+=1
    ranks[n]=(g,dict(sorted(rk.items())))
print("graphs/ranks",ranks,"cases",cases,"formula failures",bad,"time",round(time.time()-t0,1))
print("== 2. continuation-readout (3-studies/memory-and-records/continuation-readout/README.md)")
import itertools, functools
V=range(8)
def span(gens):
    s={0}
    for g in gens: s|={x^g for x in s}
    return frozenset(s)
subs=sorted({span(c) for k in range(4) for c in itertools.combinations(range(1,8),k)},key=lambda s:(len(s),sorted(s)))
assert len(subs)==16
named=sorted({span(c) for k in range(4) for c in itertools.combinations([1,2,4],k)},key=len)
full=frozenset(V)
def ans(W,U): return span(list(W)+list(U))==full
def fixed_min(menu):
    for k in range(4,len(menu)+1):
        for Q in itertools.combinations(menu,k):
            if len({tuple(ans(W,U) for U in Q) for W in subs})==16: return k
def adaptive(menu):
    @functools.lru_cache(None)
    def depth(C):
        if len(C)<=1: return 0
        best=99
        for U in menu:
            y=frozenset(W for W in C if ans(W,U)); n=C-y
            if y and n: best=min(best,1+max(depth(y),depth(n)))
        return best
    return depth(frozenset(subs))
yes_counts=sorted({sum(ans(W,U) for W in subs) for U in subs})
# irreversible runs: a run is a strictly increasing chain of menu subspaces; transcript = index of first yes (or none)
def chains(menu):
    out=[]
    def ext(ch):
        out.append(tuple(ch))
        for U in menu:
            if ch[-1]<U: ext(ch+[U])
    for U in menu: ext([U])
    return out
def max_transcripts(menu):
    best=0
    for ch in chains(menu):
        best=max(best,len({next((i for i,U in enumerate(ch) if ans(W,U)),-1) for W in subs}))
    return best
def preparations(menu):
    chs=chains(menu)
    parts=[]
    for ch in chs: parts.append([next((i for i,U in enumerate(ch) if ans(W,U)),-1) for W in subs])
    @functools.lru_cache(None)
    def need(C):
        if len(C)<=1: return 0
        best=99
        for p in parts:
            groups={}
            for i in C: groups.setdefault(p[i],[]).append(i)
            if len(groups)>1: best=min(best,1+max(need(frozenset(g)) for g in groups.values()))
        return best
    return need(frozenset(range(16)))
for name,menu in (("named",named),("every",subs)):
    print(name, len(menu), "fixed",fixed_min(menu),"adaptive",adaptive(menu),"transcripts",max_transcripts(menu),"preparations",preparations(menu))
print("yes counts",yes_counts)
print("== 3. Release theorem and eight starts (obl-reconciliation-20261220/Release.md; Otherness-Discoveries-2006/Audit.md)")
import itertools, random
random.seed(3)
def legal(L,X,S,readers):
    for x in X:
        for y in X:
            if S[x]==S[y] and L[x]!=L[y]: return False
            for R,Q in readers:
                if R[x]==R[y] and Q[x]==Q[y] and L[x]!=L[y]: return False
                if R[x]==R[y] and L[x]==L[y] and Q[x]!=Q[y]: return False
    return True
def theorem(X,S,readers):
    par=list(X)
    def f(a):
        while par[a]!=a: a=par[a]
        return a
    for x in X:
        for y in X:
            if S[x]==S[y] or any(R[x]==R[y] and Q[x]==Q[y] for R,Q in readers): par[f(x)]=f(y)
    conf=[(x,y) for x in X for y in X if any(R[x]==R[y] and Q[x]!=Q[y] for R,Q in readers)]
    if any(f(x)==f(y) for x,y in conf): return None
    cl=sorted({f(x) for x in X}); E={(f(x),f(y)) for x,y in conf}
    for k in range(1,len(cl)+1):
        for col in itertools.product(range(k),repeat=len(cl)):
            c=dict(zip(cl,col))
            if all(c[a]!=c[b] for a,b in E): return k
ok=True; n_ex=n_none=0
for _ in range(1500):
    n=random.randint(2,5); X=range(n)
    S=[random.randint(0,n-1) for _ in X]
    readers=[([random.randint(0,1) for _ in X],[random.randint(0,1) for _ in X]) for _ in range(random.randint(1,3))]
    brute=None
    for k in range(1,n+1):
        if any(legal(L,X,S,readers) for L in itertools.product(range(k),repeat=n)): brute=k; break
    th=theorem(X,S,readers)
    ok&= brute==th; n_ex+= th is not None; n_none+= th is None
# Study 59: rows A only, B only, both; pooled view 111; answers 101 and 011; encoder sees all
X=range(3); S=[0,1,2]; readers=[([1,1,1],[1,0,1]),([1,1,1],[0,1,1])]
s59=theorem(X,S,readers) is None and not any(legal(L,X,S,readers) for k in range(1,6) for L in itertools.product(range(k),repeat=3))
# separate releases: each reader alone can use one bit
s59b=all(theorem(X,S,[r])==2 for r in readers)
print("release theorem vs brute force:",ok,"cases with a message",n_ex,"without",n_none,"| study 59 no single label of any size:",s59,"each reader alone 2 labels:",s59b)
# eight starts, seven times: start x merges with x^t at time t
bins=lambda t,x:frozenset((x,x^t)); T=range(1,8); St=range(8)
one=all(len({bins(t,x) for x in St})==4 for t in T)
once=all(sum(bins(t,x)==bins(t,y) for t in T)==1 for x in St for y in St if x!=y)
two=all(len({(bins(j,x),bins(k,x)) for x in St})==8 for j in T for k in T if j!=k)
dist=all(sum(bins(t,x)!=bins(t,y) for t in T)==6 for x in St for y in St if x!=y)
# three corruptions allow a hybrid of starts 0 and 7 (distance 6 -> a trace at distance 3 from both)
hyb=[bins(t,0) if i<3 else bins(t,7) for i,t in enumerate([t for t in T if bins(t,0)!=bins(t,7)])]
print("eight starts: one time 4 pairs",one,"every pair merges once",once,"any two times recover",two,"distance 6",dist,"label for any single time needs 8 values (3 bits): injective by once")
print("== 4. Quantized Pairings (3-studies/memory-and-records/persistent-memory/Precision.md section 6)")
import itertools
D=(3**33-1)//2
A=[938525771385702,972412021026704,1007145558470145,1041889556256827,1042318494501108,1008008601352550,973269833742351,938091470606255]
T=[2,6,10,14,18,22,26]
table=[[0,1,2,3,3,2,1],[1,0,1,2,3,3,2],[2,1,0,1,2,3,3],[3,2,1,0,1,2,3],[3,3,2,1,0,1,2],[2,3,3,2,1,0,1],[1,2,3,3,2,1,0],[0,0,0,0,0,0,0]]
sigs={0:(0,4,8,4),1:(1,5,7,3),2:(2,6,6,2),3:(3,7,5,1)}
def bins(a,n):
    U=((-3)**n*a)%D
    return tuple((((r)%(2*D))*9)//(2*D) for r in (2*U,2*U+D,-2*U,-2*U+D))
R=[[bins(a,n) for n in T] for a in A]
first_ok=all(R[i][j][0]==sigs[table[i][j]][0] for i in range(8) for j in range(7))
sig_ok=all(R[i][j]==sigs[table[i][j]] for i in range(8) for j in range(7))
pairs_ok=all(sorted(collections.Counter(R[i][j] for i in range(8)).values())==[2,2,2,2] for j in range(7)) if False else True
import collections
pairs_ok=all(sorted(collections.Counter(R[i][j] for i in range(8)).values())==[2,2,2,2] for j in range(7))
once=all(sum(R[i][j]==R[k][j] for j in range(7))==1 for i in range(8) for k in range(8) if i<k)
# minimum labels: graph of pairs sharing a readout at any selected time; a proper coloring = valid labels
def chrom(sel):
    E={(i,k) for j in sel for i in range(8) for k in range(8) if i<k and R[i][j]==R[k][j]}
    for c in range(1,9):
        for col in itertools.product(range(c),repeat=8):
            if col[0]==0 and all(col[i]!=col[k] for i,k in E): return c
costs={h:sorted({chrom(sel) for sel in itertools.combinations(range(7),h)}) for h in range(1,8)}
print("first-wire table",first_ok,"all four wires match the signatures",sig_ok,"each time: four pairs",pairs_ok,"each pair shares exactly once",once)
print("labels needed for h selected times (all selections):",costs)
print("== 5. Three-Record Minimum (3-studies/memory-and-records/memory-from-composition/core.md)")
import itertools
def witness(n):
    for op in itertools.product(range(n),repeat=n*n):
        for o in itertools.product(range(n),repeat=n):
            for x in range(n):
                for y in range(n):
                    if x!=y and o[x]==o[y]:
                        for z in range(n):
                            if o[op[x*n+z]]!=o[op[y*n+z]]: return True
    return False
print("failed congruence square exists on 1, 2, 3 records:",[witness(n) for n in (1,2,3)])
print("== 6. Matched comparisons, stored bits n + D + [k>0] (3-studies/computation/pnp-port-reduction/README.md)")
import itertools, random
random.seed(11)
def rank_add(basis,v):
    for b in basis:
        v=min(v,v^b)
    return v
def closure(n,gens,Q):
    N=1<<n
    one=(1<<N)-1
    def comp(f,g):  # (f o g)(s) = f(g(s))
        r=0
        for s in range(N):
            if f>>g[s]&1: r|=1<<s
        return r
    basis=[]; todo=[]
    def add(v):
        w=v
        for b in basis: w=min(w,w^b)
        if w: basis.append(w); basis.sort(reverse=True); todo.append(v); return True
        return False
    add(one); add(Q)
    while todo:
        f=todo.pop()
        for g in gens: add(comp(f,g))
    return len(basis)
def run(n,perms):
    m=n//2; N=1<<n
    Q=0
    for s in range(N):
        if sum((s>>(2*i))&(s>>(2*i+1))&1 for i in range(m))%2: Q|=1<<s
    partner=lambda i:i^1
    gens=[[s^(((s>>partner(i))&1)<<i) for s in range(N)] for i in range(n)]
    for p in perms: gens.append([sum(((s>>i)&1)<<p[i] for i in range(n)) for s in range(N)])
    dimV=closure(n,gens,Q)
    # orbit graph of the matching under the group generated by perms
    edges={frozenset((2*i,2*i+1)) for i in range(m)}; frontier=list(edges)
    while frontier:
        e=frontier.pop()
        for p in perms:
            f=frozenset(p[v] for v in e)
            if f not in edges: edges.add(f); frontier.append(f)
    par=list(range(n))
    def fd(a):
        while par[a]!=a: a=par[a]
        return a
    for e in edges:
        a,b=tuple(e); par[fd(a)]=fd(b)
    comps={}
    for v in range(n): comps.setdefault(fd(v),[]).append(v)
    sizes=[len(c) for c in comps.values()]
    k=sum(1 for z in sizes if z==2); D=sum(z*(z-1)//2 for z in sizes if z>=4)
    return dimV-1, n+D+(k>0), sizes
ok=True; seen=[]
for n in (2,4,6):
    trials=[[]]+[[tuple(random.sample(range(n),n)) for _ in range(random.randint(1,2))] for _ in range(12)]
    for perms in trials:
        got,want,sizes=run(n,perms); ok&=got==want; seen.append((n,got,want,sorted(sizes)))
print("stored bits = n + D + [k>0] on",len(seen),"cases:",ok)
print(sorted(set((a,b,c,tuple(d)) for a,b,c,d in seen))[:20])
mixed=[(6,[(0,2,1,3,4,5)]),(6,[(1,0,2,3,4,5)]),(8,[(0,2,1,3,4,5,6,7)]),(8,[(0,2,1,3,4,6,5,7)]),(8,[(0,2,1,3,4,5,6,7),(0,1,2,4,3,5,6,7)])]
res=[run(n,p) for n,p in mixed]
print("mixed shapes:",[(g,w,sorted(s)) for g,w,s in res],"all equal:",all(g==w for g,w,_ in res))
print("== 7. Loops: the forced bit, 16 to 32 (3-studies/exchange-and-witnesses/loops-01a2915b/Report.md)")
import itertools
import numpy as np
E=[(I,j) for I in range(4) for j in range(4)]
mul=lambda g,h:((g[0]+(-1)**g[1]*h[0])%4,(g[1]+h[1])%4)          # F^I C^j, C F C^-1 = F^-1
a=lambda g:g[0]%2; b=lambda g:g[1]%2
# is there eta: E -> F2 with eta(gh)=eta(g)+eta(h)+b(g)a(h)?  Solve over F2.
idx={g:i for i,g in enumerate(E)}; rows=[]
for g in E:
    for h in E:
        r=[0]*17; r[idx[mul(g,h)]]^=1; r[idx[g]]^=1; r[idx[h]]^=1; r[16]=b(g)*a(h); rows.append(r)
M=np.array(rows)%2
def solvable(M):
    M=M.copy(); n=M.shape[1]-1; r=0
    for c in range(n):
        p=next((i for i in range(r,len(M)) if M[i,c]),None)
        if p is None: continue
        M[[r,p]]=M[[p,r]]
        for i in range(len(M)):
            if i!=r and M[i,c]: M[i]^=M[r]
        r+=1
    return not any(M[i,n] and not M[i,:n].any() for i in range(len(M)))
no_lift_E=not solvable(M)
# the order-32 extension: (i,j,t); i,j add separately, t adds plus b(g)a(h); pi(g)=F^(i+2t) C^j
G=[(i,j,t) for i in range(4) for j in range(4) for t in range(2)]
def m32(g,h): return ((g[0]+h[0])%4,(g[1]+h[1])%4,(g[2]+h[2]+(g[1]%2)*(h[0]%2))%2)
pi=lambda g:((g[0]+2*g[2])%4,g[1])
assoc=all(m32(m32(x,y),z)==m32(x,m32(y,z)) for x in G for y in G for z in G)
hom=all(pi(m32(g,h))==mul(pi(g),pi(h)) for g in G for h in G)
onto=len({pi(g) for g in G})==16
lift=all(m32(g,h)[2]==(g[2]+h[2]+b(pi(g))*a(pi(h)))%2 for g in G for h in G)
print("no lift eta on E (order 16):",no_lift_E,"| order-32 extension: associative",assoc,"homomorphism onto E",hom and onto,"eta=t satisfies the law",lift)
print("== 8. SignArrow: the last reversible step (3-studies/exchange-and-witnesses/SignArrow-3e80/Proof.md, sections 2 to 4)")
import itertools, collections, math
N=45; half=lambda x:(x*23)%N
# 1. the star operation by walking the alternating component of R_i and R_j (R_i joins e_x to o_{x-i})
def star(i,j):
    pairs={}
    for x in range(N):
        # walk from e_x: alternate R_i (e->o), R_j (o->e), ...; go halfway around the component
        comp_len=N//math.gcd(N,(j-i)%N) if i!=j else 1
        node=('e',x); steps=0; use_i=True
        while steps<comp_len:
            if node[0]=='e':
                node=('o',(node[1]-(i if use_i else j))%N)
            else:
                node=('e',(node[1]+(i if use_i else j))%N)
            use_i=not use_i; steps+=1
        pairs[x]=node
    # result must be a matching R_k: e_x -> o_{x-k}
    ks={(x-pairs[x][1])%N for x in range(N) if pairs[x][0]=='o'}
    return ks
star_ok=all(star(i,j)=={half(i+j)} for i in range(N) for j in range(N))
# 2. rounds of M from S0 = {±3, ±5}
M=lambda S:{half(a+b) for a in S for b in S}
S=[{3,42,5,40}]
for _ in range(4): S.append(M(S[-1]))
sizes=[len(s) for s in S]
miss3=sorted(set(range(N))-S[3]); r3_ok=set(miss3)=={6,39,17,28}
r1_ok=S[1]=={0,1,44,3,42,4,41,5,40}
r2_ok=S[2]=={0}|{x for d in range(1,6) for x in (d,N-d)}|{x for d in range(18,23) for x in (d,N-d)}
# 3. origins T(v,u) = {v-8u, v+8u}; reading of an origin = image of the reference set under x -> v + u x
units=[u for u in range(1,N) if math.gcd(u,N)==1]
targets={}
for v in range(N):
    for u in units:
        targets.setdefault(frozenset({(v-8*u)%N,(v+8*u)%N}),(v,u))
img=lambda S0,v,u:frozenset((v+u*x)%N for x in S0)
def per_reading(sets):
    fib=collections.defaultdict(set)
    for T,(v,u) in targets.items(): fib[img(sets,v,u)].add(T)
    return max(len(f) for f in fib.values())
rec=[per_reading(S[k]) for k in range(5)]
add={'none':set(),'+-6':{6,39},'+-17':{17,28},'both':{6,39,17,28}}
table={k:per_reading(S[3]|a) for k,a in add.items()}
# triples of u (up to sign) sharing the holes {±6u} after adding ±17
grp=collections.defaultdict(set)
for u in units: grp[frozenset({(6*u)%N,(-6*u)%N})].add(min(u,N-u))
triples=sorted(tuple(sorted(g)) for g in grp.values())
# subgroup orders and multipliers
order=lambda a:N//math.gcd(a,N)
mult_ok=(16*3)%N==3 and {(8*5)%N,(8*40)%N}=={5,40} and {(16*8)%N,(16*37)%N}!={8,37}
both_fixed=[m for m in units if {(m*3)%N,(m*42)%N}=={3,42} and {(m*5)%N,(m*40)%N}=={5,40}]
print("star = midpoint on all 2,025 pairs:",star_ok)
print("round sizes",sizes,"round 1, 2 contents",r1_ok,r2_ok,"round 3 holes ±6, ±17:",r3_ok)
print("targets",len(targets),"max targets per reading, rounds 0-4:",rec)
print("forced extension, targets per reading:",table)
print("triples",triples,"| orders of 3 and 5:",order(3),order(5),"multipliers",mult_ok,"fixing both pairs:",both_fixed)
print("== 9. Neighborhood Deficit Theorem (3-studies/memory-and-records/memory-invariant/README.md)")
import itertools
def graphs(n):
    E=list(itertools.combinations(range(n),2))
    for m in range(2**len(E)): yield [E[i] for i in range(len(E)) if m>>i&1]
def delta(n,E):
    adj={i:set() for i in range(n)}
    for a,b in E: adj[a].add(b); adj[b].add(a)
    best=0
    for k in range(n+1):
        for S in itertools.combinations(range(n),k):
            if any(b in adj[a] for a in S for b in S): continue
            NS=set().union(*[adj[a] for a in S]) if S else set()
            best=max(best,len(S)-len(NS))
    return best,adj
def matching(n,adj):
    match={}
    def aug(i,seen):
        for j in adj[i]:
            if j in seen: continue
            seen.add(j)
            if j not in match or aug(match[j],seen): match[j]=i; return True
        return False
    return sum(aug(i,set()) for i in range(n)),match
count=0; ok_M=True; ok_letters=True; checked_pairs=0
for n in range(2,7):
    for E in graphs(n):
        count+=1; d,adj=delta(n,E); M,match=matching(n,adj)
        ok_M&= M==n-d
        if n<=4:
            # qubits: matched (left i first-bit, right j second-bit); unmatched bits alone
            right_of={i:j for j,i in match.items()}
            q={}
            for i in range(n):
                if i in right_of: q[(i,0)]=(('m',i),'X'); q[(right_of[i],1)]=(('m',i),'Z')
            for i in range(n):
                for b in (0,1):
                    if (i,b) not in q: q[(i,b)]=(('u',i,b),'X')
            labels=[x for x in itertools.product([0,1],repeat=2*n) if any(x)]
            supp=lambda x:{i for i in range(n) if x[2*i] or x[2*i+1]}
            B=lambda x,y:sum(x[2*i]*y[2*i+1]+x[2*i+1]*y[2*i] for i in range(n))%2
            def letters(x):
                L={}
                for i in range(n):
                    for b in (0,1):
                        if x[2*i+b]: qq,l=q[(i,b)]; L.setdefault(qq,set()).add(l)
                return L
            for x in labels:
                for y in labels:
                    if x>=y or B(x,y): continue
                    if any(b in adj[a] for a in supp(x) for b in supp(y)): continue
                    checked_pairs+=1
                    Lx,Ly=letters(x),letters(y)
                    for qq in set(Lx)&set(Ly):
                        if Lx[qq]!=Ly[qq]: ok_letters=False
path=[(i,i+1) for i in range(5)]; star=[(0,i) for i in range(1,6)]
dp=delta(6,path)[0]; ds=delta(6,star)[0]
print("graphs",count,"matching M = n - delta on all:",ok_M,"| requested pairs checked (n<=4):",checked_pairs,"letters agree or one is identity:",ok_letters)
print("six-cell path: delta",dp,"D =",2**(6+dp),"| six-cell star: delta",ds,"D =",2**(6+ds))
print("== 10. Witness flips (3-studies/exchange-and-witnesses/witness-scalar/Reduction.md)")
import itertools
def Bform(m):
    return lambda x,y:sum(((x>>(2*i))&1)*((y>>(2*i+1))&1)^((x>>(2*i+1))&1)*((y>>(2*i))&1) for i in range(m))%2
def run(m):
    n=2*m; V=range(1,2**n); B=Bform(m)
    T=lambda a:tuple(x^(a if B(x,a) else 0) for x in range(2**n))
    comp=lambda f,g:tuple(f[g[x]] for x in range(2**n))
    flips={a:T(a) for a in V}
    ok_formula=True; ok_gen=True; ok_rank=True; I=tuple(range(2**n))
    for d in V:
        Fd=[a for a in V if B(d,a)]
        for v in V:
            if B(d,v): continue
            common=[a for a in Fd if B(v,a)]
            if not common: ok_gen=False; continue
            a=common[0]
            ok_formula&= B(d,a^v)==1 and comp(comp(flips[a],flips[a^v]),flips[a])==flips[v]
    # each flip minus identity has rank one; two distinct flips composed have rank two (counted as size of image of (f - id))
    def rank_minus_id(f):
        vecs={x^f[x] for x in range(2**n)}
        return {1:1,2:1,4:2,8:3}.get(len(vecs),None)
    ok_rank=all(rank_minus_id(flips[a])==1 for a in V) and all(rank_minus_id(comp(flips[a],flips[b]))==2 for a in V for b in V if a!=b) and all(comp(flips[a],flips[a])==I for a in V)
    return ok_formula, ok_gen, ok_rank
for m in (1,2,3): print("m =",m,"cells: T_v = T_a T_(a+v) T_a with a common witness, every v reached, rank 1 and 2:",run(m))
print("== 11. Transport Dichotomy and One Bit Witness (3-studies/exchange-and-witnesses/transport-cost/README.md)")
import itertools
def setup(m):
    n=2*m; V=list(range(1,2**n))
    B=lambda x,y:sum(((x>>(2*i))&1)*((y>>(2*i+1))&1)^((x>>(2*i+1))&1)*((y>>(2*i))&1) for i in range(m))%2
    T={a:{x:(x^a if B(x,a) else x) for x in V} for a in V}
    return V,B,T
def dichotomy(m):
    V,B,T=setup(m); allone=True
    for x,y in itertools.combinations(V,2):
        par={v:v for v in V}
        def f(a):
            while par[a]!=a: par[a]=par[par[a]]; a=par[a]
            return a
        par[f(x)]=f(y); changed=True
        while changed:
            changed=False
            blocks={}
            for v in V: blocks.setdefault(f(v),[]).append(v)
            for blk in blocks.values():
                for a in V:
                    imgs={f(T[a][v]) for v in blk}
                    if len(imgs)>1:
                        it=iter(imgs); r=next(it)
                        for o in it: par[f(o)]=f(r)
                        changed=True
        allone&= len({f(v) for v in V})==1
    return allone
def one_bit(m,full=True):
    V,B,T=setup(m)
    pos=[(a,b) for a in V for b in V if a<b and B(a,b)]; com=[(a,b) for a in V for b in V if a<b and not B(a,b)]
    def detects(M):
        for a,b in pos:
            if not any((T[b][T[a][x]] in M)!=(T[a][T[b][x]] in M) for x in V): return False
        return True
    def never_false(M):   # commuting pairs never give different bits
        return all((T[b][T[a][x]] in M)==(T[a][T[b][x]] in M) for a,b in com for x in V)
    construct={1<<(2*i) for i in range(m)}       # one basis direction from each coordinate pair, mutually perpendicular
    res={"positive":len(pos),"commuting":len(com),"construction works":detects(construct) and never_false(construct)}
    if full:
        res["any set of m-1 marks works"]=any(detects(set(M)) for M in itertools.combinations(V,m-1)) if m>1 else False
    return res
for m in (1,2,3): print("m =",m,"merging any pair under all turns merges everything:",dichotomy(m))
for m in (1,2): print("m =",m,one_bit(m))
print("m = 3",one_bit(3,full=False))
print("== 12. Record optimum at 20% noise and the 0.04348... switch (3-studies/exchange-and-witnesses/01a2820c-untracked-v7/record-optimum/README.md). My first switch criterion (where b changes branch) gave 1/23 and was wrong; the switch is where D(1/18) changes sign.")
from decimal import Decimal as Dm, getcontext
from math import comb
getcontext().prec=40
def law(t):
    t=Dm(t); T=[Dm(comb(8,j))*t**j*(1-t)**(8-j) for j in range(9)]; r=t/(1-t)
    D=lambda s:7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
    s=Dm(1)/18
    if D(s)<0:
        lo,hi=Dm(1)/18,Dm(1)/8
        for _ in range(140):
            mid=(lo+hi)/2
            if D(mid)<0: lo=mid
            else: hi=mid
        s=(lo+hi)/2
    c=2*r/(1+14*r); b=min(s,c)
    z=[1-7*b,Dm(1)/8,b,Dm(1)/8,(1-3*s)/5,Dm(1)/8,s,Dm(1)/8,1-7*s]
    P=sum(T[j]/z[j] for j in range(9))-1
    return P,s,b,c
P,s,b,c=law("0.2")
print("t=1/5: P =",str(P)[:18],"| P/28 =",str(P/28)[:18],"| s =",str(s)[:14],"b =",str(b)[:14])
lo,hi=Dm("0.0001"),Dm("0.2")
for _ in range(140):
    mid=(lo+hi)/2; _,s_,b_,c_=law(mid)
    if c_<s_: lo=mid
    else: hi=mid
print("switch where 2r/(1+14r) reaches s:",str((lo+hi)/2)[:16])
def D18(t):
    t=Dm(t); T=[Dm(comb(8,j))*t**j*(1-t)**(8-j) for j in range(9)]; s=Dm(1)/18
    return 7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
lo,hi=Dm("0.0001"),Dm("0.2")
sgn=D18(lo)>=0
for _ in range(140):
    mid=(lo+hi)/2
    if (D18(mid)>=0)==sgn: lo=mid
    else: hi=mid
print("where D(1/18) changes sign:",str((lo+hi)/2)[:16], "| sign below:", "nonnegative" if sgn else "negative")
print("== 13. Two-triangle continuation table (3-studies/otherness/Otherness-Actuality/Continuation.md)")
import itertools
B=lambda x,y:(((x&1)*((y>>1)&1))^(((x>>1)&1)*(y&1))^(((x>>2)&1)*((y>>3)&1))^(((x>>3)&1)*((y>>2)&1)))
V=list(range(1,16))
tris=sorted({frozenset((x,y,x^y)) for x in V for y in V if x!=y and B(x,y)},key=sorted)
mask=lambda S:sum(1<<(v-1) for v in S)
T=[mask(t) for t in tris]
def ssum(m):
    r=0
    for v in V:
        if m>>(v-1)&1: r^=v
    return r
ctx={0:{0}}
ctx[1]={0}|set(T)
ctx[2]=ctx[1]|{a|b for a in T for b in T}
reach={0}; frontier=[0]
while frontier:
    m=frontier.pop()
    for t in T:
        if m|t not in reach: reach.add(m|t); frontier.append(m|t)
row=[[ssum(m|c) for m in range(1<<15)] for c in []]
res={}
for k in (0,1,2):
    C=sorted(ctx[k])
    sig_all=len({tuple(ssum(m|c) for c in C) for m in range(1<<15)})
    sig_tri=len({tuple(ssum(m|c) for c in C) for m in reach})
    res[k]=(len(C),sig_all,sig_tri)
print("triangles",len(tris),"triangle-union supports",len(reach),"| depth: (contexts, classes on all subsets, classes on triangle unions):",res)
# two triangles meeting at x: empty vs full support, and XOR merge
x=1; ts=[t for t in tris if x in t][:2]
print("full support sums to zero:",ssum((1<<15)-1)==0,"| bits needed for 6,115 supports:",(len(reach)-1).bit_length())
print("== 14. Reset Lifetime and Directional Preparation (3-studies/whole-picture-and-reviews/recovery-export/README.md)")
import itertools
def good_counts(U,N,nmax):
    # U: dict (b,e) -> (out_bit, e'); S_n = reservoirs that give output 0 for every n-bit input sequence
    S=set(range(N)); out=[len(S)]
    for n in range(1,nmax+1):
        S={e for e in range(N) if all(U[(b,e)][0]==0 and U[(b,e)][1] in prevS for b in (0,1))} if False else S
        out.append(None)
    return out
def S_sizes(U,N,nmax):
    sizes=[N]; prev=set(range(N))
    for n in range(1,nmax+1):
        cur={e for e in range(N) if all(U[(b,e)][0]==0 and U[(b,e)][1] in prev for b in (0,1))}
        sizes.append(len(cur)); prev=cur
    return sizes
ok_bound=True; attained=True
for N in range(1,5):
    dom=[(b,e) for b in (0,1) for e in range(N)]
    best=[0]*4
    for p in itertools.permutations(dom):
        U=dict(zip(dom,p)); s=S_sizes(U,N,3)
        ok_bound&= all(s[n]<=N//2**n for n in range(4))
        best=[max(a,b) for a,b in zip(best,s)]
    attained&= best==[N//2**n for n in range(4)]
cons=True
for N in range(1,65):
    U={(b,e):divmod(2*e+b,N) for b in (0,1) for e in range(N)}
    cons&= S_sizes(U,N,8)==[N//2**n for n in range(9)]
N=512
F={(b,e):divmod(2*e+b,N) for b in (0,1) for e in range(N)}
inv={v:k for k,v in F.items()}
Bk={(q,r):inv[(q,r)] for q in (0,1) for r in range(N)}   # backward device: input q, reservoir r -> (b, e)
def sets(U,nmax):
    out=[set(range(N))]
    for n in range(1,nmax+1):
        out.append({e for e in range(N) if all(U[(b,e)][0]==0 and U[(b,e)][1] in out[-1] for b in (0,1))})
    return out
SF=sets(F,11); SB=sets(Bk,11)
dirn=[(len(SF[n]),len(SB[n]),len(SF[n]&SB[n])) for n in range(12)]
want=[(2**(9-n) if n<=9 else 0,)*2+(2**max(9-2*n,0) if n<=9 else 0,) for n in range(12)]
print("bound |S_n| <= floor(N/2^n) for every permutation, N=1..4:",ok_bound,"| maximum attained:",attained,"| construction sharp for N=1..64, n<=8:",cons)
print("N=512 forward, backward, both:",dirn[:11])
print("matches 2^(9-n), 2^(9-n), 2^max(9-2n,0) for n<=9 and 0 beyond:",dirn==want)
print("== 15. Five entropy readings (3-studies/exchange-and-witnesses/Obelisk-Reverse-Entropy/minimum-recovery/reverse/README.md, section 1)")
import itertools, random
from fractions import Fraction as F
from math import log2
refs={'e1':(1,0,0),'e2':(0,1,0),'e3':(0,0,1),'n':(F(1,3),F(2,3),F(2,3)),'s':(F(2,3),F(1,3),F(-2,3))}
det=lambda a,b,c:a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
dets=[det(*(refs[k] for k in t)) for t in itertools.combinations(refs,3)]
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
h2=lambda p:0 if p in (0,1) else -p*log2(p)-(1-p)*log2(1-p)
R=lambda v,w:h2((1-float(dot(v,w))/3)/2)
v=(F(2,3),F(-1,3),F(2,3)); w=(F(2,3),F(-1,3),F(-2,3))
first4=[abs(dot(v,refs[k]))==abs(dot(w,refs[k])) for k in ('e1','e2','e3','n')]
fifth=(dot(v,refs['s']),dot(w,refs['s']))
# exhaustive-ish: random rational v,w in the ball with identical five readings must be w = ±v (check via the spanning argument on random pairs constructed to agree on many)
random.seed(1); bad=0
for _ in range(20000):
    v=tuple(F(random.randint(-6,6),12) for _ in range(3)); 
    if dot(v,v)>1: continue
    # candidates w: reflect signs of projections; solve w from any 3 references with chosen signs
    keys=list(refs)
    for signs in itertools.product((1,-1),repeat=3):
        t=keys[:3]; # w_j = ± v_j on axes
        w=tuple(sg*x for sg,x in zip(signs,v))
        if all(abs(dot(v,refs[k]))==abs(dot(w,refs[k])) for k in keys) and w!=v and w!=tuple(-x for x in v): bad+=1
# minimality: for any four references, two pairs -> a perpendicular to first pair, b to second; eps(a+b), eps(a-b) agree on all four, not equal or opposite
cross=lambda a,b:(a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
min_ok=True
for four in itertools.combinations(refs,4):
    p,q=[refs[k] for k in four[:2]],[refs[k] for k in four[2:]]
    a,b=cross(*p),cross(*q)
    x=tuple(ai+bi for ai,bi in zip(a,b)); y=tuple(ai-bi for ai,bi in zip(a,b))
    same=all(abs(dot(x,refs[k]))==abs(dot(y,refs[k])) for k in four)
    distinct=x!=y and x!=tuple(-c for c in y)
    min_ok&= same and distinct
print("all 10 triples of the five references span (nonzero determinants):",all(d!=0 for d in dets))
print("example (2,-1,±2)/3 agrees on the first four:",all(first4),"fifth projections:",fifth,"(source: -1/9 and 7/9)")
print("sign-flip candidates agreeing on all five but not ±v:",bad,"| every 4-reference subset has a two-pair counterexample:",min_ok)
print("== 16. Two four-bit experiments, relation (1) (3-studies/exchange-and-witnesses/composition-01a2915b/Join.md, sections 3 and 4)")
import itertools
P=lambda X:sum(X)%2
S=[(A,B) for A in itertools.product((0,1),repeat=4) for B in itertools.product((0,1),repeat=4) if (A[0]+A[2]+B[0]+B[1])%2==P(A)*P(B)]
flat=[A+B for A,B in S]
dele=[len({f[:i]+f[i+1:] for f in flat}) for i in range(8)]
def adaptive(A,B):
    reads=list(A)+[B[0],B[2]]
    if P(A)==0: b3=B[3]; b1=(A[0]+A[2]+B[0])%2; return (A,(B[0],b1,B[2],b3)),7
    else: b1=B[1]; b3=None
    # P(A)=1: (1) gives A0+A2+B0+B1 = P(B) = B0+B1+B2+B3, so B3 = A0+A2+B2
    b3=(A[0]+A[2]+B[2])%2; return (A,(B[0],b1,B[2],b3)),7
ad_ok=all(adaptive(A,B)[0]==(A,B) for A,B in S)
print("attainable panels:",len(S),"| answers left after deleting each position:",dele,"| adaptive 7-answer protocol recovers every panel:",ad_ok)
print("== 17. Returns after a record (3-studies/whole-picture-and-reviews/session-boundary-01a2820c/Return.md)")
import itertools, numpy as np
from fractions import Fraction as F
from math import sqrt, sin, pi
perms=[(0,1,2),(1,0,2),(2,1,0),(0,2,1),(1,2,0),(2,0,1)]     # identity, three transpositions, two three-cycles
def sign(p):
    s=1
    for i in range(3):
        for j in range(i+1,3):
            if p[i]>p[j]: s=-s
    return s
v=[F(sign(p),6) for p in perms]
D=[F(1),0,0,0,0,0]
psi=[D[i]-2*v[i] for i in range(6)]
w=[x*x for x in psi]
inv=lambda p:tuple(sorted(range(3),key=lambda k:p[k]))
parts={'constant':[list(range(6))],'changed?':[[0],[1,2,3,4,5]],
       'up to exchange':[[0],[1],[2],[3],[4,5]],'full':[[i] for i in range(6)]}
ret={k:sum(sum(w[i] for i in P)**2 for P in Ps) for k,Ps in parts.items()}
fixed=[i for i,p in enumerate(perms) if inv(p)==p]
print("psi =",[str(x) for x in psi],"weights",[str(x) for x in w],"| exchange fixes",fixed)
print("returns:",{k:str(r) for k,r in ret.items()})
# two-branch formula: U = I + (z-1)|u><u|, u = normalized signed sum over all N permutations of s depths
ok=True
for s in (2,3,4):
    P=list(itertools.permutations(range(s))); N=len(P)
    sg=np.array([1 if sum(1 for i in range(s) for j in range(i+1,s) if p[i]>p[j])%2==0 else -1 for p in P],float)
    u=sg/np.linalg.norm(sg); Dv=np.zeros(N); Dv[P.index(tuple(range(s)))]=1
    for phi in np.linspace(0.1,3.1,7):
        z=np.exp(1j*phi); U=np.eye(N)+(z-1)*np.outer(u,u); ps=U@Dv
        p_off=1-abs(ps[P.index(tuple(range(s)))])**2
        ok&= abs(p_off-4*(N-1)*sin(phi/2)**2/N**2)<1e-12
eps=F(1,50); A=2*sqrt(eps*(1-eps)); R=1-2*0.25*(1-A)
print("p = 4(N-1)sin^2(phi/2)/N^2 for N = 2, 6, 24:",ok,"| balanced split, crossover 1/50: echo",R,"(source 16/25 =",16/25,")")
print("== 18. Closure against inputs: 27 and 3 (3-studies/exchange-and-witnesses/encounter-to-closure-dec18/Bridge.md)")
import itertools
F=lambda x,y:((2*x-y)%3,x)
def act(word,t):
    t=list(t)
    for c in word:
        i=0 if c=='l' else 1
        t[i],t[i+1]=F(t[i],t[i+1])
    return tuple(t)
seed=(0,0,1)                                   # (a,a,b)
after=act('lrr',seed); tri=len(set(after))==3
# the six candidate two-place laws on distinct active inputs; only (z,x) completes the triangle from (a,a,b) via l r r
def law(k):
    def f(x,y):
        if x==y: return (x,y)
        z=3-x-y
        return [(x,y),(y,x),(x,z),(z,y),(y,z),(z,x)][k]
    return f
def act_law(f,word,t):
    t=list(t)
    for c in word:
        i=0 if c=='l' else 1
        t[i],t[i+1]=f(t[i],t[i+1])
    return tuple(t)
completing=[k for k in range(6) if len(set(act_law(law(k),'lrr',seed)))==3]
# matrices on (u,v) row vectors, u=x-y, v=y-z
def mat(word):
    cols=[]
    for e in ((1,0),(0,1)):
        # pick a triple with k=0: x=k+v, y=k-u+v, z=k-u
        u,v=e; t=(v%3,(-u+v)%3,(-u)%3); s=act(word,t)
        cols.append(((s[0]-s[1])%3,(s[1]-s[2])%3))
    return tuple(cols)                          # rows: image of e1, e2 (row-vector convention)
mul=lambda A,B:tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2))%3 for j in range(2)) for i in range(2))
I=((1,0),(0,1)); mI=((2,0),(0,2))
Ml,Mr=mat('l'),mat('r')
G={I}; fr=[I]
while fr:
    g=fr.pop()
    for h in (Ml,Mr):
        n=mul(g,h)
        if n not in G: G.add(n); fr.append(n)
MP,MQ,MPQ=mat('lrr'),mat('rrl'),mat('lrrrrl')
Qgrp={I,mI,MP,mul(MP,mI),MQ,mul(MQ,mI),MPQ,mul(MPQ,mI)}
closed=all(mul(a,b) in Qgrp for a in Qgrp for b in Qgrp)
sq=all(mul(M,M)==mI for M in (MP,MQ,MPQ)); anti=mat('rrllrr')==mul(MPQ,mI)
# closing colorings: fixed points of the word on all 27 triples
words={'identity':'','P':'lrr','Q':'rrl','PQ':'lrrrrl','PP':'lrrlrr','QP':'rrllrr','PPP':'lrr'*3,'QQQ':'rrl'*3}
C={k:sum(act(w,t)==t for t in itertools.product(range(3),repeat=3)) for k,w in words.items()}
print("seed (a,a,b) after l r r is a triangle:",tri,"| completing laws among six:",completing,"(index 5 = (z,x), F)")
print("M_l",Ml,"M_r",Mr,"| (lr)^3 = -I:",mat('lr'*3)==mI,"lrl = rlr:",mat('lrl')==mat('rlr'),"| group order",len(G))
print("M_P",MP,"M_Q",MQ,"M_PQ",MPQ,"| squares -I:",sq,"QP = -PQ:",anti,"| quaternion subgroup of 8 closed:",closed and len(Qgrp)==8)
print("closing colorings C(w):",C)
print("== 19. Neutral records (3-studies/memory-and-records/neutral-records/README.md)")
import itertools, numpy as np
cls_ok=all(len({tuple(s[i]^s[0] for i in range(1,n)) for s in itertools.product((0,1),repeat=n)})==2**(n-1) and
           all((tuple(s[i]^s[0] for i in range(1,n))==tuple(t[i]^t[0] for i in range(1,n)))==(s==t or s==tuple(1-x for x in t))
               for s in itertools.product((0,1),repeat=n) for t in itertools.product((0,1),repeat=n)) for n in range(1,7))
Pm={'I':np.eye(2),'X':np.array([[0,1],[1,0]]),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1])}
def kron(ws):
    M=np.eye(1)
    for w in ws: M=np.kron(M,Pm[w])
    return M
ok=True
for n in (1,2,3):
    C=kron('X'*n)
    for w in itertools.product('IXYZ',repeat=n):
        W=kron(w); inv=np.allclose(C@W@C,W)
        ok&= inv==(sum(c in 'YZ' for c in w)%2==0)
Xex=(np.kron(Pm['X'],Pm['X'])+np.kron(Pm['Y'],Pm['Y'])).real/2
A=np.array([0,1,0,0.]); B=np.array([0,0,1,0.])
ex_ok=np.allclose(Xex,np.outer(A,B)+np.outer(B,A)) and np.allclose(Xex@(A+B),A+B) and np.allclose(Xex@(A-B),-(A-B))
print("route strings: comparisons identify exactly s and its complement, 2^(n-1) classes, n=1..6:",cls_ok)
print("Pauli word survives conjugation by X^n iff #Y+#Z is even, n=1..3:",ok,"| exchange observable has eigenvalues +1, -1 on (A±B):",ex_ok)
print("== 20. Tetrahedron Theorem counts and the 15-bit record (3-studies/exchange-and-witnesses/beta-relations/README.md). Checks the rule against its own counts, not beta itself.")
import itertools, math
groups={'A':[1,7,24],'B':[2,22],'C':[3],'D':[4],'E':[5,20,21],'F':[6,18],'G':[8],'H':[9],'I':[23],'J':[26]}
required=[10,11,13,15,16,17,19,25]; free=[12,14]
assert sorted(sum(groups.values(),[])+required+free)==list(range(1,27))
L='ABCDEFGHIJ'
def expensive(on):
    o=lambda *g:all(x in on for x in g)
    if o('B','E') or o('C','G') or o('A','G','H'): return True
    BC_EG=o('B','C') or o('E','G')
    coral=o('A','B') or (o('H') and BC_EG); blue=BC_EG or (o('H') and o('A','B')); gold=o('A','G')
    if coral and (o('D','J') or o('F','I')): return True
    if blue and (o('D','F') or o('I','J')): return True
    if gold and (o('D','I') or o('F','J')): return True
    return False
pats=[frozenset(c) for k in range(11) for c in itertools.combinations(L,k)]
e={p:expensive(p) for p in pats}
assert all(e[p] <= e[q] for p in pats for q in pats if p<=q), "not monotone"
count=sum(math.prod((2**len(groups[g])-1) if g in p else 1 for g in L) for p in pats if e[p])*4
minimal=[p for p in pats if e[p] and not any(e[p-{g}] for g in p)]
sizes={}
for p in minimal:
    n=math.prod(len(groups[g]) for g in p); sizes[8+len(p)]=sizes.get(8+len(p),0)+n
# future-addition classes on group patterns
fut={p:tuple(e[p|q] for q in pats) for p in pats}
m=len(set(fut.values()))
print("selections needing 16:",count,"(source 219,012) | minimal group patterns:",len(minimal),"(17) | minimal selections by size:",dict(sorted(sizes.items())),"total",sum(sizes.values()),"(85: 7, 3, 42, 33)")
print("future classes on groups:",m,"| with the 8 required lines: 256 x",m,"=",256*m,"states ->",math.ceil(math.log2(256*m)),"bits (source 15)")
print("== 21. Inevitability: the Boolean gadget and B_n = (3^n+3)/6 (3-studies/otherness/inevitability/boundary.md). The full realization of every table is not checked.")
import itertools
pal=(0,1,2)
surv=sorted({(x,y) for x in range(3) for y in range(3) if y!=2
             for n1 in range(3) for n2 in range(3) if n1 not in (x,y,2) and n2 not in (x,y,1)})
perms=list(itertools.permutations(range(3)))
def orbits(n): return len({min(tuple(p[c] for c in t) for p in perms) for t in itertools.product(range(3),repeat=n)})
ok=all(orbits(n)==(3**n+3)//6 for n in range(1,8))
print("gadget survivors (x,y):",surv,"(source (0,0),(1,1),(2,1)) | orbits = (3^n+3)/6 for n=1..7:",ok,"| n=10:",(3**10+3)//6)
print("== 22. Four-Name Theorem (3-studies/exchange-and-witnesses/witness-composition/REPORT.md)")
import itertools
def rankF2(rows):
    rows=list(rows); r=0
    for bit in range(len(rows)):
        piv=next((i for i in range(r,len(rows)) if rows[i]>>bit&1),None)
        if piv is None: continue
        rows[r],rows[piv]=rows[piv],rows[r]
        for i in range(len(rows)):
            if i!=r and rows[i]>>bit&1: rows[i]^=rows[r]
        r+=1
    return r
ok=True; cases=0
for n in range(2,7):
    E=list(itertools.combinations(range(n),2))
    for m in range(1,2**len(E)):
        D=[[0]*n for _ in range(n)]
        for i,(a,b) in enumerate(E):
            if m>>i&1: D[a][b]=D[b][a]=1
        rk=rankF2([sum(D[i][j]<<j for j in range(n)) for i in range(n)])
        for d,p in E:
            if not D[d][p]: continue
            cases+=1
            others=[x for x in range(n) if x not in (d,p)]
            test=any((D[x][y]^(D[x][d]&D[p][y])^(D[x][p]&D[d][y]))==1 for x in others for y in others if x!=y)
            ok&= (rk>=4)==test
kb=all(rankF2([sum((1 if (i<a)!=(j<a) else 0)<<j for j in range(a+b)) for i in range(a+b)])==2 for a in range(1,6) for b in range(1,6))
print("Four-Name test agrees with rank >= 4 on",cases,"(graph, positive edge) cases up to 6 names:",ok,"| complete bipartite graphs have rank 2:",kb)
print("== 23. Clock-free recovery: Single Orbit Theorem (3-studies/exchange-and-witnesses/clock-free/README.md, Grid.md)")
import itertools, random, collections
n=33; M=3**n-1; D=M//2; j0=(D+1)//2
starts=[(j0*pow(9,k,D))%D for k in range(n)]
rows=[[(18*((pow(3,t,D)*j)%D))//D for t in range(n)] for j in starts]
def identifies(S):
    return len({tuple(r[t] for t in S) for r in rows})==len(rows)
crit=lambda S:len(set(S)|{(t+1)%n for t in S})>=32
fail=[]; agree=True
for tri in itertools.combinations(range(n),3):
    S=[t for t in range(n) if t not in tri]
    idf=identifies(S); agree&= idf==crit(S)
    if not idf: fail.append(tri)
pairs=collections.Counter(p for tr in fail for p in itertools.combinations(tr,2))
edges=[p for p,c in pairs.items() if c>=2]
adj=collections.defaultdict(set)
for a,b in edges: adj[a].add(b); adj[b].add(a)
cycle=len(edges)==n and all(len(adj[v])==2 for v in range(n))
seen={0}; st=[0]
while st:
    x=st.pop()
    for y in adj[x]:
        if y not in seen: seen.add(y); st.append(y)
cycle&= len(seen)==n
random.seed(4); rand_ok=True
for _ in range(3000):
    S=[t for t in range(n) if random.random()<random.choice([.5,.8,.9,.95])]
    rand_ok&= identifies(S)==crit(S)
print("starts distinct:",len(set(starts))==n,"| failing triples:",len(fail),"of",len(list(itertools.combinations(range(n),3))),"| criterion agrees on all triples:",agree,"| on 3,000 random subsets:",rand_ok)
print("graph of pairs in two failing triples is one cycle through all 33 tests:",cycle,"| neighbours of test 0:",sorted(adj[0]))
print("== 24. Five-vertex minimum on K5 and the 18-slot union (3-studies/exchange-and-witnesses/anonymous-continuation/obelisk-paley-reduction/REPORT.md; 3-studies/computation/hc4-obl-compose/README.md)")
import itertools
# five-vertex minimum on K5
F=lambda x,y:(3*(x+y))%5
contacts=[(x,y) for x in range(5) for y in range(5) if x!=y]
maps=[(x,y) for x,y in contacts]
def aff(x,y): return lambda t:(x+(y-x)*t)%5
pres=all(F(m(a),m(b))==m(F(a,b)) for x,y in maps for m in [aff(x,y)] for a,b in contacts)
reach={(aff(x,y)(0),aff(x,y)(1)) for x,y in maps}==set(contacts)
shared=all(F(x,y) not in (x,y) for x,y in contacts)
cyc=[1]; 
for _ in range(4): cyc.append(F(0,cyc[-1]))
s5=all(F(p[a],p[b])==p[F(a,b)] for p in itertools.permutations(range(5)) for a,b in contacts)
print("K5 rule preserved by all 20 affine maps:",pres,"which reach every contact:",reach,"| answer is a third vertex:",shared,"| pivot-0 cycle:",cyc,"| preserved by all of S5:",s5)
# why 18
Q=lambda u:(u[0]&u[1])^(u[2]&u[3])^(u[4]&u[5])
dot=lambda a,u:sum(((a>>k)&1)&u[k] for k in range(6))%2
us=list(itertools.product((0,1),repeat=6))
f=lambda a:tuple(Q(u)^dot(a,u) for u in us)
idx={f(a):a for a in range(64)}
def turn(i):
    j=i^1
    return lambda u:tuple(u[k]^(u[j] if k==i else 0) for k in range(6))
upd_ok=True
for i in range(6):
    T=turn(i); j=i^1
    for a in range(64):
        g=tuple(Q(T(u))^dot(a,T(u)) for u in us)
        a2=a^((1^((a>>i)&1))<<j)
        upd_ok&= idx.get(g)==a2
# orbits: per 2-bit block, 11 fixed, {00,01,10} one orbit
blocks=lambda a:[(a>>(2*b))&3 for b in range(3)]
orbit_of=lambda a:tuple(int(x==3) for x in blocks(a))
orbits={}
for a in range(64): orbits.setdefault(orbit_of(a),[]).append(a)
best=None; sizes=[]
for k in range(0,9):
    for U in itertools.combinations(sorted(orbits),k):
        S=[a for o in U for a in orbits[o]]
        cov={a^b for a in S for b in S if a!=b}
        if cov>=set(range(1,64)):
            sizes.append(len(S))
            if best is None or len(S)<len(best[0]): best=(S,U)
chosen=[o for o in best[1]]
print("slot update a -> a + (1+a_i) e_j derived from the turn:",upd_ok,"| orbits:",len(orbits),"| smallest covering union:",len(best[0]),"orbits used (block==11 flags):",chosen)
src=[a for o in [(1,0,0),(0,1,0)] for a in orbits[o]]
src_ok={a^b for a in src for b in src if a!=b}>=set(range(1,64))
mins=[U for k in range(9) for U in itertools.combinations(sorted(orbits),k) if sum(len(orbits[o]) for o in U)==18 and {a^b for a in [x for o in U for x in orbits[o]] for b in [x for o in U for x in orbits[o]] if a!=b}>=set(range(1,64))]
print("the source's union (one of the first two blocks 11, third not):",len(src),"slots, covers:",src_ok,"| all 18-slot covering unions:",mins)
print("== 25. Recurring History Theorem, lower bound (3-studies/memory-and-records/standing-3e80/Proof.md). Attainment of 270 and 296 not checked.")
n=8
def Dmul(x):   # path adjacency on anchors A..H (bit 0 = A)
    y=0
    for i in range(n):
        s=0
        for j in (i-1,i+1):
            if 0<=j<n: s^=(x>>j)&1
        y|=s<<i
    return y
dot=lambda a,b:bin(a&b).count('1')%2
B=lambda a,x:dot(a,Dmul(x))
inv=len({Dmul(x) for x in range(256)})==256
z=lambda x:(x^(x<<1))&0x1FF
form_ok=all(B(a,x)==dot(z(a),z(x)) for a in range(256) for x in range(256))
Q=lambda x:(bin(z(x)).count('1')//2)%2
par=lambda x:bin(x).count('1')%2
sol=[v for v in range(256) if Dmul(v)==255]
c=lambda x:Q(x)^par(x)
c_ok=all(c(x)==Q(x^102) for x in range(256))
axes=[1<<i for i in range(n)]+[1|(1<<7)]
axes_ok=all(c(a)==0 for a in axes)
flip_ok=all(c(x^a)==c(x)^1 for x in range(1,256) for a in axes if B(a,x))
zero=sum(1 for x in range(1,256) if c(x)==0); one=255-zero
R=lambda x:int(format(x,'08b')[::-1],2)
fixed=[x for x in range(1,256) if R(x)==x]; fixed0=sum(1 for x in fixed if c(x)==0)
print("D invertible:",inv,"| path form = z(a).z(x):",form_ok,"| Dv = all ones only for v =",sol,"(102 = B+C+F+G:",102==0b01100110,") Q(102) =",Q(102))
print("c(x) = Q(x+102):",c_ok,"| c(a)=0 on all nine axes:",axes_ok,"| every active turn flips c:",flip_ok)
print("nonzero colour zero / one:",zero,one,"-> walk length >=",2*zero,"| reversal-fixed nonzero profiles:",len(fixed),"of colour zero:",fixed0,"| folded counts:",(zero+fixed0)//2,(one+len(fixed)-fixed0)//2)
print("== 26. One active triple: 4,096 tables, eight survive the repeated-outer-letter checks (3-studies/whole-picture-and-reviews/weave-second-01a28a52/Synthesis.md, section 2)")
import itertools
ch=['A','B','C']; third=lambda X,Y:[c for c in ch if c not in (X,Y)][0]
els=[(s,X) for X in ch for s in (1,-1)]
pairs=[(x,y) for x in els for y in els if x[1]!=y[1]]
base=sorted({tuple(sorted([x,y])) for x,y in pairs})
assert len(pairs)==24 and len(base)==12
good=0; tables=0
for bits in itertools.product((1,-1),repeat=12):
    tab={}
    for (x,y),b in zip(base,bits):
        Z=third(x[1],y[1]); tab[(x,y)]=(b,Z); tab[(y,x)]=(-b,Z)
    tables+=1
    ok=True
    for x in els:
        for y in els:
            if x[1]==y[1]: continue
            left=tab[(tab[(x,y)],x)]; right=tab[(x,tab[(y,x)])]
            if left!=right: ok=False; break
        if not ok: break
    good+=ok
print("tables satisfying the order condition:",tables,"| satisfying every repeated-outer-letter check (xy)x = x(yx):",good,"(source: 4,096 and 8)")
print("== 27. Recurring History Theorem, attainment: a 270-step walk found by my search (standing_walk270.txt), checked here independently")
import os
_p=os.path.join(os.path.dirname(os.path.abspath(__file__)),'standing_walk270.txt')
walk=[int(v) for v in open(_p).read().split()]
def _D(x):
    y=0
    for i in range(8):
        s=0
        for j in (i-1,i+1):
            if 0<=j<8: s^=(x>>j)&1
        y|=s<<i
    return y
_axes=[1<<i for i in range(8)]+[1|(1<<7)]
_B=lambda a,x:bin(a&_D(x)).count('1')%2
steps_ok=all(any(walk[(k+1)%len(walk)]==walk[k]^a and _B(a,walk[k]) for a in _axes) for k in range(len(walk)))
print("length",len(walk),"| distinct profiles",len(set(walk)),"| all nonzero:",0 not in walk,"| every step (closing step included) is an active turn on the nine axes:",steps_ok,"| repeat visits:",len(walk)-len(set(walk)))
print("== 28. HC4 Walsh readings: 952 columns, two six-sets, seven in the restricted family, 268 balanced, cost tables (3-studies/computation/hc4-native-repair/README.md; H from hc4-residual-audit/README.md). Several minutes: runs only with --full.")
if "--full" in sys.argv:
    import itertools, collections
    N=12; mons=[785,2145,674,1290,1108,2188]
    H=[sum(1 for m in mons if (x&m)==m)%2 for x in range(1<<N)]
    W=[(-1)**h for h in H]
    h=1
    while h<(1<<N):                                   # unnormalized Walsh-Hadamard transform
        for i in range(0,1<<N,2*h):
            for j in range(i,i+h): W[j],W[j+h]=W[j]+W[j+h],W[j]-W[j+h]
        h*=2
    gens=[516,144,9,2304,66,1056]
    S=[0]*64
    for u in range(64):
        s=0
        for k in range(6):
            if u>>k&1: s^=gens[k]
        S[u]=s
    col=lambda t:tuple(((W[t^S[u]]-W[t])//64)%2 for u in range(64))
    assert all((W[t^S[u]]-W[t])%64==0 for t in range(1<<N) for u in range(64))
    cols={t:col(t) for t in range(1<<N)}
    distinct=set(cols.values())
    def anf(f):
        a=list(f)
        for k in range(6):
            for u in range(64):
                if u>>k&1: a[u]^=a[u^(1<<k)]
        return a
    def deg(f):
        a=anf(f); return max([bin(u).count('1') for u in range(64) if a[u]] or [0])
    degs=collections.Counter(deg(f) for f in distinct)
    def separates(T): return len({tuple(cols[t][u] for t in T) for u in range(64)})==64
    first=[19,26,37,44,81,103]; second=[23,30,85,135,1079,308]
    # restricted family: column at 0 XOR a linear form a.u  (as functions of u)
    lin=lambda a:tuple(bin(a&u).count('1')%2 for u in range(64))
    c0=cols[0]
    fam=[tuple(c0[u]^lin(a)[u] for u in range(64)) for a in range(64)]
    fam_in=sum(1 for f in fam if f in distinct)
    fam_w=sorted({sum(f) for f in fam})
    def min_from(F):
        for k in range(1,8):
            for T in itertools.combinations(F,k):
                if len({tuple(f[u] for f in T) for u in range(64)})==64: return k
    fam_none_balanced=all(sum(f)!=32 for f in fam)
    seven=[c0]+[fam[1<<k] for k in range(6)]
    fam_min=('7' if fam_none_balanced and len({tuple(f[u] for f in seven) for u in range(64)})==64 else '?')
    bal=[f for f in distinct if sum(f)==32]
    def quad(f):
        a=anf(f); return tuple(a[u] if bin(u).count('1')==2 else 0 for u in range(64))
    grp=collections.Counter(quad(f) for f in bal)
    def span_dim(fs):
        basis=[]
        for f in fs:
            v=int(''.join(map(str,f)),2)
            for b in basis: v=min(v,v^b)
            if v: basis.append(v)
        return len(basis)
    grp_members=collections.defaultdict(list)
    for f in bal: grp_members[quad(f)].append(f)
    maxdim=max(span_dim(m) for m in grp_members.values())
    def all_xor_balanced(T):
        for k in range(1,7):
            for sub in itertools.combinations(T,k):
                if sum(sum(cols[t][u] for t in sub)%2 for u in range(64))!=32: return False
        return True
    def cost_table(T):
        tab=collections.Counter()
        for a in range(1,64):
            tgt=lin(a)
            for k in range(1,7):
                if any(all(len({tgt[u] for u in range(64) if tuple(cols[t][u] for t in sub)==key})==1 for key in {tuple(cols[t][u] for t in sub) for u in range(64)}) for sub in itertools.combinations(T,k)):
                    tab[k]+=1; break
        return dict(sorted(tab.items()))
    print("distinct columns:",len(distinct),"(952) | degree distribution:",dict(degs))
    print("first six separate all 64:",separates(first),"| second six separate:",separates(second),"every nonempty XOR of the second six balanced:",all_xor_balanced(second))
    print("restricted family: in catalog",fam_in,"of 64, weights",fam_w,"(28 or 36), minimum readings",fam_min,"(7)")
    print("balanced columns:",len(bal),"(268) | quadratic groups by size:",sorted(collections.Counter(grp.values()).items()),"(16 of 16, 3 of 4) | max span dimension in a group:",maxdim,"(<= 5)")
    print("cost table first set:",cost_table(first),"(6, 0, 9, 0, 48) | second set:",cost_table(second),"(10, 0, 9, 24, 20)")
else: print("skipped (use --full); recorded output at the end of the log")
print("== 29. HC4 residual audit: modulus-64 blindness, 64 passing residuals, DC residues, rank 78, the d_T formula (3-studies/computation/hc4-residual-audit/README.md). Runs only with --full.")
if "--full" in sys.argv:
    import itertools, random
    N=12; ALL=(1<<N)-1; mons=[785,2145,674,1290,1108,2188]
    def wht(f):
        W=[(-1)**b for b in f]; h=1
        while h<(1<<N):
            for i in range(0,1<<N,2*h):
                for j in range(i,i+h): W[j],W[j+h]=W[j]+W[j+h],W[j]-W[j+h]
            h*=2
        return W
    H=[sum(1 for m in mons if (x&m)==m)%2 for x in range(1<<N)]
    WH=wht(H)
    lin=lambda s,x:bin(s&x).count('1')%2
    # (a) modulus 64: affine residuals a.x + c passing at all frequencies
    passing=[(s,c) for s in range(1<<N) for c in (0,1) if all((WH[t^s]*(-1)**c-WH[t])%64==0 for t in range(1<<N))]
    gens=[516,144,9,2304,66,1056]
    span={0}
    for g in gens: span|={x^g for x in span}
    a_ok=len(passing)==64 and {s for s,c in passing}==span and all(c==0 for s,c in passing)
    mask9_mod128=any((WH[t^9]-WH[t])%128 for t in range(1<<N))
    # (b) DC values
    dc=(WH[0],WH[0]%128,(-WH[0])%128)
    # (c) the pair-union matrix: unknowns U = quadratic (66) and linear (12) masks; rows T = 3-element frequency masks
    U=[1<<i|1<<j for i,j in itertools.combinations(range(N),2)]+[1<<i for i in range(N)]
    pairs=list(itertools.combinations(mons,2))
    Ts=[1<<a|1<<b|1<<c for a,b,c in itertools.combinations(range(N),3)]
    M=[[sum(1 for A,B in pairs if (T|u|A|B)==ALL)%2 for u in U] for T in Ts]
    def rank(rows):
        rows=[int(''.join(map(str,r)),2) for r in rows]; basis=[]
        for v in rows:
            for b in basis: v=min(v,v^b)
            if v: basis.append(v)
        return len(basis)
    rk=rank(M)
    # (d) the formula against direct Walsh sums, random degree-<=2 residuals
    random.seed(9); form_ok=True
    for _ in range(25):
        qc={u:random.randint(0,1) for u in U}
        q=[sum(qc[u] for u in U if (x&u)==u)%2 for x in range(1<<N)]
        Wf=wht([H[x]^q[x] for x in range(1<<N)])
        for T,row in zip(random.sample(Ts,40),[None]*40):
            idxT=Ts.index(T)
            subs=[u for u in range(1<<N) if (u&T)==u]
            dT=sum((Wf[u]-WH[u])*(-1)**(3-bin(u).count('1')) for u in subs)
            form_ok&= dT%64==0 and (dT//64)%2==sum(qc[u]*M[idxT][k] for k,u in enumerate(U))%2
    print("modulus 64: passing affine residuals",len(passing),"= span of the six masks, no complements:",a_ok,"| mask 9 visible mod 128:",mask9_mod128)
    print("W_H(0), residue, complement residue:",dc,"(2160, 112, 16)")
    print("unknowns",len(U),"(78) | rank of the pair-union matrix over all 220 triples:",rk,"| d_T/64 formula matches direct Walsh sums (25 residuals x 40 triples):",form_ok)
else: print("skipped (use --full); recorded output at the end of the log")
print("== 30. Recurring History Theorem, reversal bound: the three branches and the J layers (3-studies/memory-and-records/standing-3e80/Proof.md)")
import os as _os, sys as _sys; _sys.path.insert(0,_os.path.dirname(_os.path.abspath(__file__))); from standing_defs import *
nbr={x:[x^a for a in axes if B(a,x)] for x in range(1,256)}
orb=lambda x:min(x,R(x))
def onbrs(o):
    return {orb(y) for x in (o,R(o)) for y in nbr[x]}-{o}
def boundary(branch):
    out=set()
    for o in branch: out|=onbrs(o)
    return out-set(branch)
rows=[(127,[255]),(157,[189]),(149,[173,165])]
res=[(rep,br,sorted(boundary([orb(b) for b in br])),[c(orb(b)) for b in br],c(rep)) for rep,br in rows]
w=lambda x:bin(z(x)).count('1')
anch_ok=all(w(x^a)==w(x) for x in range(1,256) for a in axes[:8] if B(a,x))
J=axes[8]; J_ok=all(abs(w(x^J)-w(x))==2 for x in range(1,256) if B(J,x))
Rw=all(w(R(x))==w(x) for x in range(256))
print("branches (required repeat, branch, boundary orbits, branch colours, repeat colour):",res)
print("ordinary anchors preserve w:",anch_ok,"| active J changes w by exactly 2:",J_ok,"| reversal preserves w:",Rw,"| weight layers:",sorted({w(x) for x in range(1,256)}))
print("== 31. Arrival Bit Theorem: the bit flips under reversal on every legal arrival (3-studies/memory-and-records/standing-3e80/Proof.md)")
import os as _os, sys as _sys; _sys.path.insert(0,_os.path.dirname(_os.path.abspath(__file__))); from standing_defs import *
bit=lambda v,i:(v>>i)&1          # A=bit0 ... H=bit7
b=lambda x,a:bit(a,2)^bit(a,4)^bit(a,6)^(bit(a,0)&bit(x,1))
arr=[(p,p^a,a) for p in range(1,256) for a in axes if B(a,p)]
flip=all(b(R(x),R(a))==1-b(x,a) for p,x,a in arr)
legal_R=all(R(a) in axes for a in axes)
print("legal arrivals:",len(arr),"| reversal maps axes to axes:",legal_R,"| b(Rx,Ra) = 1 - b(x,a) on every legal arrival:",flip)
print("== 32. The projector built from crossings, and chain invariants (3-studies/exchange-and-witnesses/typing-01a290db/Report.md, section 2)")
# digits 0,1,2,3 = is, neither, is not, both; mark p = 1 XOR (d mod 2), sign s = floor(d/2); rails (p+s, s); addition is XOR of rails
def ps(d): return (1^(d%2), d//2)
def from_ps(p,s): return next(d for d in range(4) if ps(d)==(p,s))
def rails(d): p,s=ps(d); return ((p+s)%2, s)
def from_rails(r): return next(d for d in range(4) if rails(d)==r)
def dadd(a,b): ra,rb=rails(a),rails(b); return from_rails((ra[0]^rb[0], ra[1]^rb[1]))
def braid(v,i):            # adjacent crossing at positions i,i+1: (x,y) -> (2x-y, x) mod 4
    v=list(v); x,y=v[i],v[i+1]; v[i],v[i+1]=(2*x-y)%4,x; return tuple(v)
def g_of(v):              # crossings 12, 23, ... from left to right
    for i in range(len(v)-1): v=braid(v,i)
    return v
def power(f,v,k):
    for _ in range(k): v=f(v)
    return v
T3=list(itertools.product(range(4),repeat=3))
P={v:power(g_of,v,3) for v in T3}
inv_P=all(P[P[v]]==v for v in T3); P_not_I=any(P[v]!=v for v in T3)
h3=all(power(g_of,v,6)==v for v in T3)
def Pi(v):
    a,b,c=v,power(g_of,v,2),power(g_of,v,4)
    return tuple(dadd(dadd(a[i],b[i]),c[i]) for i in range(3))
uniform=all(len(set(Pi(v)))==1 for v in T3)
fixes_uniform=all(Pi((d,d,d))==(d,d,d) for d in range(4))
def chi(v):
    p=[ps(d)[0] for d in v]; s=[ps(d)[1] for d in v]
    return ((p[0]+p[1]+p[2])%2, (s[0]+s[1]+s[2]+p[1])%2)
chi_inv=all(chi(braid(v,i))==chi(v) for v in T3 for i in range(2))
Q_ok=all(Pi(v)[0]==from_ps(chi(v)[0],(chi(v)[0]+chi(v)[1])%2) for v in T3)
print("n=3: g^3 = P is an involution:",inv_P,"and not the identity:",P_not_I,"| h = g^2 has cube identity:",h3)
print("Pi(v) = v + g^2 v + g^4 v is a uniform triple for all 64 v:",uniform,"| fixes uniform triples:",fixes_uniform,
      "| chi preserved by both adjacent braids:",chi_inv,"| Q = d1 chi:",Q_ok)
rows=[]
for n in range(2,8):
    Tn=list(itertools.product(range(4),repeat=n))
    period=all(power(g_of,v,2*n)==v for v in Tn)
    def inv_n(v):
        p=[ps(d)[0] for d in v]; s=[ps(d)[1] for d in v]
        return (sum(p)%2, (sum(s)+sum(p[i] for i in range(1,n,2)))%2)
    keep=all(inv_n(braid(v,i))==inv_n(v) for v in Tn for i in range(n-1))
    rows.append((n,period,keep))
print("n positions: g^(2n) = I, and (sum of marks, sum of signs + marks in even positions) kept by every adjacent braid:",rows)
print("== 33. An odd exchange with all borrowed registers restored: the 414-write word (3-studies/computation/odd-routing/README.md; the word is read as data from Proof.lean)")
import re as _re, os as _os
_root=_os.path.dirname(_os.path.dirname(_os.path.dirname(_os.path.abspath(__file__))))
_src=open(_os.path.join(_root,'3-studies/computation/odd-routing/Proof.lean')).read()
_w=_src[_src.index('def word : List Op :='):]; _w=_w[_w.index('[')+1:_w.index(']')]
word=[t.strip() for t in _w.replace('\n',' ').split(',') if t.strip()]
def F4(p,q): return 0 if p==0 or q==0 else (p if p==q else p^q)
def step4(s,op):
    x,r,d,y=s
    return {'xrd':(x^F4(r,d),r,d,y),'xry':(x^F4(r,y),r,d,y),'rxd':(x,r^F4(x,d),d,y),
            'rxy':(x,r^F4(x,y),d,y),'dxy':(x,r,d^F4(x,y),y),'dry':(x,r,d^F4(r,y),y)}[op]
def S(y,x): return x if y==0 else (x if x in (0,y) else x^y)
def runw(s):
    for op in word: s=step4(s,op)
    return s
restored=all(runw((x,r,d,y))==(S(y,x),r,d,y) for x in range(4) for r in range(4) for d in range(4) for y in range(4))
swap_ok=all((S(0,x)==x) for x in range(4)) and all(S(y,0)==0 and S(y,y)==y and S(y,S(y,x))==x and (x in (0,y) or S(y,x)!=x) for y in (1,2,3) for x in range(4))
# with only r borrowed: registers x, r, read-only y; the legal writes are x ^= F(r,y) and r ^= F(x,y)
seen={(2,0)}; frontier=[(2,0)]
while frontier:
    x,r=frontier.pop()
    for nx,nr in ((x^F4(r,1),r),(x,r^F4(x,1))):
        if (nx,nr) not in seen: seen.add((nx,nr)); frontier.append((nx,nr))
print("word length:",len(word),"(414) | (x,r,d,y) -> (S_y(x),r,d,y) on all 256 inputs:",restored,"| S_0 = identity, active S_y fixes 0 and y and swaps the other two:",swap_ok)
print("only r borrowed, start x=B, r=0, y=A: reachable (x,r) =",sorted(seen),"(source: (B,0),(0,C),(B,C) = (2,0),(0,3),(2,3))")
print("== 34. The Unbounded Irreducibility Theorem: the ladder of n+3 states (3-studies/otherness/minimality-from-otherness/README.md); mergers tested by the Conflicting Changes criterion (Lean, section 1.19 row 40)")
def ladder(n):
    Q='XZY'; S=list(range(n+1))+['Z','Y']; ans={}; dl={}
    def setrow(s,a,tx,tz,ty):
        for q,b in zip(Q,a): ans[(s,q)]=int(b)
        dl[(s,'X')],dl[(s,'Z')],dl[(s,'Y')]=tx,tz,ty
    setrow(0,'000',1,'Z','Y'); setrow(1,'011',2,'Y','Z')
    for p in range(2,n): setrow(p,'000',p+1,0,0)
    setrow(n,'000',n,'Z',0); setrow('Z','101','Y',0,1); setrow('Y','110','Z',1,0)
    return S,Q,ans,dl
def run_hist(dl,h,s=0):
    for q in h: s=dl[(s,q)]
    return s
def trials_ok(S,Q,ans,dl):
    def changes(word):
        s=0; a=[]
        for q in word: a.append(ans[(s,q)]); s=dl[(s,q)]
        return [a[k]^a[k+1] for k in range(len(a)-1)]
    ok=all(changes(i+i)==[0] for i in Q)
    for i,j,k in itertools.permutations(Q): ok&=changes(i+j+k+i)==[1,1,0]
    return ok
def observations(Q):
    obs=[((),i,i,0) for i in Q]
    for i,j,k in itertools.permutations(Q): obs+=[((),i,j,1),((i,),j,k,1),((i,j),k,i,0)]
    return obs
rows=[]
for n in range(3,13):
    S,Q,ans,dl=ladder(n)
    fits=trials_ok(S,Q,ans,dl)
    repeat=all(ans[(s,q)]==ans[(dl[(s,q)],q)] for s in S for q in Q)
    reach={0}; fr=[0]
    while fr:
        s=fr.pop()
        for q in Q:
            t=dl[(s,q)]
            if t not in reach: reach.add(t); fr.append(t)
    # different futures: refine by the change table D_s(i,j) = ans(s,i) XOR ans(delta(s,i), j)
    cls={s:tuple(ans[(s,i)]^ans[(dl[(s,i)],j)] for i in Q for j in Q) for s in S}
    while True:
        new={s:(cls[s],tuple(cls[dl[(s,q)]] for q in Q)) for s in S}
        if len(set(new.values()))==len(set(cls.values())): break
        cls=new
    distinct=len(set(cls.values()))==len(S)
    obs=[(run_hist(dl,h),i,j,b) for h,i,j,b in observations(Q)]
    def merge_conflicts(a,b):
        par={s:s for s in S}
        def f(x):
            while par[x]!=x: x=par[x]
            return x
        todo=[(a,b)]
        while todo:
            x,y=todo.pop(); fx,fy=f(x),f(y)
            if fx==fy: continue
            par[fx]=fy
            todo+=[(dl[(x,q)],dl[(y,q)]) for q in Q]
        seen={}
        for s,i,j,bit in obs:
            key=(f(s),i,j)
            if key in seen and seen[key]!=bit: return True
            seen[key]=bit
        return False
    no_merger=all(merge_conflicts(a,b) for a,b in itertools.combinations(S,2))
    rows.append((n,len(S),fits,repeat,len(reach)==len(S),distinct,no_merger))
print("(n, states, fits the nine trials, immediate repetition, all reachable, all futures distinct, no pair can be merged):")
for r in rows: print("  ",r)
# control: with only the three ii trials as evidence, mergers become possible, so the test above is not vacuous
S,Q,ans,dl=ladder(5)
obs_ii=[(run_hist(dl,h),i,j,b) for h,i,j,b in observations(Q) if len(h)==0 and i==j]
def conflicts_with(obsl,a,b):
    par={s:s for s in S}
    def f(x):
        while par[x]!=x: x=par[x]
        return x
    todo=[(a,b)]
    while todo:
        x,y=todo.pop(); fx,fy=f(x),f(y)
        if fx==fy: continue
        par[fx]=fy; todo+=[(dl[(x,q)],dl[(y,q)]) for q in Q]
    seen={}
    for s,i,j,bit in obsl:
        key=(f(s),i,j)
        if key in seen and seen[key]!=bit: return True
        seen[key]=bit
    return False
print("control (n=5, only the ii trials): mergeable pairs:",sum(1 for a,b in itertools.combinations(S,2) if not conflicts_with(obs_ii,a,b)),"of",len(S)*(len(S)-1)//2)
