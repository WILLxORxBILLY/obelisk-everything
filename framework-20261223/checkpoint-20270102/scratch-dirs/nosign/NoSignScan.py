"""The going on is the register's turn as well: rows of links in the place of signs (CHAIN step 238). Agent-written, Dec 31, 2026.
Through each place runs one row for each meaning (three for a pair, six for a row of three items). A row has two seats at each place, an even and an odd one. Two sets of links: the first joins the two seats of a place, the second the odd seat of a place and the even seat of the next place on the row. A link changes over what is at its two ends (step 170).
1. The crowd of steps 230 and 234, where each thing goes on by its sign, and the crowd by rows of links: are they the same, thing by thing? 2. No shared beat: places and links act one at a time in an order picked by chance; a link waits only till the places at its two ends have done as many acts as it has, and one more; a place waits only for its own links. Is the end the same?
3. One set of links left out. 4. The law run backwards. 5. Names of its own at each place, and seats named by chance: does the act see it? 6. The things at a place act before and after the turn within the place (5 and 6 after the Maldacena session) 7. Each row picks for itself which of its two sets of links goes first (after the Ellis session)"""
import numpy as np, itertools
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
def rules(G,V):
    N=len(V); m=N//2; F=V@G@V.T; ix={tuple(v):i for i,v in enumerate(V)}
    perm=np.array([[ix[tuple(V[i]-F[i,w]*V[w])] if i%m!=w else i for i in range(N)] for w in range(m)]); return F,perm,m
def whole(G,V):
    """all of it: every thing at a place is turned at one beat by all that are other to it there. By odd and even a meaning that is there twice turns nothing. So the odd ones turn all the rest, if they are silent to each other; if two of them are other, nothing happens"""
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16); often=on[:,:m]+on[:,m:]; odd=often==1; O=F[:m,:m]%2; calm=np.einsum('si,ij,sj->s',odd.astype(int),O,odd.astype(int))==0; out=s.copy()
    for w in range(m): b=(out[:,None]>>np.arange(N))&1; out=np.where(calm&odd[:,w],(b*P[perm[w]]).sum(1),out)
    return on,s,out,calm,odd,often
rng=np.random.default_rng(238)
def seat(z,k): return (z>>k)&1
def signs(x,act,V):
    n=x.ndim; x=act[x]; z=np.zeros_like(x)
    for i in range(len(V)): z|=np.roll(seat(x,i)<<i,tuple(V[i]),tuple(range(n)))
    return z
def first(y,m): return ((y>>m)|(y<<m))&((1<<2*m)-1)      # the two seats of each place, on every row
def second(y,V,m):
    n=y.ndim; w=np.zeros_like(y); ax=tuple(range(n))
    for k in range(m): w|=(np.roll(seat(y,k+m),tuple(V[k]),ax)<<k)|(np.roll(seat(y,k),tuple(-V[k]),ax)<<(k+m))
    return w
yes=lambda b:'yes' if b else 'no'
for nm,n,e,L in (('pair',2,[(0,1)],32),('row of three',3,[(0,1),(1,2)],16)):
    G,V=start(n,e); _,s,act,*_=whole(G,V); N=len(V); m=N//2; x0=rng.integers(0,1<<N,(L,)*n); x=x0.copy(); y=x0.copy(); same=True
    for t in range(200): x=signs(x,act,V); y=second(first(act[y],m),V,m); same&=(x==y).all()
    print('1. %s, %d places, 200 beats: the same thing by thing: %s'%(nm,L**n,yes(same)))
    t=first(act[y],m)
    for _ in range(200): t=second(first(act[t],m),V,m)
    print('4. %s: things at the places and the first set once, then the same law for 200 beats, then these two once more: back at the start: %s'%(nm,yes((first(act[t],m)==x0).all())))
    print('3. %s: only the second set of links, no act: after two beats all is where it was: %s'%(nm,yes((second(second(x0,V,m),V,m)==x0).all())))
def alone(n,e,L,T):
    G,V=start(n,e); _,s,act,*_=whole(G,V); N=len(V); m=N//2; P=list(itertools.product(range(L),repeat=n)); x0=rng.integers(0,1<<N,(L,)*n); st={p:int(x0[p]) for p in P}; dp=dict.fromkeys(P,0); dl={(p,k):0 for p in P for k in range(m)}
    nxt=lambda p,k,z=1: tuple(int((a+z*b)%L) for a,b in zip(p,V[k])); full=(1<<N)-1; spread=0
    ready=[('p',p) for p in P]; todo=len(P)*T+len(dl)*T; done=0
    can=lambda ev: (dp[ev[1]]<T and all(dl[(ev[1],k)]==dp[ev[1]] and dl[(nxt(ev[1],k,-1),k)]==dp[ev[1]] for k in range(m))) if ev[0]=='p' else (dl[ev[1:]]<T and dp[ev[1]]>dl[ev[1:]] and dp[nxt(ev[1],ev[2])]>dl[ev[1:]])
    inq=set(ready)
    while ready:
        i=int(rng.integers(len(ready))); ready[i],ready[-1]=ready[-1],ready[i]; ev=ready.pop(); inq.discard(ev); done+=1
        if ev[0]=='p':
            p=ev[1]; v=int(act[st[p]]); st[p]=((v>>m)|(v<<m))&full; dp[p]+=1; near=[('l',p,k) for k in range(m)]+[('l',nxt(p,k,-1),k) for k in range(m)]
        else:
            p,k=ev[1:]; q=nxt(p,k); a,b=(st[p]>>(k+m))&1,(st[q]>>k)&1; st[p]=(st[p]&~(1<<(k+m)))|(b<<(k+m)); st[q]=(st[q]&~(1<<k))|(a<<k); dl[(p,k)]+=1; near=[('p',p),('p',q)]
        for c in near:
            if c not in inq and can(c): ready.append(c); inq.add(c)
        if done%97==0: spread=max(spread,max(dp.values())-min(dp.values()))
    x=x0.copy()
    for _ in range(T): x=second(first(act[x],m),V,m)
    return done==todo,all(st[p]==x[p] for p in P),spread
for nm,n,e,L,T in (('pair',2,[(0,1)],12,40),('row of three',3,[(0,1),(1,2)],6,20)):
    r=[alone(n,e,L,T) for _ in range(5)]; print('2. %s, %d places, %d acts each, five orders by chance: all done: %s; the end is that of the shared beat: %s; at some time one place was ahead of another by up to %d acts'%(nm,L**n,T,yes(all(a[0] for a in r)),yes(all(a[1] for a in r)),max(a[2] for a in r)))
for nm,n,e,L in (('pair',2,[(0,1)],24),('row of three',3,[(0,1),(1,2)],12)):
    G,V=start(n,e); _,s,act,*_=whole(G,V); N=len(V); m=N//2; K=[tuple(int(a)%2 for a in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; O=(V@G@V.T)[:m,:m]%2; add=lambda i,j: ix[tuple((a+b)%2 for a,b in zip(K[i],K[j]))]
    ren=[q for q in itertools.permutations(range(m)) if all(O[q[i],q[j]]==O[i,j] for i in range(m) for j in range(i)) and all(q[add(i,j)]==add(q[i],q[j]) for i in range(m) for j in range(i) if O[i,j])]
    T=np.array([sum((((s>>k)&1)<<(q[k]+m*((f>>k)&1)))|(((s>>(k+m))&1)<<(q[k]+m*(1-((f>>k)&1)))) for k in range(m)) for q in ren for f in range(1<<m)]); inv=np.argsort(T,1)
    print('5. %s: %d namings of the rows and seats at a place; the act sees none of them: %s'%(nm,len(T),yes(all((act[t]==t[act]).all() for t in T))))
    x=rng.integers(0,1<<N,(L,)*n); y=x.copy(); own=rng.integers(0,len(T),(L,)*n); same=True
    for _ in range(100): x=second(first(act[x],m),V,m); y=inv[own,act[T[own,y]]]; y=second(first(y,m),V,m); same&=(x==y).all()
    print('5. %s: each place with names of its own, by chance, 100 beats: the same crowd: %s'%(nm,yes(same)))
    x0=rng.integers(0,1<<N,(L,)*n); x=x0.copy(); y=x0.copy()
    for _ in range(50): x=second(act[first(act[x],m)],V,m); y=second(first(y,m),V,m)
    print('6. %s: acting before and after the turn within the place, 50 beats, is no act at all: %s'%(nm,yes((x==y).all())))
for nm,n,e,L in (('pair',2,[(0,1)],24),('row of three',3,[(0,1),(1,2)],12)):
    G,V=start(n,e); _,s,act,*_=whole(G,V); N=len(V); m=N//2; ax=tuple(range(n)); num=np.arange(L**n).reshape((L,)*n); other=np.zeros((L,)*n,int)      # bit k: the row of meaning k here begins with the second set
    for k in range(m):
        i=num.copy()
        for _ in range(L): i=np.minimum(i,np.roll(i,tuple(V[k]),ax))
        other|=rng.integers(0,2,L**n)[i]<<k
    M=other|(other<<m); mix=lambda a,b:(a&~M)|(b&M); x0=rng.integers(0,1<<N,(L,)*n); x=mix(x0,first(x0,m)); y=x0.copy(); same=True      # x: every row begins with the first set, seats renamed on the rows that do not in y
    for _ in range(100): x=second(first(act[x],m),V,m); z=act[y]; z=mix(first(z,m),second(z,V,m)); y=mix(second(z,V,m),first(z,m)); same&=(mix(x,first(x,m))==y).all()
    print('7. %s: each row begins with the set it picks, by chance, 100 beats: the same crowd, seats renamed on those rows: %s'%(nm,yes(same)))
