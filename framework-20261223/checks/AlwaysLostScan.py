"""How little can a wave in a crowd of whole things get lower? (CHAIN step 250). Agent-written, Dec 31, 2026.
What is at a place, all seats half taken, so that all states are alike likely. An act keeps how many things there are and the sum of their ways, and sends no two states to one. Its rate: 1 less the mean of (push before x push after) / (push squared). The damping is a number of the net x (1/rate - 1/2), for six ways 1/8 (step 230: rate 3/4, damping 0.104). At rate 2 nothing would be lost.
1. The greatest rate any such act can have: in each class of states with the same number and sum, the pairing with the least sum of push x push, by changing two over till nothing helps, from several starts. (So the number found is a rate that is reached. That none is greater is shown for six ways and one seat each by trying all pairings, class by class.)
2. The register's own turn, "all of it", when there are b seats for each way. 3. Twelve ways in three directions."""
import numpy as np, itertools, collections
rng=np.random.default_rng(250); h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); vec=np.array([(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)])
def push(C): n=C.shape[1]; return np.array([(np.outer(c,c)-np.eye(n)/n).ravel() for c in C])
def assign(Q,steps):      # permutation of the rows with the least sum of Q[i].Q[p[i]], by changing two at a time until nothing helps
    m=len(Q); G=Q@Q.T; best=None
    for _ in range(steps):
        p=rng.permutation(m) if _ else np.argsort(np.argsort(-Q[:,0]))[np.argsort(np.argsort(Q[:,0]))] ; ch=True
        while ch:
            ch=False
            for i in range(m):
                d=G[i,p]+G[:,p[i]]-G[i,p[i]]-G[np.arange(m),p]      # change if i and j change over
                j=int(d.argmin())
                if d[j]<-1e-12: p[i],p[j]=p[j],p[i]; ch=True
        v=G[np.arange(m),p].sum()
        if best is None or v<best-1e-12: best=v
    return best
def rate(C,V,b,steps=6):
    """b seats for each way, all half taken: every state alike likely. The greatest rate at which an act that keeps number and direction can wear the push down (2 would be: turned over at every place)"""
    N=len(C); P=push(C); cl=collections.defaultdict(list)
    for s in itertools.product(range(2**b),repeat=N): k=[bin(x).count('1') for x in s]; cl[(sum(k),)+tuple(np.array(k)@V)].append(k)
    num=den=0.
    for g in cl.values(): Q=np.array(g)@P; den+=(Q**2).sum(); num+=assign(Q,steps) if len(g)>1 else (Q**2).sum()
    return 1-num/den
P=push(six); cl=collections.defaultdict(list)
for s in itertools.product((0,1),repeat=6): cl[(sum(s),)+tuple(np.array(s)@vec)].append(np.array(s)@P)
big=max(map(len,cl.values())); num=sum(min(sum(float(g[i]@g[p[i]]) for i in range(len(g))) for p in itertools.permutations(range(len(g)))) for g in cl.values()); den=sum(float(q@q) for g in cl.values() for q in g); r=1-num/den
print('1. six ways, one seat each, all pairings tried (at most %d states in a class): greatest rate %.4f, damping %.4f; by changing two over: %.4f; the register\'s own turn: 0.7500, %.4f'%(big,r,(1/r-.5)/8,rate(six,vec,1),(1/.75-.5)/8))
r=rate(six,vec,2,2); print('1. six ways, two seats each: a rate of %.4f is reached, damping %.4f'%(r,(1/r-.5)/8))
# own turn ("all of it", odd ones silent) with b seats for each way: rate, by numbers
def own(b,M=400000):
    k=rng.binomial(b,.5,(M,6)); a=k[:,:3]+k[:,3:]; P=push(six); Q=k@P; odd=a%2; one=odd.sum(1)==1; w=odd.argmax(1); q=k.copy()
    SW={0:(2,1,5,4),1:(0,5,2,3),2:(0,1,3,4)}
    for j in range(3):
        m=one&(w==j)
        for x,y in ((SW[j][0],SW[j][1]),(SW[j][2],SW[j][3])): q[m,x],q[m,y]=k[m,y],k[m,x]
    return 1-(Q*(q@P)).sum()/(Q**2).sum(),np.abs((q-k)@vec).sum(1).astype(bool).mean()
for b in (1,2,4,16): print('2. own turn, %d seats for each way: rate %.3f; the direction is not kept at %.3f of the places'%((b,)+own(b)))
def start(n,edges):
    A=np.zeros((n,n),int)
    for i,j in edges: A[i,j]=A[j,i]=1
    G=2*np.eye(n,dtype=int)-A; seen={tuple(int(i==j) for i in range(n)) for j in range(n)}; todo=list(seen)
    while todo:
        v=np.array(todo.pop())
        for a in range(n):
            w=v.copy(); w[a]-=int(G[a]@v); w=tuple(int(x) for x in w)
            if w not in seen: seen.add(w); todo.append(w)
    pos=sorted([v for v in seen if sum(v)>0],key=lambda v:(sum(v),v)); V=np.array(pos+[tuple(-x for x in v) for v in pos]); return G,V
G3,V3=start(3,[(0,1),(1,2)]); print('3. twelve ways, one seat each: a rate of %.4f is reached, in the mean over the sorts of push'%rate(V3@np.linalg.cholesky(G3/2.),V3,1,2))
