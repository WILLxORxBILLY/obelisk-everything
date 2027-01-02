# two conditions on a start, side by side: mine (an asking that comparing can tell) and Ellis's (three made things, silent, independent for comparing, and one made thing other to all three)
import sys,itertools; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/p438')
import trees as T
src=open(T.__file__).read(); i=src.index('def look'); j=src.index("if __name__"); g=dict(T.__dict__); exec(src[i:j].replace('branch>0,holds_e6(),','branch>0,None,'),g); T.look=g['look']
def linked(n):
    P=list(itertools.combinations(range(n),2)); seen=set()
    for m in range(1<<len(P)):
        adj=[[] for _ in range(n)]
        for i,(a,b) in enumerate(P):
            if m>>i&1: adj[a].append(b); adj[b].append(a)
        s={0}; t=[0]
        while t:
            for u in adj[t.pop()]:
                if u not in s: s.add(u); t.append(u)
        if len(s)<n: continue
        A=[sum(1<<u for u in l) for l in adj]
        # name-free key, coarse, then all orders only within equal classes
        col=[len(l) for l in adj]
        for _ in range(3): col=[hash((col[v],tuple(sorted(col[u] for u in adj[v])))) for v in range(n)]
        order=sorted(range(n),key=lambda v:col[v]); cls=[list(g) for _,g in itertools.groupby(order,key=lambda v:col[v])]
        best=min(tuple(sum(1<<pos.index(u) for u in adj[v]) for v in pos) for pos in ([x for c in pr for x in c] for pr in itertools.product(*[itertools.permutations(c) for c in cls])))
        if (tuple(sorted(col)),best) in seen: continue
        seen.add((tuple(sorted(col)),best)); yield adj
def ellis(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; N=1<<n; im=[0]*N
    for x in range(1,N): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    om=lambda a,b: bin(im[a]&b).count('1')&1
    made={1<<i for i in range(n)}; new=set(made)
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    for c in made:
        L=[a for a in made if om(a,c)]
        for a,b in itertools.combinations(L,2):
            if om(a,b) or im[a]==im[b]: continue
            for d in L:
                if d>b and not om(d,a) and not om(d,b) and im[d] not in (0,im[a],im[b],im[a]^im[b]): return True
    return False
tot=0; same=0; yes=0
for n in range(2,7):
    k=0
    for adj in linked(n):
        k+=1; m=T.look(adj)[4]; e=ellis(adj); tot+=1; same+=m==e; yes+=e
    print('things',n,': linked starts up to names',k,flush=True)
print('linked starts',tot,'; the two conditions agree in',same,'; both hold in',yes)
t2=[t for n in (7,8) for t in T.trees(n)]; r=[(T.look(a)[4],ellis(a)) for a in t2]; print('trees of 7 and 8:',len(r),'; agree in',sum(a==b for a,b in r),'; hold in',sum(b for a,b in r))
