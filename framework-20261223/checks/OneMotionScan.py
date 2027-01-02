"""Does it matter who acts first? (CHAIN step 466) Agent-written, Jan 2, 2027. Proofs: OneMotion.lean.
A beat: each start thing acts once, one after the other, in some order. An act by w carries x to w x if they are other, and leaves it if not; words with signs.
1. All orders (for more than six things 300 drawn ones) in starts without a round, and as a control in starts with one. How many different motions, up to names? Told apart by numbers that no change of names touches: for 1 to 24 beats, how many words come back to themselves, less those that come back with the other sign. And after how many beats is every word back?
2. One start thing doubled (1 + 2 w in place of 1 + w), E6, in numbers with a point: is it one motion still, and does it come back in 100,000 beats? And is a word still a word after one beat?"""
import itertools, random
import numpy as np
def tree(E,n): return [[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
def arms(p,q,r): E=[]; n=1; 
def arm(*L):
    E=[]; n=1
    for l in L:
        last=0
        for _ in range(l): E.append((last,n)); last=n; n+=1
    return tree(E,n)
ring=lambda n:[[(i-1)%n,(i+1)%n] for i in range(n)]
def mul(A,a,b):
    x,sx=a; y,sy=b; g=sx*sy
    for i in range(len(A)):
        if y>>i&1:
            if bin((x>>(i+1))&(A[i]>>(i+1))).count('1')&1: g=-g
            if x>>i&1: g=-g
            x^=1<<i
    return x,g
def motion(adj,order):
    A=[sum(1<<u for u in l) for l in adj]; n=len(A); out=[]
    for s in range(n):
        x=(1<<s,1)
        for w in order:
            if bin(A[w]&x[0]).count('1')&1: x=mul(A,(1<<w,1),x)
        out.append(x)
    return A,out
def told(adj,order):
    A,M=motion(adj,order); n=len(A); full=[(0,1)]*(1<<n)
    for x in range(1,1<<n): i=x.bit_length()-1; full[x]=mul(A,full[x^(1<<i)],M[i])      # start things in order of their number, lowest first
    now=[(x,1) for x in range(1<<n)]; t=[]; back=None
    for k in range(1,10**6):
        now=[(full[x][0],s*full[x][1]) for x,s in now]
        if k<=24: t.append(sum(s for i,(x,s) in enumerate(now) if x==i))
        if back is None and all(x==i and s==1 for i,(x,s) in enumerate(now)): back=k
        if back and k>=24: break
    return tuple(t),back
if __name__=='__main__':
    R=random.Random(7); W=[('row of 4',arm(3)),('row of 7',arm(6)),('star of 4',arm(1,1,1)),('E6',arm(1,2,2)),('E7',arm(1,2,3)),('E8',arm(1,2,4)),('two branches, 8 things',tree([(0,1),(1,2),(1,3),(3,4),(4,5),(4,6),(6,7)],8)),('ring of 3',ring(3)),('ring of 4',ring(4)),('ring of 5',ring(5)),('ring of 6',ring(6))]
    for nm,adj in W:
        n=len(adj); O=list(itertools.permutations(range(n))) if n<=6 else [R.sample(range(n),n) for _ in range(300 if n<8 else 60)]; S=set(told(adj,o) for o in O)
        print(nm,': orders',len(O),'; different motions',len(S),'; beats until all is back',sorted({b for _,b in S}))
    P=[np.eye(2),np.array([[0,1],[1,0.]]),np.diag([1.,-1])]; adj=arm(1,2,2); n=6       # each thing X on a pair of its own and Z on the pairs of those before it that are other to it
    w=[]
    for i in range(n):
        m=np.eye(1)
        for j in range(n): m=np.kron(m,P[1] if j==i else P[2] if j<i and j in adj[i] else P[0])
        w.append(1j*m)
    E=np.eye(1<<n); size=[5 if i==0 else 2 for i in range(n)]
    def beat(o,d=0):
        U=E.astype(complex)
        for i in o: U=(E+(2 if i==d else 1)*w[i])@U/np.sqrt(size[i])
        return U
    V={tuple(np.round(np.sort(np.angle(np.linalg.eigvals(beat(o)))),6)) for o in [R.sample(range(n),n) for _ in range(60)]}; a=np.array(next(iter(V))); d=min((abs(np.exp(1j*a*k)*np.exp(-1j*a[0]*k)-1).max(),k) for k in range(1,100001))
    print('E6, one thing doubled : orders 60 ; different lists of energies',len(V),'; unitary',bool(abs(beat(range(6))@beat(range(6)).conj().T-E).max()<1e-12),'; nearest that it comes back in 100,000 beats %.3f'%d[0])
    U=beat(range(6)); c=[abs((w[j].conj().T@U.conj().T@w[1]@U).trace())/64 for j in range(6)]; print('a start thing after one beat still one word:',max(c)>1-1e-9)
