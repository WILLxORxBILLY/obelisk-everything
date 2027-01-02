# any proportions at all: single acts, each ordered pair at most once, no pair waits for ever, and the shares go to a target chosen in advance
import random
def fam(kind):
    if kind=='pair': B=lambda u,v:int(u!=v); return [1,2,3],B,[1,2]
    ch=lambda u,v:sum((u>>i&1)&(v>>j&1) for i in range(4) for j in range(4) if abs(i-j)==1)&1
    S=[1,2,4,8]; 
    while True:
        n={u^v for u in S for v in S if ch(u,v)}-set(S)
        if not n: return sorted(S),ch,[1,2,4,8]
        S=S+sorted(n)
def run(kind,target,limit,seed):
    S,B,start=fam(kind); r=random.Random(seed); items=list(start); of={s:[] for s in S}; done=set()
    for i,m in enumerate(items): of[m].append(i)
    def act(i,j): done.add((i,j)); m=items[i]^items[j]; items.append(m); of[m].append(len(items)-1)
    k,j,side=1,0,0; oldest=0; out=[]; tot=sum(target); T={s:t/tot for s,t in zip(S,target)}; forced=0
    def old():                                              # the pair that has waited longest
        nonlocal k,j,side
        while True:
            a,b=(j,k) if side==0 else (k,j); side^=1
            if side==0:
                j+=1
                if j==k: k,j=k+1,0
            if B(items[a],items[b]) and (a,b) not in done: act(a,b); return
    fill=60 if kind=='pair' else 1500
    while len(items)<fill: old()
    n=0
    while len(items)<limit:
        n+=1
        if int(n**.5)**2==n: old(); forced+=1; continue
        N=len(items)
        for w in sorted(S,key=lambda s:len(of[s])-T[s]*(N+1)):          # the meaning furthest below its target
            types=[(u,w^u) for u in S if B(u,w) and of[u] and of[w^u]]; hit=False
            for _ in range(40):
                u,v=r.choice(types); a,b=r.choice(of[u]),r.choice(of[v])
                if (a,b) not in done: act(a,b); hit=True; break
            if hit: break
    N=len(items); return S,[round(len(of[s])/N,3) for s in S],[round(T[s],3) for s in S],forced,k
for kind,targets in (('pair',([1,1,1],[8,1,1],[1,5,20])),('ten',([1]*10,[30,1,1,1,1,1,1,1,1,1],[1,2,3,4,5,6,7,8,9,10]))):
    for t in targets:
        S,got,T,f,k=run(kind,t,120000,1); print(kind,'target',T,'| reached',got,'| largest miss',round(max(abs(a-b) for a,b in zip(got,T)),4),'| overdue pairs done on the way',f)
