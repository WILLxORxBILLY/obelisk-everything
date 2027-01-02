"""Is light in the net? (CHAIN step 526) Agent-written, Jan 2, 2027. Proof: Light.lean.
1. Take a net of cubes with its places, links, squares and cubes, and a number on each. Is the table "each to what it borders, and back with a minus" the same as the table of the net of step 490 with the best signs, if the points of that net are read as places, links, squares and cubes?
2. For a wave of any direction: which of the eight numbers of a cell go as light, with nothing on places and cubes and no ends? How many kinds, at what speed, and do they stand square to the way and to each other?
3. A place begins to give out, little by little, till it is 1 in each round after six. What goes over the links at a distance r, times 4 pi r^2, before and after the news comes? The news goes 4 points in each round.
4. Turn the whole net of step 490 by a quarter about a place, cells and all. Are four of them 1 or -1? Do half turns about two directions change places with a minus (step 514)?
5. Lincoln's attack on step 522: each link by itself passes on a share c of the difference. What is left of the spread after 100 rounds?"""
import itertools, math
import numpy as np
import numpy.fft as ft
def cells(n): # an open box of cells, centers at whole numbers -n..n; an odd number in a direction means: it reaches along it. Table by the rule of borders
    P=list(itertools.product(range(-n,n+1),repeat=3)); at={p:i for i,p in enumerate(P)}; B=np.zeros((len(P),)*2)
    for p in P:
        along=[d for d in range(3) if p[d]%2]
        for k,d in enumerate(along): # the border of a cell: its two ends along d, with the sign (-1)^k
            for e in (1,-1):
                q=p[:d]+(p[d]+e,)+p[d+1:]
                if q in at: B[at[q],at[p]]+=e*(-1)**k
    return P,at,B
def winning(P,at): # the net of step 490 with the best signs
    A=np.zeros((len(P),)*2)
    for p in P:
        for d in range(3):
            q=p[:d]+(p[d]+1,)+p[d+1:]
            if q in at: s=(-1)**(sum(p[:d])%2); A[at[p],at[q]]=s; A[at[q],at[p]]=-s
    return A
def quarter(P,at,a,b): # direction a goes to b, and b to minus a; a cell keeps the order of its directions, with the sign that this costs
    T=np.zeros((len(P),)*2)
    for p in P:
        q=list(p); q[b]=p[a]; q[a]=-p[b]; along=[d for d in range(3) if p[d]%2]; to=[b if d==a else a if d==b else d for d in along]; s=-1 if b in along else 1
        for i in range(len(to)):
            for j in range(i): s*=-1 if to[j]>to[i] else 1
        T[at[tuple(q)],at[p]]=s
    return T
if __name__=='__main__':
    P,at,B=cells(2); A=winning(P,at); kinds=[sum(1 for p in P if sum(x%2 for x in p)==k) for k in range(4)]; print('1. a box with',kinds,'places, links, squares, cubes : a border has no border',not (B@B).any(),'; its table is that of the net with the best signs',bool((B-B.T==A).all() or (B.T-B==A).all()))
    rng=np.random.default_rng(9); C=list(itertools.product((0,1),repeat=3)); low=[i for i,c in enumerate(C) if sum(c)==1]; sq=[i for i,c in enumerate(C) if sum(c)==2]; out=[]
    for size in (1e-3,1e-3,.7,1.9):
        k=rng.normal(size=3); k*=size/np.linalg.norm(k); M=np.zeros((8,8),complex)
        for i,c in enumerate(C):
            for d in range(3): M[i,C.index(c[:d]+(1-c[d],)+c[d+1:])]+=(-1)**sum(c[:d])*(np.exp(1j*k[d])-np.exp(-1j*k[d]))
        w,V=np.linalg.eigh(-1j*M); E=2*math.sqrt(sum(np.sin(k)**2)); rows=[i for i in range(8) if sum(C[i]) in (0,3)]; N=np.vstack([np.eye(8)[rows],M[rows]]); u,s,vh=np.linalg.svd(N); light=vh[(s>1e-9*max(1,s[0])).sum():].conj().T # nothing on places and cubes, and no ends
        H=light.conj().T@(-1j*M)@light; l,W=np.linalg.eigh(H); stays=abs((-1j*M)@light-light@H).max()<1e-9; o=[]
        if size<.01:
            n=np.sin(k)/np.linalg.norm(np.sin(k))
            for j in (2,3):
                v=light@W[:,j]; e=np.array([v[C.index(tuple(int(d==a) for d in range(3)))] for a in range(3)]); b=np.array([v[C.index(tuple(int(d!=a) for d in range(3)))]*(-1)**a for a in range(3)]); o.append((round(float(abs(e@n)),3),round(float(abs(b@n)),3),round(float(np.linalg.norm(e)/np.linalg.norm(b)),3),round(float(abs(np.vdot(b,np.cross(n,e)))/np.linalg.norm(e)/np.linalg.norm(b)),3)))
        out.append((round(size,3),light.shape[1],bool(stays),bool(np.allclose(l,[-E,-E,E,E])),o))
    print('2. (size of k, numbers of the eight that go as light, they stay so, two go each way at the speed of step 490, (links along the way, squares along the way, links over squares in size, squares are the way crossed with the links))',out)
    n=128; q=2*np.pi*ft.fftfreq(n).astype(np.float32); K=np.meshgrid(q,q,q,indexing='ij',sparse=True); x0,x1=np.arange(n)[:,None,None],np.arange(n)[None,:,None]; sgn=[1,(-1.)**x0,(-1.)**(x0+x1)]
    act=lambda f: sum(s*(np.roll(f,-1,d)-np.roll(f,1,d)) for d,s in enumerate(sgn)); o=(n//2,)*3; f=np.zeros((n,)*3); den=(1+4*sum(np.sin(k)**2 for k in K))[:,:,:n//2+1]; undo=lambda b: ft.irfftn(ft.rfftn(b)/den,s=b.shape,axes=(0,1,2)) # A twice is straight steps only (step 490)
    res=[]; old=f
    for t in range(1,16):
        b=f+act(f); b[o]+=math.sin(math.pi/2*min(t/6,1))**2; old=f; f=undo(b+act(b)) # (1 - A) new = (1 + A) old + source, and 1 / (1 - A) = (1 + A) / (1 - A^2)
        if t in (6,10,15): res.append((t,4*t,[(r,round(float(4*math.pi*(r/2)**2*np.mean([abs((f+old)[tuple(o[a]+(e*r if a==d else 0) for a in range(3))]) for d in range(3) for e in (1,-1)])),2)) for r in (3,7,11,15,21,31,41,55)]))
    print('3. (round, how far the first news is, (distance in points, 4 pi r^2 times what goes over the link there in the round, r in links))',res)
    T=[quarter(P,at,a,b) for a,b in ((1,2),(2,0),(0,1))]; print('4. quarter turns of the net of step 490 about a place : the law is the same',[bool((t@A@t.T==A).all()) for t in T],', four of them are',[1 if (np.linalg.matrix_power(t,4)==np.eye(len(P))).all() else -1 for t in T],'; half turns about two directions change places with a minus',[bool((x@x@y@y==-y@y@x@x).all()) for x,y in itertools.combinations(T,2)],', without one',[bool((x@x@y@y==y@y@x@x).all()) for x,y in itertools.combinations(T,2)])
    m=8; links=[(i*m+j,((i+1)%m)*m+j) for i in range(m) for j in range(m)]+[(i*m+j,i*m+(j+1)%m) for i in range(m) for j in range(m)]; start=rng.normal(size=m*m); out=[]
    for c in (1,.5,.2):
        u=start.copy()
        for _ in range(100):
            for a,b in links: d=c*(u[b]-u[a]); u[a]+=d; u[b]-=d
        out.append((c,round(float(u.std()/start.std()),4),bool(np.allclose(np.sort(u),np.sort(start)))))
    print('5. one link after the other, (share passed on, what is left of the spread, only the order has changed)',out)
