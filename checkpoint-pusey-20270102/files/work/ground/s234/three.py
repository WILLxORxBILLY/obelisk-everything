import numpy as np, itertools, sys, time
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
def acts(G,V,mode):
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16)
    can=np.zeros((len(s),m),bool); T=np.zeros((len(s),m),int)
    for w in range(m):
        oth=[i for i in range(N) if i%m!=w and F[i,w]]; bal=(on[:,oth]*F[oth,w]).sum(1)==0; t=(on*P[perm[w]]).sum(1); T[:,w]=t; can[:,w]=((on[:,w]+on[:,w+m])>0)&bal&(t!=s)
    k=can.sum(1); out=s.copy(); one=k==1; out[one]=T[one,can[one].argmax(1)]
    if mode=='same':      # several can, but all to one and the same end
        for x in np.flatnonzero(k>1):
            e=set(T[x,can[x]])
            if len(e)==1: out[x]=e.pop()
    return on,s,out,k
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
if __name__=='__main__':
    for nm,n,e in (('pair',2,[(0,1)]),('row of 3',3,[(0,1),(1,2)])):
        G,V=start(n,e); on,s,out,k,lone=mutual(G,V); N=len(V); ex=lambda x:((x[:,None]>>np.arange(N))&1)
        print(nm,N,'ways, states',len(s),'| some turn possible',(k>0).sum(),'| one end only',lone.sum(),'| act',(out!=s).sum(),'| own way back',(out[out]==s).all(),'| count and direction kept',(on.sum(1)==ex(out).sum(1)).all() and (on@V==ex(out)@V).all())
        # no sign read: change v and -v for one kind
        m=N//2; fl=lambda x,q:(x&~((1<<q)|(1<<(q+m))))|(((x>>q)&1)<<(q+m))|(((x>>(q+m))&1)<<q); print('  no sign read:',all((out[fl(s,q)]==fl(out[s],q)).all() for q in range(m)))
        dirs=[(1,0),(.5,3**.5/2),(1,.3)] if n==2 else [(1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,2,3),(3,-1,2)]
        for d in (.5,.25): r,sl,J=waves(G,V,out,on,d,dirs); print('  seats',d,'speed, damping:',r,'| kept at a place',sl,'| even crowd stays even',abs((d**on.sum(1)*(1-d)**(N-on.sum(1)))@(ex(out)-on)).max()<1e-12,'| 1/root',n,'= %.4f'%n**-.5)
