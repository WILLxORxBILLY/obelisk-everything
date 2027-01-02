"""To go on is to do the same again (CHAIN step 650). Agent-written, Jan 2, 2027. Proof: SameAgain.lean.
Nothing is put in but steps that can be done at each place, forth and back, three of them, so six links at each place. Places are what rows of steps lead to.
1. Open, all rows lead to new places but for the order of the steps. In which pairs is the other order the same, and in which is it minus the same? All 8 choices: the logarithm of the ways for each place, and the smallest E over all waves (0: some wave stands still, and long waves near it go as light does).
2. With a relation besides, a row that leads back: the third step is the first and then the second back (the flat net of triangles, an odd ring), or that only for each step done twice, with a minus and with a plus (the Finster session's net that is closed up along its slant). And each step done twice leads back (all rolled up). Ways and smallest E.
3. All ways to close up by one row in which each step is done an even number of times, a^2i b^2j c^2k, with up to 12 steps in all, and with plus and with minus. With plus a wave stands still, with minus none does. Is there one with plus that has as many ways as the open net?
4. By the table of a closed net: is what is left over two links just to do the same twice? And how many places are r steps away in the open net, for r = 1 to 8?"""
import itertools, math
import numpy as np
n=32; x=2*np.pi*(np.arange(n)+.5)/n
PAULI=[np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
def signs(o): # three tables u with u_i u_j = o_ij u_j u_i, squares 1, as products of small ones: one pair of small tables for each two steps
    T=[]
    for i in range(3):
        k=np.eye(1)
        for m,(a,b) in enumerate(((0,1),(0,2),(1,2))): k=np.kron(k,np.eye(2) if o[m]==1 or i not in (a,b) else PAULI[1] if i==a else PAULI[3])
        T.append(k)
    return T
def net(o,waves): # all E of A = sum of (u z - 1 / (u z)), with z = exp(i k) for each step and wave
    U=signs(o); H=sum(2*np.sin(w)[:,None,None]*u for w,u in zip(waves,U)); return np.linalg.eigvalsh(H)
if __name__=='__main__':
    K=np.array(np.meshgrid(x,x,x,indexing='ij')).reshape(3,-1); rows=[]
    for o in itertools.product((1,-1),repeat=3): E=net(o,K); rows.append((round(float(np.log1p(E**2).mean()/2),4),o))
    print('1. open, signs of the other order for (first, second), (first, third), (second, third), by ways',sorted(rows,reverse=True))
    K0=np.array(np.meshgrid(*[2*np.pi*np.arange(16)/16]*3,indexing='ij')).reshape(3,-1); print('   smallest E with all minus',round(float(abs(net((-1,-1,-1),K0)).min()),4))
    m=720; p,q=np.meshgrid(*[2*np.pi*(np.arange(m))/m]*2,indexing='ij'); f=lambda third: 4*np.sin(p)**2+4*np.sin(q)**2+third
    for nm,t in (('triangles, c = a b^-1',4*np.cos(p-q)**2),('c c a a b b = -1, closed up along the slant',4*np.cos(p+q)**2),('c c a a b b = 1, the same with a plus',4*np.sin(p+q)**2)): E=f(t); print('2.',nm,': ways',round(float(np.log1p(E).mean()/2),4),', smallest E',round(float(np.sqrt(E.min())),4))
    print('   all rolled up : ways',round(math.log(7)/2,4),', smallest E',round(math.sqrt(6),4))
    n=48; seen=[]
    for i,j,k in itertools.product(range(-6,7),repeat=3):
        l=2*(abs(i)+abs(j)+abs(k)); g=math.gcd(math.gcd(i,j),k)
        if not l or l>12 or sorted((abs(i),abs(j),abs(k)))!=[abs(i),abs(j),abs(k)] or min(i,j,k)<0: continue
        for s in (1,-1): # waves with 2 (i p + j q + k r) = 0 or pi, by once round: k is the largest and not 0. For each p and q all r that fit
            P,Q=np.meshgrid(*[2*np.pi*(np.arange(n)+.5)/n]*2,indexing='ij'); E=np.concatenate([(4*np.sin(P)**2+4*np.sin(Q)**2+4*np.sin(((0 if s==1 else np.pi)+2*np.pi*m-2*i*P-2*j*Q)/(2*k))**2).ravel() for m in range(k)]); P,Q=np.meshgrid(*[2*np.pi*np.arange(n)/n]*2,indexing='ij'); Z=min(float((4*np.sin(P)**2+4*np.sin(Q)**2+4*np.sin(((0 if s==1 else np.pi)+2*np.pi*m-2*i*P-2*j*Q)/(2*k))**2).min()) for m in range(k)); seen.append((s,l,(2*i,2*j,2*k),round(float(np.log1p(E).mean()/2),5),round(math.sqrt(max(Z,0)),2)))
    plus=[x for x in seen if x[0]==1]; minus=[x for x in seen if x[0]==-1]; op=round(float(np.log1p(4*(np.sin(K)**2).sum(0)).mean()/2),5)
    print('3. closed up by one row, kinds',len(plus),'; open net',op,'; with plus : most ways',max(plus,key=lambda x:x[3])[2:],', fewest',min(plus,key=lambda x:x[3])[2:],', fewer than the open net in all',all(x[3]<op+1e-9 for x in plus),', a wave stands still in all',all(x[4]==0 for x in plus),'; with minus : most',max(minus,key=lambda x:x[3])[2:],', fewest',min(minus,key=lambda x:x[3])[2:],', none stands still',all(x[4]>0 for x in minus))
    L=6; X=np.array(list(itertools.product(range(L),repeat=3))); N=len(X); w=np.array([L*L,L,1]); S=[]
    for i in range(3): Y=X.copy(); Y[:,i]=(Y[:,i]+1)%L; s=np.zeros((N,N)); s[Y@w,X@w]=(-1.)**X[:,:i].sum(1); S.append(s)
    A=sum(s-s.T for s in S); T=sum(s@s+s.T@s.T for s in S)-6*np.eye(N); ball={(0,0,0)}; Z=[(0,0,0)]; out=[]
    for _ in range(8): Z=list({tuple(a+e*(j==i) for j,a in enumerate(u)) for u in Z for i in range(3) for e in (1,-1)}-ball); ball|=set(Z); out.append(len(Z))
    print('4. each two steps other',all(np.allclose(a@b,-b@a) for a,b in itertools.combinations(S,2)),'; over two links only the same twice is left',bool(np.allclose(A@A,T)),'; places 1, 2, ... steps away',out)
