"""How many records can one world of links keep at once? (CHAIN step 486) Agent-written, Jan 2, 2027. Proofs: ManyRecords.lean.
A net of n points in two rows, its links, and one thing f more that touches the border of three points of one colour (step 482). A thing is a set of points, with f as the three: two are other if |S and T| + |S| |T| is odd. S is charged if |S| (|S| - 1) / 2 is odd.
1. Up to 12 points: is each charged set made, and nothing else?
2. n from 6 to 30: how many records at once, each of its own: a thing c other to three things a that are silent and told apart, and all four silent to all things of the other records, and none to be had from the others? Found by drawing, next to the most there can be: a third of the cells (own_three_cells, the Ellis session's run 97), and one less where the kinds do not fit, at 12 and 18 points and 24 more each time (argued in the step).
3. More things like f: nets of two squares, each with a thing of its own, joined to each other by one link, in a row, and as a control by two links. Is the round of all ways still a turn? For longer rows: is there an even ring without a short cut with an f in it?"""
import itertools, os, random, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import EvenRingScan as E, RegionScan as R
one=lambda x: bin(x).count('1')
other=lambda s,t: (one(s&t)+one(s)*one(t))&1
charged=lambda s: one(s)*(one(s)-1)//2&1
def grid_world(k): # 2 by k points: links as sets of points, and f on three points of one colour
    net=E.grid(2,k); P=R.points(net); at={p:i for i,p in enumerate(P)}; f=[p for p in P if sum(p)%2==0][:3]; return len(P),[1<<at[a]|1<<at[b] for a,b in net]+[sum(1<<at[p] for p in f)]
def rank(v):
    b=[]
    for x in v:
        for y in b: x=min(x,x^y)
        if x: b.append(x)
    return len(b)
def solve(n,want): # a basis of all s with other(s,w)=0 for w in want
    B=[1<<i for i in range(n)]
    for w in want:
        o=[b for b in B if other(b,w)]; z=[b for b in B if not other(b,w)]; B=z+[b^o[0] for b in o[1:]] if o else z
    return B
def records(n,rng,tries):
    got=[]; miss=0
    while miss<tries:
        B=solve(n,[x for r in got for x in r]); a=[]
        for k in range(3):
            C=solve_in(B,a)
            for _ in range(40):
                s=0
                for b in C:
                    if rng.random()<.5: s^=b
                if s and charged(s) and rank([x for r in got for x in r]+a+[s])==4*len(got)+len(a)+1: a.append(s); break
        c=None
        if len(a)==3:
            for _ in range(200):
                s=0
                for b in B:
                    if rng.random()<.5: s^=b
                if charged(s) and all(other(s,x) for x in a): c=s; break
        if c is None: miss+=1
        else: got.append((c,*a)); miss=0
    return got
def solve_in(B,a):
    for w in a:
        o=[b for b in B if other(b,w)]; z=[b for b in B if not other(b,w)]; B=z+[b^o[0] for b in o[1:]] if o else z
    return B
def blocks(k,joins): # k nets of two squares in a row, each with its own f, joined by so many links
    net=[]; F=[]
    for j in range(k):
        t=lambda p: (p[0],p[1]+10*j); net+=[(t(a),t(b)) for a,b in E.grid(2,3)]; F.append({t((0,0)),t((1,1)),t((0,2))})
    for j in range(k-1): net+=[((i,2+10*j),(i,10*(j+1))) for i in range(joins)]
    adj=[list(l) for l in E.line(net)]; n=len(net)
    for S in F:
        c=[i for i in range(n) if (net[i][0] in S)!=(net[i][1] in S)]; m=len(adj)
        for i in c: adj[i].append(m)
        adj.append(c)
    for x,y in itertools.combinations(range(k),2): adj[n+x]+=[n+y]*(len(F[x]&F[y])%2); adj[n+y]+=[n+x]*(len(F[x]&F[y])%2)
    return adj
def even_rings_with_f(adj,F): # even rings without a short cut that go through a thing of F
    A=[set(x) for x in adj]; n=0
    for s in F:
        t=[(s,a) for a in A[s]]
        while t:
            w=t.pop()
            for q in A[w[-1]]:
                if q in w or any(q in A[x] for x in w[1:-1]): continue
                if q in A[s]: n+=len(w)%2==1 and len(w)>=3
                else: t.append(w+(q,))
    return n//2
if __name__=='__main__':
    for k in range(3,7):
        n,S=grid_world(k); made=set(S); new=set(S)
        while new: new={x^y for x in new for y in S if other(x,y)}-made; made|=new
        print(n,'points and one f : made',len(made),'; all charged sets and no others',made=={s for s in range(1,1<<n) if charged(s)}-({(1<<n)-1} if n%2 else set()))
    rng=random.Random(3); out=[]
    for n in range(6,31,2):
        best=max((records(n,rng,3) for _ in range(4)),key=len); ok=all(not other(x,y) for r,s in itertools.combinations(best,2) for x in r for y in s) and all(other(r[0],x) for r in best for x in r[1:]) and all(not other(x,y) for r in best for x,y in itertools.combinations(r[1:],2)) and all(charged(x) for r in best for x in r); most=n//6-(n%24 in (12,18)); out.append((n,n//2,len(best),most)); assert ok and len(best)==most
    print('(points, cells, records found at once, the most there can be) :',out)
    for k,j in ((2,1),(2,2)):
        adj=blocks(k,j); A,w,P=E.left(adj); print(k,'nets of two squares, each with its own f, joined by',j,'link(s) : start things',len(adj),', ways left',w,'; still a turn',all(E.silent_all(A,x) for x in P))
    for j in (1,2): print('rows of 2 to 6 such nets joined by',j,'link(s) : even rings without a short cut that an f is in',[even_rings_with_f(blocks(k,j),range(len(blocks(k,j))-k,len(blocks(k,j)))) for k in range(2,7)] if j==1 else [even_rings_with_f(blocks(k,j),range(len(blocks(k,j))-k,len(blocks(k,j)))) for k in range(2,4)])
