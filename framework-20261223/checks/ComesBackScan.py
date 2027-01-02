"""The best nets are small, and all comes back (CHAIN step 626). Agent-written, Jan 2, 2027. Proof: ComesBack.lean.
Nothing is there at first but points, and each point has links that count k in all (the sum of the squares of its row). Which net has the most ways (step 478)? No net of places is put in.
1. Three links at each point, each of count 1. Start with links and signs drawn by lot for 8, 12, 16 and 24 points. Change two links at a time, or a sign, and keep what has more ways, with a little less now and then. What comes out: how near to the bound (1 + k) for two points, and what are the pieces that hang together?
2. Nets that are large, with the same count for each point: the net of three ties and the net of six links, each link of the second with the square 1/2. How many ways for each point, beside the bound?
3. Does all come back? For a thing that starts at one point: the share that is at the same point again after 1, 2, 3, ... rounds, for the small cube, and the greatest such share in later and later rounds for closed nets of six links with 4 to 64 places each way."""
import itertools, math, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from SameCubeScan import closed
ways=lambda A: np.linalg.slogdet(np.eye(len(A))+A)[1]/len(A)
def pieces(A):
    left=set(range(len(A))); out=[]
    while left:
        Z=[left.pop()]; c=set(Z)
        while Z:
            for j in np.nonzero(A[Z.pop()])[0]:
                if int(j) in left: left.remove(int(j)); c.add(int(j)); Z.append(int(j))
        out.append(len(c))
    return sorted(out)
def settle(n,seed,rounds):
    rng=np.random.default_rng(seed)
    while True: # a net with three links at each point, by lot
        h=rng.permutation(np.repeat(np.arange(n),3)).reshape(-1,2)
        if all(a!=b for a,b in h) and len({frozenset(x) for x in h.tolist()})==len(h): break
    A=np.zeros((n,n))
    for a,b in h: s=rng.choice([1,-1]); A[a,b]=s; A[b,a]=-s
    w=ways(A); best=(w,A.copy())
    for t in range(rounds):
        T=.06*(1-t/rounds)**2+1e-6; B=A.copy()
        if rng.random()<.5:
            i,j=np.nonzero(np.triu(A)); x,y=rng.choice(len(i),2,replace=False); a,b,c,d=i[x],j[x],i[y],j[y]
            if rng.random()<.5: c,d=d,c
            if len({a,b,c,d})<4 or A[a,c] or A[b,d]: continue
            B[a,b]=B[b,a]=B[c,d]=B[d,c]=0; s,r=rng.choice([1,-1],2); B[a,c]=s; B[c,a]=-s; B[b,d]=r; B[d,b]=-r
        else: i,j=np.nonzero(A); x=rng.integers(len(i)); B[i[x],j[x]]*=-1; B[j[x],i[x]]*=-1
        v=ways(B)
        if v>w or rng.random()<math.exp((v-w)*n/8/T): A,w=B,v
        if w>best[0]+1e-12: best=(w,A.copy())
    return best
def back(n,rounds): # six links with the signs of a winning ring: the share that is back after each round, from all waves. A wave has E^2 = 4 (sum of sin^2), and the round turns it by 2 arctan E, forth or back
    k=2*np.pi*np.arange(n)/n; e=4*np.sin(k)**2; E=np.sqrt(e[:,None,None]+e[None,:,None]+e[None,None,:]).ravel(); th=2*np.arctan(E); return [float(np.cos(t*th).mean()**2) for t in range(rounds)]
if __name__=='__main__':
    top=math.log(4)/2
    for n,tries,r in ((8,3,4000),(12,4,90000),(16,3,160000)):
        R=sorted((settle(n,40+10*n+i,r) for i in range(tries)),key=lambda x:-x[0]); print('1.',n,'points, three links each : logarithm of the ways for each point, by try',[round(float(x[0]),4) for x in R],'; the bound',round(top,4),'; pieces of the best',pieces(R[0][1]),'; two steps lead only back',bool(np.allclose(R[0][1]@R[0][1],-3*np.eye(n))))
    k=2*np.pi*(np.arange(64)+.5)/64; s=np.sin(k)**2; e=(s[:,None,None]+s[None,:,None]+s[None,None,:]); print('2. links that count 3 for each point : the net of three ties',round(float(ways(closed(6,[1]))),4),', six links of square 1/2',round(float(np.log1p(2*e).mean()/2),4),', the bound',round(top,4),'; links that count 6 : six links of 1',round(float(np.log1p(4*e).mean()/2),4),', the bound',round(math.log(7)/2,4))
    out=[]
    for d,m in ((1,4096),(2,512),(3,64),(4,24),(5,12),(6,8)): x=np.sin(2*np.pi*(np.arange(m)+.5)/m)**2; e=sum(np.meshgrid(*[x]*d,indexing='ij')); out.append((d,round(top-float(np.log1p(2*3/d*e).mean()/2),4)))
    print('   nets of places in d directions, links that count 3 for each point : how much the logarithm is below the bound',out)
    A=np.zeros((8,8))
    for u in range(8):
        for b in range(3):
            if not u>>b&1: s=(-1)**bin(u&((1<<b)-1)).count('1'); A[u,u|1<<b]=s; A[u|1<<b,u]=-s
    Q=np.linalg.solve(np.eye(8)-A,np.eye(8)+A); P=np.eye(8); row=[]
    for t in range(7): row.append(round(float(P[0,0]**2),3)); P=P@Q
    print('3. the small cube, share back after 0 to 6 rounds',row)
    for n in (4,8,16,32,64): b=back(n,121); print('   six links,',n,'places each way : greatest share back in rounds 1 to 10, 11 to 20, 21 to 40, 41 to 80 and 81 to 120',[round(max(b[x:y+1]),4) for x,y in ((1,10),(11,20),(21,40),(41,80),(81,120))])
