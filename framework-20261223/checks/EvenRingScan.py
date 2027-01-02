"""Even rings, and one sign for each (CHAIN step 478). Agent-written, Jan 2, 2027. Proofs: EvenRing.lean. Words with signs, whole numbers only.
A round is the sum over all sets of silent things (step 474, and here in every start). Times what undoes it: a number, and a few words that are left over.
1. All linked starts of 2 to 7 things: is there an even ring? Is all that is left over silent to everything, so that nothing can turn its sign, and the round is a turn as soon as these signs are facts? Can the start keep a record (one made thing other to three that are silent and told apart)?
2. Things that are links between points, two links other if they have one point in common. Every connected net of 3 to 6 points with at most 12 links, and some nets by name. Is what is left over silent to all?
3. The number for each choice of the signs round the rings. Is there just one choice with the greatest?
4. A square whose ring sign is open at first: what are the odds of the two signs after some rounds?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction
from multiprocessing import Pool
import AskingSides as S, OneMotionScan as O
bits=lambda adj: [sum(1<<u for u in l) for l in adj]
silent_all=lambda A,x: all(bin(a&x).count('1')%2==0 for a in A)
line=lambda net: [[j for j,f in enumerate(net) if j!=i and set(e)&set(f)] for i,e in enumerate(net)]
def left(adj):
    n=len(adj); A=bits(adj); I=[]
    def go(i,m,w):
        if i==n: I.append(w); return
        go(i+1,m,w)
        if not A[i]&m: go(i+1,m|1<<i,O.mul(A,(1<<i,1),w))
    go(0,0,(0,1)); P={}; st=[(x,k*O.mul(A,(x,1),(x,1))[1]) for x,k in I]
    for w in I:
        for v in st: z,s=O.mul(A,w,v); P[z]=P.get(z,0)+s
    return A,len(I),{x:k for x,k in P.items() if k}
def even_ring(adj):
    n=len(adj); A=bits(adj)
    for k in range(4,n+1,2):
        for c in itertools.combinations(range(n),k):
            m=sum(1<<v for v in c)
            if all(bin(A[v]&m).count('1')==2 for v in c):
                s=1<<c[0]
                while True:
                    t=s
                    for v in c:
                        if s>>v&1: t|=A[v]&m
                    if t==s: break
                    s=t
                if s==m: return True
    return False
def look(a): A,_,P=left(a); return even_ring(a),all(silent_all(A,x) for x in P),S.ellis(a)
def signs(adj):
    A,_,P=left(adj); red=[]; basis=[]
    for x in sorted(x for x in P if x):
        y=x
        for b in red: y=min(y,y^b)
        if y: red.append(y); basis.append(x)
    out=[]
    for sg in itertools.product((1,-1),repeat=len(basis)):
        v={0:1}
        for b,s in zip(basis,sg):
            for x,k in list(v.items()): z=O.mul(A,(x,k),(b,s)); v[z[0]]=z[1]
        out.append(sum(k*v[x] for x,k in P.items()))
    return len(basis),sorted(out,reverse=True),all(silent_all(A,x) for x in P)
grid=lambda a,b:[((x,y),(x+1,y)) for x in range(a-1) for y in range(b)]+[((x,y),(x,y+1)) for x in range(a) for y in range(b-1)]
def netlook(net): return signs(line(net))
if __name__=='__main__':
    with Pool(4) as pool:
        for n in range(2,8):
            X=pool.map(look,S.linked(n),chunksize=8); c=lambda *k: sum(x==k for x in X); e=sum(x[0] for x in X)
            print(n,'things : starts',len(X),'; no even ring',len(X)-e,', of these a turn',c(False,True,False)+c(False,True,True),', with a record',c(False,True,True),'; an even ring',e,', of these a turn once its signs are facts',c(True,True,False)+c(True,True,True),', with a record as well',c(True,True,True))
        nets=[[(i,j) for i in range(n) for j in a[i] if i<j] for n in range(3,7) for a in S.linked(n)]; nets=[x for x in nets if len(x)<=12]; Y=pool.map(netlook,nets,chunksize=4)
    print('nets of links with 3 to 6 points',len(nets),'; all that is left over is silent to everything in',sum(y[2] for y in Y),'; with a ring sign that counts',sum(y[0]>0 for y in Y),', just one choice with the greatest number',sum(y[0]>0 and y[1].count(y[1][0])==1 for y in Y),'; the number is above 0 for every choice',all(y[1][-1]>0 for y in Y))
    cube=[(a,b) for a,b in itertools.combinations(itertools.product((0,1),repeat=3),2) if sum(x!=y for x,y in zip(a,b))==1]
    for nm,net in (('a square',grid(2,2)),('two squares',grid(2,3)),('three squares',grid(2,4)),('four squares',grid(3,3)),('six squares',grid(3,4)),('a cube',cube)):
        b,v,ok=netlook(net); print(nm,': links',len(net),'; signs round rings',b,'; greatest number',v[0],'for',v.count(v[0]),'choice of',len(v),', then',next(x for x in v if x<v[0]),'; all silent',ok)
    a,b=netlook(grid(2,2))[1]; print('a square, sign open at first : odds of the sign with the greater number after 0, 1, 5, 10 rounds',[str(round(float(Fraction(a**n,a**n+b**n)),4)) for n in (0,1,5,10)])
