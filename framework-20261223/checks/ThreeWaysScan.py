"""Three linked items: a crowd in three directions with the register's own turn as the only act (CHAIN step 234). Agent-written, Dec 31, 2026.
Whole numbers as in step 218: a row of three items makes 12 things, 6 meanings, each there and back. Seats: one for each of the 12 at a place.
The act: a thing w at the place turns all its others there, v to v - (v|w) w. Two forms. All of it: every thing there turns all its others at one beat; what is there twice turns nothing, so the odd ones turn, and if two of these are other nothing happens; that reads no sign. In balance: one thing turns, only if its others weigh nothing by the form; that reads signs; a state gives way to another only if that is its one end, and it is the one end of that other.
1. What the act keeps, on all states. 2. Small waves on an even crowd, in the mean: speed and damping. 3. Whole things: a ripple in the crowd, 256 links long, seats taken by chance 1/2 + 0.2 cos; its speed, by a fit of a damped swing to 420 beats. 4. The turn out of balance, and no act.
5. By meanings, no names, number and joint meaning kept: how many ends has a state? (step 230 has the pair) 6. Sums over single things that are kept for ever on a ring net, and slow streams (after the Maldacena session's review of step 230) 7. Sums that change sign from place to place and beat to beat, for each start of step 218's list. 8. Acts of two by chance, signs read: how a wave gets lower can be made alike all round (7 and 8 after the Maldacena session, own programs) 9. Is the stop an own demand? (after the Ellis session)"""
import numpy as np, itertools, collections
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
def waves(G,V,out,on,d,dirs,k=.03):
    N=len(V); C=V@np.linalg.cholesky(G/2.); n=on.sum(1); p=d**n*(1-d)**(N-n); ch=((out[:,None]>>np.arange(N))&1)-on; go=np.any(ch,1); J=(ch[go]*p[go,None]).T@(on[go]/d-(1-on[go])/(1-d)); R=[]
    for q in dirs:
        q=np.array(q,float); q=k*q/np.linalg.norm(q); ev=np.linalg.eigvals(np.exp(-1j*(C@q))[:,None]*(np.eye(N)+J)); w=1j*np.log(ev); c=len(V[0])**-.5
        g=[z for z in w if abs(abs(z.real)/k-c)<.02]; z=min(g,key=lambda z:abs(z.imag)) if g else None; R.append('%.4f, %.3f'%(abs(z.real)/k,abs(z.imag)/k**2) if g else 'none')
    slow=(abs(np.linalg.eigvals(np.eye(N)+J)-1)<1e-9).sum(); return R,int(slow),J

def mutual(G,V,distinct=True):
    """s and t give way to each other if the turn of some thing at the place, its others in balance, sends s to t, and s has no other such end, nor t"""
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16); T=np.full((len(s),m),-1)
    for w in range(m):
        oth=[i for i in range(N) if i%m!=w and F[i,w]]; bal=(on[:,oth]*F[oth,w]).sum(1)==0; t=(on*P[perm[w]]).sum(1); c=((on[:,w]+on[:,w+m])>0)&bal&(t!=s); T[c,w]=t[c]
    M=T.max(1); lone=(M>=0)&((T==-1)|(T==M[:,None])).all(1); out=s.copy(); a=np.flatnonzero(lone); b=M[a]; ok=lone[b]&(M[b]==a); out[a[ok]]=b[ok]
    return on,s,out,(T>=0).sum(1),lone
def whole(G,V):
    """all of it: every thing at a place is turned at one beat by all that are other to it there. By odd and even a meaning that is there twice turns nothing. So the odd ones turn all the rest, if they are silent to each other; if two of them are other, nothing happens"""
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16); often=on[:,:m]+on[:,m:]; odd=often==1; O=F[:m,:m]%2; calm=np.einsum('si,ij,sj->s',odd.astype(int),O,odd.astype(int))==0; out=s.copy()
    for w in range(m): b=(out[:,None]>>np.arange(N))&1; out=np.where(calm&odd[:,w],(b*P[perm[w]]).sum(1),out)
    return on,s,out,calm,odd,often
def fit(y,w0,g0):
    t=np.arange(len(y)); p=np.array([g0,w0]); best=None
    def lin(p): 
        B=np.stack([np.exp(-p[0]*t)*np.cos(p[1]*t),np.exp(-p[0]*t)*np.sin(p[1]*t)],1); c=np.linalg.lstsq(B,y,rcond=None)[0]; return ((B@c-y)**2).sum()
    g=np.linspace(0,4*g0+.02,41); w=np.linspace(.4*w0,2.2*w0,181); E=np.array([[lin((a,b)) for b in w] for a in g]); i,j=np.unravel_index(E.argmin(),E.shape)
    for _ in range(3):
        g=np.linspace(max(0,g[i]-(g[1]-g[0])),g[i]+(g[1]-g[0]),9); w=np.linspace(w[j]-(w[1]-w[0]),w[j]+(w[1]-w[0]),9); E=np.array([[lin((a,b)) for b in w] for a in g]); i,j=np.unravel_index(E.argmin(),E.shape)
    return w[j],g[i],(E.min()/(y**2).sum())**.5
def frame(h):
    """whole-number change of the three counts, its own way back in whole numbers, whose first row is h"""
    n=len(h)
    for a in itertools.product((0,1,-1),repeat=n*(n-1)):
        M=np.array([h]+[a[n*i:n*i+n] for i in range(n-1)])
        if abs(round(np.linalg.det(M)))==1: return M
def ripple1(G,V,tab,h,box,T,eps,rng):
    n=len(G); N=len(V); M=frame(h); Q=V@M.T; ph=2*np.pi*np.arange(box[0])/box[0]; cs=np.cos(ph).reshape((-1,)+(1,)*(n-1)); pr=.5+eps*cs; x=np.zeros(box,np.int16)
    for i in range(N): x|=(rng.random(box)<pr).astype(np.int16)<<i
    pop=np.array([bin(q).count('1') for q in range(1<<N)],np.int16); y=[(pop[x]*cs).mean()]
    for t in range(T):
        x=tab[x] if tab.ndim==1 else tab[rng.integers(0,len(tab),box),x]; z=np.zeros_like(x)
        for i in range(N): z|=np.roll(x&(1<<i),tuple(Q[i]),tuple(range(n)))
        x=z; y.append((pop[x]*cs).mean())
    return np.array(y)/y[0],np.linalg.norm(2*np.pi/box[0]*np.linalg.solve(np.linalg.cholesky(G/2.),np.array(h,float)))

rng=np.random.default_rng(234); ROW=((1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,2,3),(3,-1,2)); FLAT=((1,0),(.5,3**.5/2),(1,.3))
print('1. and 2.')
for nm,n,e,f in (('pair, all of it',2,[(0,1)],whole),('row of three, all of it',3,[(0,1),(1,2)],whole),('row of three, in balance',3,[(0,1),(1,2)],mutual)):
    G,V=start(n,e); on,s,o,*_=f(G,V); N=len(V); m=N//2; ex=lambda x:((x[:,None]>>np.arange(N))&1); fl=lambda x,q:(x&~((1<<q)|(1<<(q+m))))|(((x>>q)&1)<<(q+m))|(((x>>(q+m))&1)<<q); yes=lambda b:'yes' if b else 'no'
    ch=ex(o)-on; _,sv,vt=np.linalg.svd(ch[(ch!=0).any(1)].astype(float)); K=vt[(sv>1e-9).sum():]; q,_=np.linalg.qr(np.column_stack([np.ones(N),V]).astype(float)); R=K-(K@q)@q.T
    print('  %s: %d ways, %d states, the act changes %d | own way back: %s | count and direction kept: %s | reads no sign: %s | amounts kept at a place: %d, beside count and direction %d; these turn over with v: %s, and have no flow: %s'%(nm,N,len(s),(o!=s).sum(),yes((o[o]==s).all()),yes((ch.sum(1)==0).all() and (ch@V==0).all()),yes(all((o[fl(s,j)]==fl(o[s],j)).all() for j in range(m))),len(K),np.linalg.matrix_rank(R,1e-9),yes(np.abs(R[:,:m]+R[:,m:]).max()<1e-9),yes(np.abs(R@V).max()<1e-9)))
    print('    speed, damping in %d directions, waves 600 links long:'%len(ROW if n==3 else FLAT),waves(G,V,o,on,.5,ROW if n==3 else FLAT,.01)[0],'| 1/root %d = %.4f'%(n,n**-.5))
print('3. whole things: speed of a ripple in six directions; in the mean for the same waves')
G,V=start(3,[(0,1),(1,2)])
for nm,f in (('all of it',whole),('in balance',mutual)):
    on,s,o,*_=f(G,V); a=[]; b=[]
    for h in ((1,0,0),(0,1,0),(1,0,1),(1,0,-1),(1,1,1),(1,-1,1)):
        y,k=ripple1(G,V,o.astype(np.int16),h,(256,28,28),420,.2,rng); a.append('%.3f'%(fit(y,k*3**-.5,.5*k*k)[0]/k)); d=np.linalg.solve(np.linalg.cholesky(G/2.),np.array(h,float)); b.append(waves(G,V,o,on,.5,[d],k)[0][0][:5])
    print('  %s: %s | in the mean %s'%(nm,' '.join(a),' '.join(b)))
print('4. the same ripple at beats 0, 60, 120, .. 420')
F,perm,m=rules(G,V); on=whole(G,V)[0]; P=1<<np.arange(12); free=np.array([np.where((on[:,w]+on[:,w+m])>0,(on*P[perm[w]]).sum(1),np.arange(4096)) for w in range(m)])      # a meaning picked by chance; if it is there, it turns all its others
for nm,o in (('all of it',whole(G,V)[2]),('in balance',mutual(G,V)[2]),('turned by one picked by chance, whether in balance or not',free),('no act',np.arange(4096))):
    print('  %s:'%nm,np.round(ripple1(G,V,o.astype(np.int16),(1,0,0),(256,28,28),420,.2,rng)[0][::60]+0.,2).tolist())
print('5. ends of a state by meanings')
for nm,n,e in (('pair',2,[(0,1)]),('row of three',3,[(0,1),(1,2)])):
    G,V=start(n,e); on,s,out,k,lone,often=whole(G,V); m=len(V)//2
    F=V@G@V.T; K=[tuple(int(x)%2 for x in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; O=(F[:m,:m]%2).astype(int)
    ren=[p for p in itertools.permutations(range(m)) if all(O[p[i],p[j]]==O[i,j] for i in range(m) for j in range(i)) and all(p[ix[tuple((a+b)%2 for a,b in zip(K[i],K[j]))]]==ix[tuple((a+b)%2 for a,b in zip(K[p[i]],K[p[j]]))] for i in range(m) for j in range(i) if O[i,j])]
    st=list(itertools.product(range(3),repeat=m)); by={}
    for t in st: by.setdefault((sum(t),tuple(sum(t[i]*K[i][q] for i in range(m))%2 for q in range(n))),[]).append(t)
    act={tuple(int(x) for x in often[x]):tuple(int(y) for y in often[out[x]]) for x in s}
    c=[0,0,0]; agree=0; un=0
    for t in st:
        stab=[p for p in ren if all(t[p[i]]==t[i] for i in range(m))]; o=[u for u in by[(sum(t),tuple(sum(t[i]*K[i][q] for i in range(m))%2 for q in range(n)))] if u!=t and all(all(u[p[i]]==u[i] for i in range(m)) for p in stab)]
        c[min(len(o),2)]+=1
        if len(o)==1: un+=1; agree+=act[t]==o[0]
    print('  %s: %d renamings, %d states; with no other end %d, one %d, more %d; the act (all of it) takes the one end in %d of %d'%(nm,len(ren),len(st),*c,agree,un))
print('6. sums over single things kept for ever, on ring nets L long each way')
def null(M,tol=1e-9):
    if M.shape[0]==0: return np.eye(M.shape[1],dtype=complex)
    u,s,vh=np.linalg.svd(M); return vh[(s>tol).sum():].conj().T
def sums(K0,steps,L):
    """sums over single things kept for ever on a ring net of L: for each wave the largest part of the amounts kept at a place (columns of K0) that going on keeps among them"""
    n=steps.shape[1]; tot=0
    for q in itertools.product(range(L),repeat=n):
        z=np.exp(2j*np.pi*(steps@np.array(q))/L); K=K0.astype(complex)
        while K.shape[1]:
            P=np.eye(len(z))-K@np.linalg.pinv(K); N=null(P@(z[:,None]*K)); K2=np.linalg.qr(K@N)[0] if N.shape[1] else K[:,:0]
            if K2.shape[1]==K.shape[1]: break
            K=K2
        tot+=K.shape[1]
    return tot
def kept(on,out,N):
    ch=((out[:,None]>>np.arange(N))&1)-on; ch=ch[(ch!=0).any(1)].astype(float); return null(ch).real
G2,V2=start(2,[(0,1)]); on2,s2,o2,*_=whole(G2,V2); a3=whole(G,V); b3=mutual(G,V)
# step 226: six ways and a nothing, a,b <-> a+b,0 ; amounts kept: f(a)+f(b)=f(a+b)+f(0)
V7=np.vstack([V2,[0,0]]); R=[]
for i,j in itertools.combinations(range(6),2):
    t=V2[i]+V2[j]
    for l in range(6):
        if (V2[l]==t).all(): r=np.zeros(7); r[[i,j]]=1; r[[l,6]]-=1; R.append(r)
K7=null(np.array(R)).real; four=np.array([(1,0),(0,1),(-1,0),(0,-1)]); K4=null(np.array([[1,-1,1,-1.]])).real
for L in (6,8,10,12): print('  L = %d: step 230 %d, step 226 %d, square net of step 222 %d'%(L,sums(kept(on2,o2,6),V2,L),sums(K7,V7,L),sums(K4,four,L)))
for L in (4,6): print('  three directions, L = %d: all of it %d, in balance %d'%(L,sums(kept(a3[0],a3[2],12),V,L),sums(kept(b3[0],b3[2],12),V,L)))
def slow(G,V,on,out,d,q,k=.02):
    N=len(V); C=V@np.linalg.cholesky(G/2.); n=on.sum(1); p=d**n*(1-d)**(N-n); ch=((out[:,None]>>np.arange(N))&1)-on; go=np.any(ch,1); J=(ch[go]*p[go,None]).T@(on[go]/d-(1-on[go])/(1-d)); q=np.array(q,float); q=k*q/np.linalg.norm(q); w=1j*np.log(np.linalg.eigvals(np.exp(-1j*(C@q))[:,None]*(np.eye(N)+J)))
    return sorted(round(float(-z.imag/k**2),3)+0. for z in w if abs(z.real)/k<.1 and -z.imag/k**2<5)
print('  streams, damping, seats half taken: step 230, wave along a link',slow(G2,V2,on2,o2,.5,(1,0)),'between two links',slow(G2,V2,on2,o2,.5,(3**.5/2,.5)))
for nm,(on,s,out,*_) in (('all of it',a3),('in balance',b3)): print('  three directions, %s, four directions looked at:'%nm,[slow(G,V,on,out,.5,q)[:3] for q in ((1,0,0),(0,0,1),(1,1,1),(1,2,3))])
print('7. sums that change sign: a sign for each way by a class of places; classes that give one. All sums over single things, where only the number and the directions are kept at a place, on a ring net 2 long')
row=lambda n:(n,[(i,i+1) for i in range(n-1)]); fork=lambda n:(n,[(i,i+1) for i in range(n-2)]+[(n-3,n-1)])
def arms(*k):
    e=[];m=1
    for a in k:
        p=0
        for _ in range(a): e.append((p,m)); p=m; m+=1
    return m,e
def stag(G,V):
    """classes of places by odd and even, that is a sign for each way; a class gives as many sums as the ways that keep the sign leave directions free"""
    n=len(G); c=0; tot=0
    for k in itertools.product((0,1),repeat=n):
        if any(k):
            keep=V[(V@np.array(k))%2==0]; f=n-(np.linalg.matrix_rank(keep) if len(keep) else 0); c+=f>0; tot+=f
    return c,tot,2**n-1
for nm,(n,e) in [('pair',row(2)),('row of 3',row(3)),('row of 4',row(4)),('row of 5',row(5)),('fork of 4',fork(4)),('fork of 5',fork(5)),('arms 1 2 2',arms(1,2,2)),('arms 1 2 3',arms(1,2,3)),('arms 1 2 4',arms(1,2,4))]:
    G,V=start(n,e); a,b,c=stag(G,V); print('  %s, %d ways: %d of %d classes, %d such sums; number, directions and these %d; all sums %d'%(nm,len(V),a,c,b,1+n+b,sums(np.column_stack([np.ones(len(V)),V]).astype(float),V,2)))
print('8. three directions, rare acts of two by chance; two ways to two others with the same sum, head on only as a turn does it')
# rare acts of two by chance on the row of three, signs read
G,V=start(3,row(3)[1]); F=V@G@V.T; N=12; C=V@np.linalg.cholesky(G/2.); P=[(a,b) for a in range(N) for b in range(a)]
kinds={-2:0,-1:1,0:2}; M=[np.zeros((N,N)) for _ in range(3)]
for (a,b),(c,d) in itertools.combinations(P,2):
    if (V[a]+V[b]==V[c]+V[d]).all() and (F[a,b]!=-2 or F[a,c]%2):      # head on: only to a pair that is other to it, for that is what a turn does
        u=np.zeros(N); u[[a,b]]+=1; u[[c,d]]-=1; M[kinds[int(F[a,b])]]+=np.outer(u,u)
def damp(r,dirs,k=.01):
    J=-sum(x*m for x,m in zip(r,M)); o=[]
    for q in dirs:
        q=k*np.array(q,float)/np.linalg.norm(q); w=1j*np.log(np.linalg.eigvals(np.exp(-1j*(C@q))[:,None]*(np.eye(N)+J))); s=[z for z in w if abs(abs(z.real)/k-3**-.5)<.02]; z=min(s,key=lambda z:abs(z.imag)); fl=sorted(-y.imag/k**2 for y in w if abs(y.real)/k<.1 and -y.imag/k**2<20)
        o.append((float(round(abs(z.real)/k,4)),float(round(-z.imag/k**2,3)),(np.round(fl[:2],2)+0.).tolist()))
    return o
lk=C/np.linalg.norm(C,axis=1)[:,None]
cube=next(lk[a]+lk[b] for a in range(12) for b in range(a) if abs(lk[a]@lk[b])<1e-9); tri=next(lk[a]+lk[b]+lk[c] for a in range(12) for b in range(a) for c in range(b) if all(abs(lk[i]@lk[j]-.5)<1e-9 for i,j in ((a,b),(b,c),(a,c)))); D=[cube,lk[0],tri,(1,2,3)]
# the two sorts of push: rates
Q=lk[:,:,None]*lk[:,None,:]; 
for nm,r in (('head on',(1,0,0)),('at 120 degrees',(0,1,0)),('at right angles',(0,0,1))):
    w=np.linalg.eigvalsh(sum(x*m for x,m in zip(r,M))); B=(Q-np.eye(3)/3).reshape(12,9); X=np.linalg.svd(B,full_matrices=False)[0][:,:5]; print('  acts of two %s: rates of the five sorts of push'%nm,(np.round(np.linalg.eigvalsh(X.T@sum(x*m for x,m in zip(r,M))@X),2)+0.).tolist())
for nm,r in (('head on 0.02, at 120 degrees 0.0336',(.02,.0336,0)),('the three kinds 0.01 each',(.01,.01,.01)),('head on 0.01 only',(.01,0,0))): print('  %s: speed, damping, two slowest streams, in four directions'%nm,damp(r,D))
print('9. all of it, added up at one beat, done where the number and the whole stay: by meanings, against the act above')
def added(nm,n,e):
    """all of it, added up at one beat, by meanings: v becomes v + the sum of all that are other to it there. Done only where the number and the whole stay (nothing is no thing) and no meaning is there more than twice. The same as `whole`?"""
    G,V=start(n,e); m=len(V)//2; K=[tuple(int(x)%2 for x in V[i]) for i in range(m)]; ix={v:i for i,v in enumerate(K)}; F=(V@G@V.T)[:m,:m]%2; T=np.array(K); c=collections.Counter(); bad=ring=back=far=0
    for t in itertools.product(range(3),repeat=m):
        odd=[w for w in range(m) if t[w]==1]; new=[0]*m; ok=True; why=''
        for v in range(m):
            if t[v]:
                u=tuple((T[v]+sum((F[v,w]*T[w] for w in odd),np.zeros(n,int)))%2)
                if not any(u): ok=False; why='a thing would become nothing'; break
                if u not in ix: ok=False; why='a thing would become one that is not there'; break
                new[ix[u]]+=t[v]
        if ok and ((np.array(new)-np.array(t))@T%2).any(): ok=False; why='the whole would not stay'
        if ok and max(new)>2: ok=False; why='more than twice'
        calm=not any(F[a,b] for a in odd for b in odd); r=tuple(new) if ok else t
        # what `whole` does by meanings
        q=t
        if calm:
            z=[0]*m
            for v in range(m): z[ix[tuple((T[v]+sum((F[v,w]*T[w] for w in odd),np.zeros(n,int)))%2)]]+=t[v]
            q=tuple(z)
        bad+=r!=q
        if r!=q:
            fire=lambda v,o:ix[tuple((T[v]+sum((F[v,w]*T[w] for w in o),np.zeros(n,int)))%2)]; o2=[fire(v,odd) for v in odd]; back+=all(fire(fire(v,odd),o2)==v for v in odd); far+=all(F[o2[i],o2[j]]==1-F[odd[i],odd[j]] for i in range(len(odd)) for j in range(i)); ring+=len(odd)==5 and sum(t)==5 and all(sum(F[a,b] for b in odd)==2 for a in odd) and sum(r)==5 and max(r)==1
        c[('fires' if ok else 'stop: '+why,'odd ones silent' if calm else 'two odd ones other')]+=1
    print('  %s: %d states; differs from the act in %d, of these five things in a ring, each other to two of them, that become another five: %d; done once more each thing is itself again: %d; two of the new five are other just when they were not before: %d;'%(nm,3**m,bad,ring,back,far),'; '.join('%s, %s: %d'%(b,a,k) for (a,b),k in sorted(c.items())))
added('pair',2,[(0,1)]); added('row of three',3,[(0,1),(1,2)]); added('row of four',4,[(0,1),(1,2),(2,3)])
