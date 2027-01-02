"""What lets a world of links keep a record? (CHAIN step 482) Agent-written, Jan 2, 2027. Proofs: Region.lean, EvenRing.lean.
Start things are the links of a net, two links other if they have one point in common, and one thing f more, other to a set F of the links.
1. Small nets, every F. Does f leave all ring signs alone? Is F then the border of a region: the links with one end in it and one outside? Is the round of all ways still a turn (all that is left over silent to everything, step 478)? Can a record be kept (one made thing other to three that are silent and told apart)?
2. Nets of squares, f touches the border of three points. Colour the points like a chess board. In which cases does the round stay a turn, and is that so where all three have one colour?
3. Two such things in one net: is the round still a turn?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from multiprocessing import Pool
import EvenRingScan as E, AskingSides as S
def points(net): return sorted({p for l in net for p in l})
def border(net,r): return sum(1<<i for i,(a,b) in enumerate(net) if (a in r)!=(b in r))
def cuts(net):
    P=points(net); out={}
    for m in range(1<<(len(P)-1)):
        R=frozenset(P[i+1] for i in range(len(P)-1) if m>>i&1); out.setdefault(border(net,R),R)
    return out
def rings_alone(net,F): # colour the points: crossing a link of F changes the colour. Does it fit round every closed way?
    c={}
    for s in points(net):
        if s in c: continue
        c[s]=0; t=[s]
        while t:
            p=t.pop()
            for i,(a,b) in enumerate(net):
                if p in (a,b):
                    q=b if p==a else a; v=c[p]^(F>>i&1)
                    if q not in c: c[q]=v; t.append(q)
                    elif c[q]!=v: return False
    return True
def world(net,F):
    adj=[list(l) for l in E.line(net)]; n=len(net)
    for i in range(n):
        if F>>i&1: adj[i].append(n)
    return adj+[[i for i in range(n) if F>>i&1]]
def is_turn(adj): A,_,P=E.left(adj); return all(E.silent_all(A,x) for x in P)
def turn(a): return is_turn(world(*a))
def both(a): return a[1],turn(a),S.ellis(world(*a))
def turn2(a): # two things, f and g, other to each other if they have an odd number of points in common
    net,x,y=a; n=len(net); adj=world(net,border(net,x)); G=border(net,y); odd=len(set(x)&set(y))%2
    for i in range(n):
        if G>>i&1: adj[i]=adj[i]+[n+1]
    if odd: adj[n]=adj[n]+[n+1]
    return is_turn(adj+[[i for i in range(n) if G>>i&1]+([n] if odd else [])])
if __name__=='__main__':
    ring=lambda n:[(i,(i+1)%n) for i in range(n)]; T=[0]*6
    small=[('a row of 5 links',[(i,i+1) for i in range(5)]),('a square',ring(4)),('a square with a tail of 2',ring(4)+[(0,4),(4,5)]),('two squares',E.grid(2,3)),('a ring of 6',ring(6)),('a ring of 5',ring(5)),('all links of four points',list(itertools.combinations(range(4),2)))]
    with Pool(4) as pool:
        for nm,net in small:
            C=cuts(net); n=len(points(net)); side=lambda F: min(len(C[F]),n-len(C[F])); X=pool.map(both,[(net,F) for F in range(1,1<<len(net))],chunksize=4); alone={F for F,_,_ in X if rings_alone(net,F)}; assert alone=={F for F in C if F}
            t=[F for F,a,_ in X if a]; r=[F for F,a,b in X if a and b]; row=[len(X),len(alone),len(t),sum(F in C for F in t),len(r),sum(F in C and side(F)>=3 for F in r)]; T=[x+y for x,y in zip(T,row)]
            print(nm,': ways to add f',row[0],'; leaves all rings alone, just the borders',row[1],'; still a turn',row[2],', borders',row[3],'; a turn and a record',row[4],', borders with three points or more on each side',row[5])
        print('together',T)
        colour=lambda r: len({(a+b)%2 for a,b in r})==1
        for nm,net in (('2 by 4 points',E.grid(2,4)),('3 by 3 points',E.grid(3,3)),('2 by 5 points',E.grid(2,5))):
            R=list(itertools.combinations(points(net),3)); ok=pool.map(turn,[(net,border(net,r)) for r in R],chunksize=4); near=[sum(abs(a[0]-b[0])+abs(a[1]-b[1])==1 for a,b in itertools.combinations(r,2)) for r in R]; K=list(zip(R,ok,near))
            print(nm,': regions of three points',len(R),'; of one colour',sum(colour(r) for r,_,_ in K),', a turn',sum(k for r,k,_ in K if colour(r)),'; of two colours and no two linked',sum(not colour(r) and x==0 for r,_,x in K),', a turn',sum(k for r,k,x in K if not colour(r) and x==0),'; with linked points',sum(x>0 for _,_,x in K),', a turn',sum(k for _,k,x in K if x>0),flush=True)
        net=E.grid(3,4); R=[r for r in itertools.combinations(points(net),3) if colour(r)]; X=pool.map(turn,[(net,border(net,r)) for r in R[::5]]); print('3 by 4 points : of one colour',len(R),', every fifth tried',len(X),', a turn',sum(X))
        net=E.grid(2,4); R=[r for r in itertools.combinations(points(net),3) if colour(r)]; X=pool.map(both,[(net,border(net,r)) for r in R]); print('2 by 4 points : of one colour',len(R),', a record can be kept in',sum(x[2] for x in X))
        X=pool.map(turn2,[(net,a,b) for a,b in itertools.combinations(R,2)],chunksize=2); print('two such things in one net of 2 by 4 points : pairs',len(X),', still a turn',sum(X))
