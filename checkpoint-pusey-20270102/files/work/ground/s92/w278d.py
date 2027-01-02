def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
p='checks/EvenlyScan.py'; s=open(p,encoding='utf8').read()
s=r(s,'how likely is each record of what happened, and each end?"""','how likely is each record of what happened, and each end? 6. Who goes first at a tie (the count is the Lincoln session\'s): an arrow on each link, a part acts when all its arrows point away from it, then they turn round. How many orders without a loop, and how many kinds that acts do not carry into one another? 7. The rows of step 262: is the order 1 2 0 the order 0 1 2 begun later? And which of the 48 laws (6 orders of the rows, 8 ways to say which half goes first) are one law, turned, mirrored or moved? 8. Strings with any number of links that go the one way round and the other."""')
s=s.rstrip('\n')+'''
def kinds(n,E):
    def loopless(a):
        left=set(range(n))
        while left:
            z=[i for i in left if all((a[k]==0)==(e[0]==i) for k,e in enumerate(E) if i in e and e[0] in left and e[1] in left)]
            if not z: return False
            left-=set(z)
        return True
    A=[a for a in itertools.product((0,1),repeat=len(E)) if loopless(a)]; up={a:a for a in A}
    def f(a):
        while up[a]!=a: a=up[a]
        return a
    for a in A:
        for i in range(n):
            t=[k for k,e in enumerate(E) if i in e]
            if t and all((a[k]==0)==(E[k][0]==i) for k in t): up[f(a)]=f(tuple(1-v if k in t else v for k,v in enumerate(a)))
    return len(A),len({f(a) for a in A})
print('6. (orders without a loop, kinds): a row of five',kinds(5,[(i,i+1) for i in range(4)]),'; rings of 3 to 7',[kinds(n,[(i,(i+1)%n) for i in range(n)]) for n in range(3,8)],'; three and four that all touch',[kinds(n,list(itertools.combinations(range(n),2))) for n in (3,4)])
def half(st,j,par):
    c=1 if j==2 else 0; at=collections.defaultdict(list)
    for x,y,i in st: k=(x,y); at[k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1])].append((x,y,i))
    return {(x,y,int(T[j][i])) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
row=lambda st,j,F: half(half(st,j,F[j]),j,1-F[j])
def beat(st,o,F,going=True):
    for j in o: st=row(st,j,F)
    return {(x+W[i][0],y+W[i][1],i) for x,y,i in st} if going else st
cells=[(x,y,i) for x in range(5) for y in range(5) for i in range(6)]; crowds=[{cells[k] for k in rng.choice(150,30,replace=False)} for _ in range(12)]; H=list(itertools.product((0,1),repeat=3)); laws=[(o,F) for o in itertools.permutations(range(3)) for F in H]; out=[]
for going in (False,True):
    n=0
    for F in H:
        for a in crowds:
            b=row(a,0,F); ok=True
            for t in range(6): a=beat(a,(0,1,2),F,going); b=beat(b,(1,2,0),F,going); ok&=row(a,0,F)==b
            n+=ok
    out.append(n)
print('7. order 1 2 0 begun after the first row of 0 1 2 gives the same run: without going %d of 96, with going %d of 96'%tuple(out))
def joined(mirror):
    up={l:l for l in laws}
    def f(a):
        while up[a]!=a: a=up[a]
        return a
    for m in mirror:
        for k in range(6):
            to=[(k-i)%6 if m else (k+i)%6 for i in range(6)]; ex,ey=W[to[0]],W[to[2]]
            for u,v in itertools.product((0,1),repeat=2):
                g=lambda st:frozenset((x*ex[0]+y*ey[0]+u,x*ex[1]+y*ey[1]+v,to[i]) for x,y,i in st); tab={tuple(frozenset(beat(g(s),*q)) for s in crowds[:4]):q for q in laws}
                for l in laws:
                    q=tab.get(tuple(g(beat(s,*l)) for s in crowds[:4]))
                    if q: up[f(l)]=f(q)
    c=collections.defaultdict(list)
    for l in laws: c[f(l)].append(l)
    return [(len(v),sorted({'%d%d%d'%o for o,F in v})) for v in c.values()]
print('7. of the 48 laws are one law, turned and moved:',joined((0,)),'; mirrored too:',joined((0,1)))
n1=0
for _ in range(2000):
    n=int(rng.integers(3,11)); R=int(rng.integers(1,n))
    while True:
        d=rng.integers(0,6,n)
        if sum(W[i][0] for i in d)==0==sum(W[i][1] for i in d): break
    typ=[0]*n
    for i in rng.choice(n,R,replace=False): typ[i]=1            # 1: the bead at the far end of the link goes first
    p=[(0,0)]
    for i in d[:-1]: p.append((p[-1][0]+W[i][0],p[-1][1]+W[i][1]))
    P=p[:]; lk=[(W[d[i]],typ[i],i) for i in range(n)]; done=[0]*n; acts=0; D=[sum(W[d[i]][c] for i in range(n) if typ[i]==0) for c in (0,1)]
    while True:                                                  # any bead that is ready, till each link of the one sort has passed each of the other once
        rd=[i for i in range(n) if lk[i-1][1]==1 and lk[i][1]==0 and done[lk[i-1][2]]<n-R]
        if not rd: break
        i=rd[int(rng.integers(len(rd)))]; act(P,i); done[lk[i-1][2]]+=1; lk[i-1],lk[i]=lk[i],lk[i-1]; acts+=1
    s=[s for s in range(n) if [z[2] for z in lk]==[(i+s)%n for i in range(n)]]
    n1+=acts==R*(n-R) and bool(s) and all(P[i][c]-p[(i+s[0])%n][c]==D[c] for i in range(n) for c in (0,1))
print('8. strings of 3 to 10 links, R of them the one way round and L the other: after R x L acts the same string, moved by the sum of the ways of the one sort: %d of 2000'%n1)
'''
open(p,'w',encoding='utf8').write(s)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
rep("    - *In the bare register it is another matter,*",'''    - *How much is put in by "who goes first at a tie"?* (The Lincoln session's answer; its program and known theorems, the counts below run again here.) For that anything happens, nothing: the waiting alone does it. Only the order must not go round in a loop, or each waits for the next and none ever acts. For what comes out it counts only where the two acts do not commute; turns by things that are silent to each other do (F18). Write an arrow on each link, "goes first". A part acts when all its arrows point away from it, and then they turn round. Orders that acts carry into one another are one law, begun at another act. What is left are kinds, told apart by one number for each loop of the net: how many arrows go the one way round, less how many the other. No act changes it. So a row has one kind, a ring of n has n − 1, three that all touch have 2 and four have 6. Where the net has no loop, nothing is put in.
      - *In a string (step 270) that number is seen.* A string is a ring. Each link keeps its arrow when it goes on, so the number is how many links go round the one way, less how many the other. Step 270 takes them equal. With any other split the string holds as well: when each link of the one sort has passed each of the other once, it is the same string, moved by the sum of the ways of the one sort. [plain: an act lets two links change places; 2,000 of 2,000 strings, same scan] What such a string weighs is not examined.
      - *The hand of step 262 is not of this sort.* The Lincoln session took the orders 0 1 2, 1 2 0 and 2 0 1 for one law begun later, and asked for a test. Without the going that is so, 96 of 96 runs. With it, it is not so, 0 of 96: the going stands between the last row and the first, as a fourth part that all touch. They are one law all the same, but turned by 60 degrees. Of the 48 laws (6 orders of the rows, 8 ways to say which half goes first) those of one hand are one law, turned and moved, 24 and 24. A mirror joins the two. [same scan] So what is put in there is one yes or no, the hand, as the Lincoln session says, and which half goes first is a name.
    - *In the bare register it is another matter,*''')
rep("    - *Which of two goes first.* If that is not fixed, two that touch may both be ready, and the end hangs on who goes.","    - *Which of two goes first.* If that is not fixed, two that touch may both be ready, and the end hangs on who goes. (How much is put in by it: above.)")
rep("(All from memory, not read here.)","For who goes first at a tie the Lincoln session names O. Pretzel 1986, V. C. Barbosa and E. Gafni 1989, and M. Develin, M. Macauley and V. Reiner, \"Toric partial orders\". (All from memory, not read here.)")
rep("(What such waiting gives: step 274.)","(What such waiting gives: step 274. That turned and moved the laws of one hand are one law, so that just this one yes or no is put in: step 278.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"4,000 orders of the strings of step 270 with waiting; all states of three and four things on small rings\t","4,000 orders of the strings of step 270 with waiting; all states of three and four things on small rings; kinds of tie orders on small nets, and the 48 laws of step 262 (by runs)\t")
open('STATUS.tsv','w',encoding='utf8').write(t)
