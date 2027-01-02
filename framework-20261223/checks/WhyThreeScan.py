"""Why three directions, and why a partner? (CHAIN step 506) Agent-written, Jan 2, 2027. Proofs: WhyThree.lean.
Each place has n points, and the law is the same at each place. A step in one direction takes the points of a place to those of the next by a table B, and what stays in the place goes by a table J. Here the tables swap points, with signs.
1. All such swaps for places of 1 to 6 points. Steps: B is its own mirror, so that what is the same everywhere is left alone. Kept: J is minus its mirror, as links in the place have it. What are the largest sets of steps and kept things, each two other?
2. The net with four points in a place, three directions, and the two kept things with weights m1 and m2. Is E^2 = the sum of 4 sin^2 k, and m1^2 + m2^2, for each wave? Is the slant gone? Does one link turned always lower the number of ways?
3. Without the two kept things: does the round leave J K, the i of the place, alone? And with one of them?"""
import itertools, math
import numpy as np
def swaps(n):
    steps=[]; kept=[]
    for p in itertools.permutations(range(n)):
        if any(p[p[i]]!=i for i in range(n)): continue
        for s in itertools.product((1,-1),repeat=n):
            M=np.zeros((n,n),int)
            for i in range(n): M[i,p[i]]=s[i]
            if (M.T==M).all(): steps.append(M)
            elif (M.T==-M).all(): kept.append(M)
    return steps,kept
def sets(n,only_steps=False): # all sets of things each two other that can not be made larger
    steps,kept=swaps(n); V=[(1,m) for m in steps]+([] if only_steps else [(0,m) for m in kept]); N=len(V); F=np.array([m.ravel() for _,m in V]); A=[0]*N
    T=np.array([m for _,m in V])
    for i in range(N):
        z=np.abs(np.einsum('ab,jbc->jac',T[i],T)+np.einsum('jab,bc->jac',T,T[i])).sum((1,2)); A[i]=sum(1<<int(j) for j in np.nonzero(z==0)[0])
    full={}
    def bk(R,P,X):
        if not P and not X: k=(sum(V[i][0] for i in R),sum(1-V[i][0] for i in R)); full[k]=full.get(k,0)+1; return
        u=max((i for i in range(N) if (P|X)>>i&1),key=lambda i: bin(P&A[i]).count('1')); Q=P&~A[u]
        while Q:
            i=(Q&-Q).bit_length()-1; bk(R+[i],P&A[i],X&A[i]); P&=~(1<<i); X|=1<<i; Q&=Q-1
    bk([],(1<<N)-1,0); return len(steps),len(kept),full
five=[np.array(x) for x in ([[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]],[[0,1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,-1,0]],[[1,0,0,0],[0,-1,0,0],[0,0,-1,0],[0,0,0,1]],[[0,0,1,0],[0,0,0,1],[-1,0,0,0],[0,-1,0,0]],[[0,1,0,0],[-1,0,0,0],[0,0,0,-1],[0,0,1,0]])] # as in WhyThree.five
def net(L,m1,m2): # closed; going all the way round turns the sign (step 494)
    P=list(itertools.product(range(L),repeat=3)); at={p:i for i,p in enumerate(P)}; A=np.zeros((4*len(P),)*2)
    for p in P:
        i=at[p]; A[4*i:4*i+4,4*i:4*i+4]+=m1*five[3]+m2*five[4]
        for d in range(3):
            j=at[p[:d]+((p[d]+1)%L,)+p[d+1:]]; s=-1 if p[d]==L-1 else 1; A[4*i:4*i+4,4*j:4*j+4]+=s*five[d]; A[4*j:4*j+4,4*i:4*i+4]-=s*five[d].T
    return P,A
if __name__=='__main__':
    for n in range(1,6):
        a,b,f=sets(n); print('1.',n,'point(s) in a place : tables for steps',a,', for kept things',b,'; largest sets, as (steps, kept) : how many',dict(sorted(f.items(),reverse=True)))
    a,b,f=sets(6,True); print('1. 6 points : tables for steps',a,'; most steps each two other',max(k[0] for k in f))
    L=6
    for m1,m2 in ((0,0),(.5,0),(.3,.4)):
        P,A=net(L,m1,m2); assert (A==-A.T).all(); E=np.sort(np.abs(np.linalg.eigvalsh(1j*A))); w=np.sort([math.sqrt(sum(4*math.sin(x)**2 for x in k)+m1*m1+m2*m2) for k in itertools.product([(j+.5)*2*math.pi/L for j in range(L)],repeat=3) for _ in range(4)]); A2=A@A
        slant=max(abs(A2[4*i:4*i+4,4*j:4*j+4]).max() for i,p in enumerate(P) for j,q in enumerate(P) if sum(x!=y for x,y in zip(p,q))>=2); O=np.linalg.solve(np.eye(len(A))-A,np.eye(len(A))+A); I=np.kron(np.eye(len(P)),five[3]@five[4])
        print('2. four points in a place, three directions, m1 =',m1,', m2 =',m2,': every wave has E^2 = p^2 + m1^2 + m2^2',bool(abs(E-w).max()<1e-12),', slant gone',bool(slant<1e-12),'; 3. the round leaves the i of the place alone',bool(abs(O@I-I@O).max()<1e-9))
    P,A=net(4,1,0); top=np.linalg.slogdet(np.eye(len(A))+A)[1]; r=[]
    for i,j in zip(*np.nonzero(np.triu(A))):
        if i<8: B=A.copy(); B[i,j]*=-1; B[j,i]*=-1; r.append(math.exp(np.linalg.slogdet(np.eye(len(A))+B)[1]-top))
    print('2. one link turned, all links of two places tried',len(r),': the number of ways falls to',round(min(r),3),'to',round(max(r),3),'of what it was')
