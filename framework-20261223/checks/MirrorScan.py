"""Is the sign that makes space round the best on nets of any size? (CHAIN step 494) Agent-written, Jan 2, 2027. Proof: Mirror.lean.
Nets of squares that close on themselves, with an even number of points round each direction. A is the signed table of the links, and det(1 + A) the number of the round (step 490).
1. The closed net of 4 by 4 points: every choice of signs. Which has the greatest number? How many choices reach it, and what are their signs?
2. Random choices on larger nets, flat and cubic, and every place to cut them: is (number)^2 at most the product of the numbers of the two halves, each with its mirror?
3. Take the better of the two halves with its mirror, and cut again elsewhere. Where does that end?"""
import itertools, math
import numpy as np
rng=np.random.default_rng(2)
class Net:
    def __init__(s,*L):
        s.L=L; s.P=list(itertools.product(*map(range,L))); s.at={p:i for i,p in enumerate(s.P)}; s.E=[(p,d) for p in s.P for d in range(len(L))]; s.k={e:i for i,e in enumerate(s.E)}
        s.i=np.array([s.at[p] for p,d in s.E]); s.j=np.array([s.at[s.up(p,d)] for p,d in s.E])
    def up(s,p,d): return p[:d]+((p[d]+1)%s.L[d],)+p[d+1:]
    def table(s,v): A=np.zeros((len(s.P),)*2); A[s.i,s.j]=v; A[s.j,s.i]=-np.asarray(v); return A
    def log(s,v): return np.linalg.slogdet(np.eye(len(s.P))+s.table(v))[1]
    def squares(s,v): return [int(v[s.k[p,a]]*v[s.k[s.up(p,a),b]]*v[s.k[p,b]]*v[s.k[s.up(p,b),a]]) for p in s.P for a,b in itertools.combinations(range(len(s.L)),2)]
    def rounds(s,v): # the sign all the way round, for each direction
        out=[]
        for d in range(len(s.L)): out.append({math.prod(int(v[s.k[p[:d]+(x,)+p[d+1:],d]]) for x in range(s.L[d])) for p in s.P if p[d]==0})
        return out
    def halves(s,v,d,c): # cut between c-1 and c, and on the other side. The signs of the cut links are made + by turning points over
        n=s.L[d]; h=n//2; m=lambda p: p[:d]+((2*c-1-p[d])%n,)+p[d+1:]; left=lambda p: (p[d]-c)%n<h; A=s.table(v)
        idx=[s.at[p] for p in s.P if left(p)]; mir=[s.at[m(p)] for p in s.P if left(p)]; cross=np.array([A[x,y] for x,y in zip(idx,mir)]); t=np.where(cross==0,1,cross)
        X=A[np.ix_(idx,idx)]; Y=A[np.ix_(mir,mir)]*np.outer(t,t); C=np.diag(np.abs(cross)); out=[]
        for Z in (X,-Y):
            B=np.zeros_like(A); B[np.ix_(idx,idx)]=Z; B[np.ix_(mir,mir)]=-Z; B[np.ix_(idx,mir)]=C; B[np.ix_(mir,idx)]=-C; out.append(B[s.i,s.j])
        return out
if __name__=='__main__':
    N=Net(4,4); tree=set(); seen={0}; todo=[0]
    while todo:
        x=todo.pop(0)
        for k,(a,b) in enumerate(zip(N.i,N.j)):
            if x in (a,b):
                y=a+b-x
                if y not in seen: seen.add(y); tree.add(k); todo.append(y)
    free=[k for k in range(len(N.E)) if k not in tree]; best=0; who=[]; nxt=0
    for a in range(0,1<<len(free),4096):
        V=np.ones((4096,len(N.E))); bits=(np.arange(a,a+4096)[:,None]>>np.arange(len(free)))&1; V[:,free]=1-2*bits; M=np.zeros((4096,16,16)); M[:,N.i,N.j]=V; M[:,N.j,N.i]=-V; M+=np.eye(16); D=np.rint(np.linalg.det(M)).astype(np.int64)
        for x in np.unique(D)[-2:]:
            if x>best: nxt=max(nxt,best); best=int(x); who=[]
            elif nxt<x<best: nxt=int(x)
            if x==best: who+=[V[q] for q in np.nonzero(D==x)[0]]
    print('1. closed net of 4 by 4 points : choices',1<<len(free),', greatest number',best,', next',nxt,', choices that reach it',len(who),', signs of its squares',[sorted(set(N.squares(v))) for v in who],', signs all the way round',[N.rounds(v) for v in who])
    for L,runs in (((4,4),200),((6,4),100),((6,6),40),((4,4,4),25),((6,4,4),6)):
        N=Net(*L); bad=0; total=0; near=0
        for _ in range(runs):
            v=rng.choice([-1,1],size=len(N.E)); a=N.log(v)
            for d in range(len(L)):
                for c in range(L[d]//2):
                    x,y=N.halves(v,d,c); total+=1; bad+=2*a>N.log(x)+N.log(y)+1e-8
        print('2.',L,': cuts',total,', number^2 above the product',bad)
        ends=[]
        for _ in range(max(2,runs//10)):
            v=rng.choice([-1,1],size=len(N.E)); start=a=N.log(v); steps=0; down=0
            for c in range(max(L)*2):
                for d in range(len(L)):
                    x,y=N.halves(v,d,c%L[d]); p,q=N.log(x),N.log(y); w=x if p>=q else y; down+=max(p,q)<a-1e-8; v=w; a=max(p,q)
            ends.append((set(N.squares(v)),tuple(tuple(sorted(r)) for r in N.rounds(v)),round(a,6)))
        print('3.',L,': mirrored again and again, runs',len(ends),', times the number went down',down,', all squares -1 at the end',sum(e[0]=={-1} for e in ends),', signs all the way round',sorted({e[1] for e in ends}),', numbers at the end',len({e[2] for e in ends}))
