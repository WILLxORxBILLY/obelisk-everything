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
