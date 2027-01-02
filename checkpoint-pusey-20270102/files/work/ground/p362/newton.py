"""scratch: four directions, endless flat net (each 4-cube cut in 24 cells along its diagonal). News: a pull along the time links over one point of space, the same at all times. Which lengths answer it? By waves k, with no change in time"""
import itertools, math, numpy as np
P=list(itertools.permutations(range(4))); pr=list(itertools.combinations(range(5),2)); hi=[tuple(x for x in range(5) if x not in q) for q in pr]
def parts(L):
    D=np.zeros((5,5))
    for (i,j),x in zip(pr,L): D[i,j]=D[j,i]=x*x
    g=np.array([[(D[0,i]+D[0,j]-D[i,j])/2 for j in range(1,5)] for i in range(1,5)]); h=np.linalg.inv(g); B=np.zeros((5,5)); B[1:,1:]=h; B[0,1:]=-h.sum(0); B[1:,0]=-h.sum(1); B[0,0]=h.sum()
    th=[math.acos(-B[k,l]/math.sqrt(B[k,k]*B[l,l])) for k,l in pr]; ar=[]
    for a,b,c in hi: x,y,z=D[a,b],D[a,c],D[b,c]; ar.append(math.sqrt(2*x*y+2*y*z+2*x*z-x*x-y*y-z*z)/4)
    return np.array(th),np.array(ar)
E={d:i for i,d in enumerate(d for d in itertools.product((0,1),repeat=4) if any(d))}; F={}; g=[]; ar={}
for p in P:
    v=[(0,0,0,0)]
    for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
    e=[(E[tuple(np.subtract(v[j],v[i]))],v[i]) for i,j in pr]; L=np.array([math.dist(v[i],v[j]) for i,j in pr]); J=np.zeros((10,10)); Q=np.zeros((10,10))
    for k in range(10): a=L.copy(); a[k]+=1e-5; b=L.copy(); b[k]-=1e-5; x,y=parts(a),parts(b); J[:,k]=(x[0]-y[0])/2e-5; Q[:,k]=(x[1]-y[1])/2e-5
    for a,h in enumerate(hi):
        o=v[h[0]]; t=F.setdefault((tuple(np.subtract(v[h[1]],o)),tuple(np.subtract(v[h[2]],o))),len(F))
        for b,(te,oe) in enumerate(e):
            s=tuple(np.subtract(oe,o)); g.append((t,te,s,-J[a,b])); 
            if abs(Q[a,b])>1e-9: ar[t,te,s]=Q[a,b]
def H(k):
    G=np.zeros((len(F),15),complex); A=G.copy()
    for t,e,s,x in g: G[t,e]+=x*np.exp(1j*np.dot(k,s))
    for (t,e,s),x in ar.items(): A[t,e]+=x*np.exp(1j*np.dot(k,s))
    return A.conj().T@G
T=E[0,0,0,1]
def answer(k,tau):
    h=H(k); u,s,vt=np.linalg.svd(h); keep=s>1e-7*s[0]; l=vt.conj().T[:,keep]@((u.conj().T[keep]@tau)/s[keep]); return l,np.linalg.norm(h@l-tau),int((~keep).sum()),abs(h-h.conj().T).max()
print('kinds of triangles',len(F)); tau=np.zeros(15,complex); tau[T]=1
for q in (.02,.1,.5):
    for n in ((1,0,0),(1,1,0),(1,1,1),(1,2,3)):
        u=np.array(n)/np.linalg.norm(n); k=np.append(q*u,0.); l,err,z,sy=answer(k,tau)
        # the lengths as a field: h_ab with (d h d) / (2 |d|) = change of the link d, in the middle of the link
        rows=[];rhs=[]
        for d,i in E.items():
            d=np.array(d); m=np.exp(-.5j*np.dot(k,d)); rows.append([(1 if a==b else 2)*d[a]*d[b]/(2*np.linalg.norm(d)) for a in range(4) for b in range(a,4)]); rhs.append(l[i]*m)
        c=[i for d,i in E.items() if sum(d)<4]; X,res,_,_=np.linalg.lstsq(np.array(rows)[c],np.array(rhs)[c],rcond=None); h=np.zeros((4,4),complex); it=iter(X)
        for a in range(4):
            for b in range(a,4): h[a,b]=h[b,a]=next(it)
        phi=l[T]; kk=k[:3]; R=(q*q*np.trace(h[:3,:3])-kk@h[:3,:3]@kk); psi=-R/(4*q*q)*1.
        print('wave',q,n,': error',float('%.0e'%err),'; changes not noticed',z,'; time link times k^2: %.5f'%(phi*q*q).real,'; space part over time part %.4f'%((psi/phi).real),'; fit of a field %.0e'%(np.linalg.norm(np.array(rows)[c]@X-np.array(rhs)[c])/np.linalg.norm(rhs)))
