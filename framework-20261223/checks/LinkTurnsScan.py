"""A link turns what is at its two ends (CHAIN step 258). Agent-written, Dec 31, 2026.
The net of triangles, six ways, at most one thing for each way at a place. A link w joins p and p + w. Its turn: each thing at p or at p + w whose way is other to w changes it, a to a - (a.w) w, the register's turn in whole numbers (step 218); what is silent to w stays. It turns if the parts of the ways along w add up to nothing over both ends, for then their sum stays. In a beat each link turns once, one row of links after the other, on each row first the even links and then the odd ones. Then each thing goes one link along its way.
1. Two things: which hold together? 2. Bodies of 3, 4 and 5 things that start on 7 places next to each other, not all one way; one body: it does not fall into groups that never touch. 3. A pair in a crowd: how long? 4. Sums over single things that last for ever on a ring net, in the mean, for the act at a place of step 230 and for links. 5. Small waves in the mean, half full: speed, and how fast lowered (x k^2), the order of the rows turning round from beat to beat. 6. Whole crowds, half full, 96 by 96, 12 runs: a stream and a sound of +- 0.2."""
import numpy as np, itertools, collections
from multiprocessing import Pool
W=[(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]; sq=lambda a,b:a*a-a*b+b*b
sg=lambda i,j:{1:1,5:1,2:-1,4:-1}.get((i-j)%6,0)            # way i along link j: +1, -1, or silent
T=[[{1:(j+2)%6,2:(j+1)%6,5:(j+4)%6,4:(j+5)%6}.get((i-j)%6,i) for i in range(6)] for j in range(3)]
for j in range(3):                                            # the turn by w=W[j]: a goes to a - (a.w) w
    for i in range(6): assert W[T[j][i]]==(W[i][0]-sg(i,j)*W[j][0],W[i][1]-sg(i,j)*W[j][1])
def links(st,order=(0,1,2)):
    for j in order:
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in st:
                k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            st={(x,y,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (x,y,i) for g in at.values() for x,y,i in g}
    return st
go=lambda st:{(x+W[i][0],y+W[i][1],i) for x,y,i in st}
width=lambda st:max(sq(a[0]-b[0],a[1]-b[1]) for a in st for b in st)**.5
h=3**.5/2; C=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); B=np.array([(1,0),(-.5,h)])      # place (x,y) is at x B0 + y B1
assert all(np.allclose(np.array(W[i])@B,C[i]) for i in range(6))
bits=((np.arange(4096)[:,None]>>np.arange(12))&1)
def J(j,d=.5):
    s=np.array([sg(i,j) for i in range(6)]*2); on=bits@s==0; new=bits.copy(); P=[T[j][i] for i in range(6)]; P=P+[6+z for z in P]; new[:,P]=bits; ch=np.where(on[:,None],new-bits,0); n=bits.sum(1); p=d**n*(1-d)**(12-n)
    return (ch*p[:,None]).T@((bits-d)/(d*(1-d)))
def beat(k,Js,order=(0,1,2),place=None,F=(0,0,0)):
    """one beat in the mean, each seat by itself, cell of 2 x 2 places; k as a wave in the plane"""
    ix=lambda x,y,i:(x%2)*12+(y%2)*6+i; U=np.eye(24,dtype=complex)
    if place is not None: U=np.kron(np.eye(4),np.eye(6)+place)@U
    for j in order:
        w=np.exp(1j*(C[j]@k))
        for par in (F[j],1-F[j]):
            M=np.eye(24,dtype=complex); c=1 if j==2 else 0
            for x in (0,1):
                for y in (0,1):
                    if ((x,y)[c]-par)%2: continue
                    p=[ix(x,y,i) for i in range(6)]; q=[ix(x+W[j][0],y+W[j][1],i) for i in range(6)]
                    M[np.ix_(p,p)]+=Js[j][:6,:6]; M[np.ix_(p,q)]+=Js[j][:6,6:]*w; M[np.ix_(q,p)]+=Js[j][6:,:6]/w; M[np.ix_(q,q)]+=Js[j][6:,6:]
            U=M@U
    G=np.zeros((24,24),complex)
    for x in (0,1):
        for y in (0,1):
            for i in range(6): G[ix(x,y,i),ix(x-W[i][0],y-W[i][1],i)]=np.exp(-1j*(C[i]@k))
    return G@U
rng=np.random.default_rng(7); HEX=[(0,0)]+W
def anyorder(st):          # each link once in a beat, all links near the things, in an order drawn by chance
    L={((x-W[j][0]*e,y-W[j][1]*e),j) for x,y,i in st for j in range(3) for e in (0,1)}; L=sorted(L); rng.shuffle(L); L=[((int(a[0][0]),int(a[0][1])),int(a[1])) if not isinstance(a[0],tuple) else a for a in L]
    for (p,j) in L:
        q=(p[0]+W[j][0],p[1]+W[j][1]); g=[z for z in st if (z[0],z[1]) in (p,q)]
        if g and sum(sg(z[2],j) for z in g)==0: st=(st-set(g))|{(x,y,T[j][i]) for x,y,i in g}
    return st
def moved(s,t):            # is t the state s moved on by a step? which
    a,b=min(s),min(t); d=(b[0]-a[0],b[1]-a[1]); return d if {(x+d[0],y+d[1],i) for x,y,i in s}==t else None
def body(s,law,N,far=6):
    t=s
    for n in range(N):
        t=go(law(t))
        if width(t)>far: return None
    return t
cells=[(x,y,i) for x,y in HEX for i in range(6)]
def one(s,N=24):          # is it one body, or groups that never touch each other?
    L=sorted(s); full=[s]
    for n in range(N): full.append(go(links(full[-1])))
    for m in range(1,1<<(len(L)-1)):
        A={L[i] for i in range(len(L)) if m>>i&1}; B=s-A; ok=True
        for n in range(N):
            A=go(links(A)); B=go(links(B))
            if A|B!=full[n+1] or len(A|B)<len(L): ok=False; break
        if ok: return False
    return True
def search(a):          # all starts of n things whose first is cells[i]
    n,i=a; R=[]
    for q in itertools.combinations(cells[i+1:],n-1):
        q=(cells[i],)+q
        if len({z[2] for z in q})==1: continue
        s=set(q)
        if body(s,links,40) is None or not one(s): continue
        t=s; back=0
        for k in range(1,61):
            t=go(links(t))
            if k%2==0 and moved(s,t) is not None: back=k; break
        v=(sum(W[z[2]][0] for z in q),sum(W[z[2]][1] for z in q)); R.append((round(sq(*v)**.5/n,3),back,q))
    return R
RING=24
def beatd(D):
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for z in D: g=(z[0],z[1]) if z[c]%2==par else ((z[0]-W[j][0])%RING,(z[1]-W[j][1])%RING); at[g].append(z)
            N={}
            for g in at.values():
                turn=sum(sg(z[2],j) for z in g)==0
                for z in g: N[(z[0],z[1],T[j][z[2]] if turn else z[2])]=D[z]
            D=N
    return {((x+W[i][0])%RING,(y+W[i][1])%RING,i):n for (x,y,i),n in D.items()}
near=lambda a,b: sq((a[0]-b[0]+RING//2)%RING-RING//2,(a[1]-b[1]+RING//2)%RING-RING//2)
# own turn at a place (step 230): one meaning once, one twice, one not at all
def own(s):
    odd=[i for i in range(3) if (s>>i&1)+(s>>i+3&1)==1]
    if len(odd)!=1: return s
    i=odd[0]; j,k=[x for x in range(3) if x!=i]; f=[z for z in (j,k) if s>>z&1]
    if len(f)!=1: return s
    z=k if f[0]==j else j; return s&((1<<i)|(1<<i+3))|(1<<z)|(1<<z+3)
OWN=np.array([own(s) for s in range(64)],np.uint8); b6=((np.arange(64)[:,None]>>np.arange(6))&1); JO=((b6[OWN]-b6).T@((b6-.5)/.25))/64
JL=[J(j) for j in range(3)]; none=[np.zeros((12,12))]*3
def lasting(L,Js,place=None):
    n=0
    for a in range(L//2):
        for b in range(L//2): k=np.linalg.solve(B,2*np.pi*np.array([a,b])/L); n+=int((abs(abs(np.linalg.eigvals(beat(k,Js,place=place)))-1)<1e-8).sum())
    return n
TAB=[]
for j in range(3):
    b=((np.arange(4096)[:,None]>>np.arange(12))&1); s=b@np.array([sg(i,j) for i in range(6)]*2); P=[T[j][i] for i in range(6)]; P=P+[6+z for z in P]; new=b.copy(); new[:,P]=b; TAB.append(np.where(s==0,(new<<np.arange(12)).sum(1),np.arange(4096)).astype(np.uint16))
def step(x,law,order):
    if 'place' in law: x=OWN[x]
    if 'links' in law:
        for j in order:
            for par in (0,1):
                q=np.roll(x,(-W[j][0],-W[j][1]),(-2,-1)); z=TAB[j][x.astype(np.uint16)|(q.astype(np.uint16)<<6)]; L=x.shape[-1]; m=(np.arange(L)%2==par); m=m[None,None,:] if j==2 else m[None,:,None]
                x=np.where(m,(z&63).astype(np.uint8),x); back=np.roll((z>>6).astype(np.uint8),(W[j][0],W[j][1]),(-2,-1)); mb=(~m) ; x=np.where(mb,back,x)
    y=np.zeros_like(x)
    for i in range(6): y|=np.roll(x&(1<<i),W[i],(-2,-1))
    return y
def ringbeat(st,L):
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (a,b,i) in st:
                k=(a,b); g=k if k[c]%2==par else ((a-W[j][0])%L,(b-W[j][1])%L); at[g].append((a,b,i))
            st={(a,b,T[j][i]) if sum(sg(z[2],j) for z in g)==0 else (a,b,i) for g in at.values() for a,b,i in g}
    return {((a+W[i][0])%L,(b+W[i][1])%L,i) for a,b,i in st}
def ripple(L,m,law,kind,T,runs,seed,eps=.2):
    rng=np.random.default_rng(seed); k=np.linalg.solve(B,2*np.pi*np.array(m)/L); u=k/np.linalg.norm(k); e=np.array([-u[1],u[0]]) if kind=='stream' else None
    X,Y=np.meshgrid(np.arange(L),np.arange(L),indexing='ij'); cs=np.cos(2*np.pi*(m[0]*X+m[1]*Y)/L); g=C@e if kind=='stream' else np.ones(6); x=np.zeros((runs,L,L),np.uint8)
    for i in range(6): x|=((rng.random(x.shape)<.5+eps*g[i]*cs).astype(np.uint8)<<i)
    G=np.array([sum(g[i] for i in range(6) if s>>i&1) for s in range(64)]); y=[]
    for t in range(T+1):
        y.append((G[x]*cs).mean()); x=step(x,law,[(0,1,2),(1,2,0),(2,0,1)][t%3])
    return np.array(y)/y[0],np.linalg.norm(k)
if __name__=='__main__':
    two=[(p,a,b) for p in HEX for a in range(6) for b in range(6) if a!=b and (p!=(0,0) or a<b)]; h=[]
    for p,a,b in two:
        s={(0,0,a),(*p,b)}
        if body(s,links,60): h.append((p,a,b,moved(s,go(links(go(links(s))))),all(body(s,anyorder,60) for _ in range(5))))
    print('1. two things, ways not the same, all %d starts at one place or side by side: %d hold; after 2 beats the same, moved by the sum of the two ways: %d; with the links in any order by chance too: %d; the two ways 60 degrees apart: %d'%(len(two),len(h),sum(m==(W[a][0]+W[b][0],W[a][1]+W[b][1]) for p,a,b,m,_ in h),sum(o for *_,o in h),sum((a-b)%6 in (1,5) for p,a,b,_,_ in h)))
    with Pool() as pool:
        for n in (3,4,5):
            R=sum(pool.map(search,[(n,i) for i in range(len(cells))],1),[]); print('2. %d things: starts that are one body %d; by speed in links a beat: %s; the same again, moved on, after so many beats: %s; also with the links in any order by chance: %d%s'%(n,len(R),dict(sorted(collections.Counter(z[0] for z in R).items())),dict(collections.Counter(z[1] for z in R)),sum(all(body(set(z[2]),anyorder,60) is not None for _ in range(5)) for z in R),'; one of them '+str(R[0][2]) if R else ''))
    rng=np.random.default_rng(3)
    for d in (0,.01,.03,.1):
        lives=[]
        for run in range(60 if d else 3):
            D={(x,y,i):0 for x in range(RING) for y in range(RING) for i in range(6) if rng.random()<d}; D[(5,5,0)]=1; D[(5,5,1)]=2; t=0
            while t<400:
                D=beatd(D); t+=1; p=[z for z in D if D[z]]
                if near(*p)>1: break
            lives.append(t)
        print('3. a pair in a crowd, seats filled by %.2f: things for each place %.2f, beats till the two are more than a link apart: median %d, longest %d (stopped at 400)'%(d,6*d,np.median(lives),max(lives)))
    for L in (6,8,10,12): print('4. sums over single things that last, ring net %d by %d: act at a place only (step 230) %d | links only %d | both %d'%(L,L,lasting(L,none,JO),lasting(L,JL),lasting(L,JL,JO)),flush=True)
    R=[]
    for deg in range(0,180,5):
        k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); z=1j*np.log(np.linalg.eigvals(beat(k,JL))); z=z[np.argsort(abs(z))][:4]; q=max(z,key=lambda a:a.real); R.append((q.real/.02,-q.imag/.02**2))
    print('5. always the same order of the three rows, 36 directions: sound speed %.4f to %.4f, lowered %.3f to %.3f'%(min(a for a,b in R),max(a for a,b in R),min(b for a,b in R),max(b for a,b in R)))
    print('5. order of the three rows of links turning round from beat to beat, 3 beats:')
    for deg in (0,15,30,45,60,90):
        k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); U=beat(k,JL,(2,0,1))@beat(k,JL,(1,2,0))@beat(k,JL,(0,1,2)); z=1j*np.log(np.linalg.eigvals(U))/3; z=z[np.argsort(abs(z))][:4]; print('  %3d:'%deg,' | '.join('speed %+.4f lowered %.4f'%(a.real/.02,-a.imag/.02**2) for a in sorted(z,key=lambda a:a.real)))
    R=[]
    for deg in (0,10,20,30,60,90):
        k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); U=sum(beat(k,JL,o,None,F) for o in itertools.permutations((0,1,2)) for F in itertools.product((0,1),repeat=3))/48; z=1j*np.log(np.linalg.eigvals(U)); z=z[np.argsort(abs(z))][:4]; R.append((max(-a.imag for a in z if a.real/.02>.5)/.02**2,min(-a.imag for a in z if abs(a.real/.02)<.1)/.02**2))
    print('5. the order of the rows, and which links of a row go first, by chance at each beat, 6 directions: sound lowered %.4f to %.4f, stream %.4f to %.4f'%(min(a for a,b in R),max(a for a,b in R),min(b for a,b in R),max(b for a,b in R)))
    rng=np.random.default_rng(1); x=rng.integers(0,64,(1,12,12)).astype(np.uint8); st={(a,b,i) for a in range(12) for b in range(12) for i in range(6) if x[0,a,b]>>i&1}
    same=True
    for t in range(30): x=step(x,'links',(0,1,2)); st=ringbeat(st,12); same&={(a,b,i) for a in range(12) for b in range(12) for i in range(6) if x[0,a,b]>>i&1}==st
    print('6. fast and plain runs the same, 30 beats:',same)
    for law in ('place','links','place and links'):
        for m in ((3,0),(2,-2),(1,1)):
            y,k=ripple(96,m,law,'stream',160,12,3); s,ks=ripple(96,m,law,'sound',160,12,4)
            w=np.arange(161); best=min(((np.exp(-g*w)*(np.cos(o*w)+g/o*np.sin(o*w))-s)@(np.exp(-g*w)*(np.cos(o*w)+g/o*np.sin(o*w))-s),o,g) for o in np.linspace(.5*ks,.9*ks,81) for g in np.linspace(0,.5*ks*ks,51))
            print('6. %s, wave %s, %.0f links long: stream left after 40, 80, 160 beats %.2f %.2f %.2f, lowered %.3f | sound speed %.3f lowered %.3f'%(law,m,2*np.pi/k,y[40],y[80],y[160],-np.log(max(y[60],1e-3))/60/k**2,best[1]/ks,best[2]/ks**2),flush=True)
