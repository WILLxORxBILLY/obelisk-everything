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
        if n==5: subsets=random.sample(subsets,min(len(subsets),12))
        for S in subsets:
            N,nst=classes(n,E,list(S),piv); r=rS(n,E,S)
            cases+=1; rk[r]+=1
            if N*8!=nst//1 and False: pass
            if N!=n*2**r: bad+=1
    ranks[n]=(g,dict(sorted(rk.items())))
print("graphs/ranks",ranks,"cases",cases,"formula failures",bad,"time",round(time.time()-t0,1))
