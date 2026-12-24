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
