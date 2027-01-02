"""Rounds of acts, and all of quantum mechanics for a few cells (CHAIN step 458). Agent-written, Jan 2, 2027. Proofs: EveryChange.lean, EachWithEach.lean.
1. Starts with arms of 1, 2 and p (E6, E7, E8 and on), five things each two other, and all linked starts of 2 to 6 things: how many made things can be told apart, next to the number of ways a state can be changed in quantum mechanics on that many cells: with real numbers N (N - 1) / 2, with an i N N - 1, by fours N (N + 1) / 2, where N = 2^cells.
2. Counting pairs next to the whole of quantum mechanics, with complex numbers: E7, seven start things, three cells and an i. Held: silent words. Then rounds, each by one made thing that is there m times, m from -3 to 3, and then any question. The count compares each way with each way, 1 on a fact, -1 on its opposite, 0 on a name. The i itself is a name there. Whole numbers only on both sides.
3. And without an i of the world: one made thing J is kept, and only what is silent to J acts and is asked. How many made things are silent to J, next to M M - 1 for one cell less, M = 2^(cells - 1)? And E6, which has no i: the count of pairs next to complex quantum mechanics on the two cells beside J, with J as the i.
4. How near do rounds with two alike come? (1 + 2 w)^n as an angle: the largest gap that is left on the circle after n rounds."""
import os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import itertools, math, random
from multiprocessing import Pool
import numpy as np
import AskingSides as S
def forms(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; im=[0]*(1<<n); Q=[0]*(1<<n)
    for x in range(1,1<<n): b=x&-x; i=b.bit_length()-1; im[x]=im[x^b]^A[i]; Q[x]=(Q[x^b]+1+bin(A[i]&(x^b)).count('1'))&1
    made={1<<i for i in range(n)}; new=set(made); om=lambda a,b: bin(im[a]&b).count('1')&1
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    rad=[x for x in range(1<<n) if im[x]==0]; cells=(len(set(im))).bit_length()//2
    return im,Q,made,rad,cells
def kind(adj):
    im,Q,made,rad,c=forms(adj); N=2**c; told=len({im[x] for x in made}); branch=S.ellis(adj) if len(adj)<9 else True
    size={'real':N*(N-1)//2,'with an i':N*N-1,'by fours':N*(N+1)//2}; return told,c,any(Q[x] for x in rad),[k for k,v in size.items() if v==told],branch
def tree(E,n): return [[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
def arms(p): n=p+4; return tree([(0,1),(0,2),(2,3)]+[(0,4)]+[(i,i+1) for i in range(4,n-1)],n)
# words of a start: bits of start things in order, and a sign. Each start thing squares to -1.
class Words:
    def __init__(s,adj): s.A=[sum(1<<u for u in l) for l in adj]; s.n=len(adj)
    def mul(s,a,b):
        x,sx=a; y,sy=b; g=sx*sy
        for i in range(s.n):
            if y>>i&1:
                if bin(x>>(i+1)&s.A[i]>>(i+1)).count('1')&1: g=-g
                if x>>i&1: g=-g
                x^=1<<i
        return x,g
    def inv(s,a): t=s.mul(a,a); return a[0],a[1]*t[1]
def matrices(adj): # start things as whole-number matrices with i: words of three cells that are other just where the start says so
    P={(0,0):np.eye(2,dtype=complex),(1,0):np.array([[0,1],[1,0]],complex),(0,1):np.diag([1,-1]).astype(complex),(1,1):np.array([[0,-1j],[1j,0]])}
    V=[v for v in itertools.product((0,1),repeat=6) if any(v)]; om=lambda a,b: sum(a[i]*b[i+3]+a[i+3]*b[i] for i in range(3))&1; n=len(adj); got=[]
    def go():
        if len(got)==n: return True
        k=len(got)
        for v in V:
            if all(om(v,got[j])==(j in adj[k]) for j in range(k)):
                got.append(v)
                if go(): return True
                got.pop()
        return False
    assert go(); return [1j*np.kron(np.kron(P[v[0],v[3]],P[v[1],v[4]]),P[v[2],v[5]]) for v in got]
def beside(adj):
    im,Q,made,rad,c=forms(adj); M=2**(c-1); om=lambda a,b: bin(im[a]&b).count('1')&1; out=set()
    for J in made: out.add(len({min(im[x],im[x]^im[J]) for x in made if not om(x,J)}-{0})==M*M-1)   # told apart beside J: J itself tells nothing there
    return len(made),out=={True}
def test(seed,p=3):
    R=random.Random(seed); adj=arms(p); W=Words(adj); im,Q,made,rad,c=forms(adj); M=matrices(adj); om=lambda a,b: bin(im[a]&b).count('1')&1
    def mat(w):
        m=np.eye(8,dtype=complex)
        for i in range(n):
            if w[0]>>i&1: m=m@M[i]
        return w[1]*m
    n=len(adj); J=rad[1] if p==3 else R.choice(sorted(made)); nul=J; top=[x for x in range(1,1<<n) if not Q[x] and im[x] and not om(x,J)]; H=[]                   # held: words that square to 1, silent to each other, independent
    def spans(l):
        s={0}
        for x in l: s|={a^x for a in s}
        return s
    most=R.choice((1,2,3) if p==3 else (1,2))
    while len(H)<most:
        x=R.choice(top)
        if all(not om(x,h) for h in H) and x not in spans(H+[nul]): H.append(x)
    facts={0:1}
    for h in H:
        for k,v in list(facts.items()): r=W.mul((k,v),(h,1)); facts[r[0]]=r[1]
    read=lambda w: facts.get(w[0],0)*w[1]; rho=sum(mat((k,v)) for k,v in facts.items()); ways={0:1}; U=np.eye(8,dtype=complex); L=sorted(x for x in made if not om(x,J)); P=np.eye(8)-1j*mat((J,1))   # the part where J is i
    if p==3: P=np.eye(8); assert abs(mat((J,1))@mat((J,1))+np.eye(8)).max()<1e-9
    size=round(P.trace().real)
    for _ in range(R.randint(1,4)): # a round: s is left alone, or acted on by one of m alike
        a=R.choice(L); m=R.choice((-3,-2,-1,1,2,3)); new=dict(ways)
        for x,k in ways.items(): r=W.mul((a,1),(x,1)); new[r[0]]=new.get(r[0],0)+m*k*r[1]
        ways={x:k for x,k in new.items() if k}; U=(np.eye(8)+m*mat((a,1)))@U
    bad=0; D=sum(k*l*read(W.mul(W.inv((x,1)),(y,1))) for x,k in ways.items() for y,l in ways.items()); S0=P@U@rho@U.conj().T; bad+=abs(S0.trace()-size*D)>1e-6
    for t in R.sample(top,12):
        N=sum(k*l*read(W.mul(W.mul(W.inv((x,1)),(t,1)),(y,1))) for x,k in ways.items() for y,l in ways.items()); q=(S0@mat((t,1))).trace(); bad+=abs(q-size*N)>1e-6 or abs(N)>D
    return bad,sum(abs(k) for k in ways.values())
if __name__=='__main__':
    for p in range(2,8): t,c,i,k,_=kind(arms(p)); print('arms 1, 2,',p,': start things',p+4,'; made and told apart',t,'; cells',c,'; an i',i,'; changes of quantum mechanics',k)
    five=[[j for j in range(5) if j!=i] for i in range(5)]; print('five each two other : made and told apart %d ; cells %d ; an i %s ; changes of quantum mechanics %s'%kind(five)[:4])
    with Pool(4) as pool:
        X=pool.map(kind,[a for n in range(2,7) for a in S.linked(n)],chunksize=4); B=[x for x in X if x[4]]
        print('linked starts of 2 to 6 things that can keep a record',len(B),'; each has the number of one kind',all(x[3] for x in B),'; with an i just those of the kind with an i',all(x[2]==('with an i' in x[3]) for x in B))
        Y=pool.map(test,range(600),chunksize=10); Z=pool.starmap(test,[(i,2) for i in range(600)],chunksize=10)
        V=pool.map(beside,[a for n in range(2,7) for a in S.linked(n) if S.ellis(a)]+[arms(p) for p in range(2,7)],chunksize=1)
    print('E7, random rounds and questions : cases',len(Y),'with 12 questions each ; most ways in a list',max(y[1] for y in Y),'; the count of pairs is not quantum mechanics in',sum(y[0] for y in Y))
    print('one made thing J kept : starts',len(V),', choices of J',sum(v[0] for v in V),'; beside it the number of the kind with an i, one cell less, in all',all(v[1] for v in V))
    print('E6, which has no i, one thing kept, the two cells beside it : cases',len(Z),'with 12 questions each ; not complex quantum mechanics in',sum(z[0] for z in Z))
    for n in (10,100,1000,10000):
        t=2*math.atan(2); A=sorted((k*t)%(2*math.pi) for k in range(n)); print('after',n,'rounds the largest gap, in degrees',round(math.degrees(max(b-a for a,b in zip(A,A[1:]+[A[0]+2*math.pi]))),3))
