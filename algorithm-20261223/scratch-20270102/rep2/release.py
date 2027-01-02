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
