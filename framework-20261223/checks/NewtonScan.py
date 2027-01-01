"""A resting mass in four directions, read by lengths (CHAIN step 362). Alone. Agent-written, Jan 1, 2027.
An endless flat net in four directions: each cell of a grid cut in 24 cells along its long diagonal; 15 kinds of links and 50 kinds of triangles. The grid may be square or skewed. G: gaps at the triangles by lengths; A: areas by lengths; H = A turned times G (BendNewsScan.py, step 358). News: a pull along the links of one endless straight line, the same everywhere on it. Which lengths l answer it, H l = news? Worked out wave by wave; k is the wave, and the line asks k . d = 0.
Newton's law and Einstein's for a weak field at rest say: the line's own links change by - news |d|^2 / (2 k^2 vol), where d is the link and vol the size of a grid cell; 1 / (2 k^2) is 1 / (8 pi r) in place. And space changes as much as time: that is the factor two for light.
1. The square grid, a pull along the time links, waves of several sizes and directions: the change of a time link times k^2 (law: -0.5), and the change of space over the change of time (law: 1), found from the lengths without regard to moves of points. And for 400 waves of any size: is six times the change of a time link, less the sum of the changes of its six neighbours, just - 1/2 times the news there? In waves: (6 - 2 cos k1 - 2 cos k2 - 2 cos k3) times the change = - 1/2.
2. Pulls along all 15 kinds of links, square and skewed: the change times k^2 vol / |d|^2, for waves by lot (law: -0.5 each).
3. A pull along one link alone is not balanced. What part of it do no lengths answer?"""
import itertools, math, numpy as np
P=list(itertools.permutations(range(4))); pr=list(itertools.combinations(range(5),2)); hi=[tuple(x for x in range(5) if x not in q) for q in pr]; E={d:i for i,d in enumerate(d for d in itertools.product((0,1),repeat=4) if any(d))}; T=E[0,0,0,1]
def parts(L):
    D=np.zeros((5,5))
    for (i,j),x in zip(pr,L): D[i,j]=D[j,i]=x*x
    g=np.array([[(D[0,i]+D[0,j]-D[i,j])/2 for j in range(1,5)] for i in range(1,5)]); h=np.linalg.inv(g); B=np.zeros((5,5)); B[1:,1:]=h; B[0,1:]=-h.sum(0); B[1:,0]=-h.sum(1); B[0,0]=h.sum(); ar=[]
    for a,b,c in hi: x,y,z=D[a,b],D[a,c],D[b,c]; ar.append(math.sqrt(2*x*y+2*y*z+2*x*z-x*x-y*y-z*z)/4)
    return np.array([math.acos(-B[k,l]/math.sqrt(B[k,k]*B[l,l])) for k,l in pr]),np.array(ar)
class Net:
    def __init__(s,M):
        s.M=np.array(M,float); s.vol=abs(np.linalg.det(s.M)); F={}; s.g=[]; s.a={}
        for p in P:
            v=[(0,0,0,0)]
            for k in p: w=list(v[-1]); w[k]+=1; v.append(tuple(w))
            X=np.array(v)@s.M; e=[(E[tuple(np.subtract(v[j],v[i]))],v[i]) for i,j in pr]; L=np.array([math.dist(X[i],X[j]) for i,j in pr]); J=np.zeros((10,10)); Q=np.zeros((10,10))
            for k in range(10): a=L.copy(); a[k]+=1e-5; b=L.copy(); b[k]-=1e-5; x,y=parts(a),parts(b); J[:,k]=(x[0]-y[0])/2e-5; Q[:,k]=(x[1]-y[1])/2e-5
            for a,h in enumerate(hi):
                o=v[h[0]]; t=F.setdefault((tuple(np.subtract(v[h[1]],o)),tuple(np.subtract(v[h[2]],o))),len(F))
                for b,(te,oe) in enumerate(e):
                    c=tuple(np.subtract(oe,o)); s.g.append((t,te,c,-J[a,b]))
                    if abs(Q[a,b])>1e-9: s.a[t,te,c]=Q[a,b]
        s.n=len(F); s.gt,s.ge=np.array([(t,e) for t,e,_,_ in s.g]).T; s.gs=np.array([c for _,_,c,_ in s.g])@s.M; s.gx=np.array([x for *_,x in s.g]); z=list(s.a.items()); s.at,s.ae=np.array([(t,e) for (t,e,_),_ in z]).T; s.as_=np.array([c for (_,_,c),_ in z])@s.M; s.ax=np.array([x for _,x in z])
    def answer(s,k,tau):
        G=np.zeros((s.n,15),complex); A=G.copy(); np.add.at(G,(s.gt,s.ge),s.gx*np.exp(1j*s.gs@k)); np.add.at(A,(s.at,s.ae),s.ax*np.exp(1j*s.as_@k)); h=A.conj().T@G; u,v,w=np.linalg.svd(h); keep=v>1e-7*v[0]; l=w.conj().T[:,keep]@((u.conj().T[keep]@tau)/v[keep]); return l,float(np.linalg.norm(h@l-tau)/np.linalg.norm(tau)),int((~keep).sum())
def only(i): t=np.zeros(15,complex); t[i]=1; return t
if __name__=='__main__':
    sq=Net(np.eye(4)); print('kinds of triangles',sq.n); print('1. square grid, pull along time: (size of the wave, its direction, change of a time link times k^2, space over time, changes of lengths that are not noticed)')
    for q in (.02,.1,.5):
        for n in ((1,0,0),(1,1,0),(1,1,1),(1,2,3)):
            k=np.append(q*np.array(n)/np.linalg.norm(n),0.); l,err,z=sq.answer(k,only(T)); rows=[];rhs=[]
            for d,i in E.items():
                if sum(d)==4: continue
                d=np.array(d); rows.append([(1 if a==b else 2)*d[a]*d[b]/(2*np.linalg.norm(d)) for a in range(4) for b in range(a,4)]); rhs.append(l[i]*np.exp(-.5j*np.dot(k,d)))
            x=iter(np.linalg.lstsq(np.array(rows),np.array(rhs),rcond=None)[0]); h=np.zeros((4,4),complex)
            for a in range(4):
                for b in range(a,4): h[a,b]=h[b,a]=next(x)
            s=h[:3,:3]; psi=-(q*q*np.trace(s)-k[:3]@s@k[:3])/(4*q*q); print('  ',(q,n,round(float((l[T]*q*q).real),4),round(float((psi/l[T]).real),4),z))
    rng=np.random.default_rng(362); w=m=0.
    for _ in range(400): k=np.append(rng.uniform(-np.pi,np.pi,3),0.); l,err,z=sq.answer(k,only(T)); w=max(w,abs(l[T]*(6-2*np.cos(k[:3]).sum())+.5)); m=max(m,err)
    print('   400 waves of any size: (6 - 2 sum cos k) times the change is -1/2, to 1e-7:',bool(w<1e-7),'; answered, to 1e-7:',bool(m<1e-7))
    print('2. pulls along every kind of link, waves of size 0.05: (link, square grid, three skewed grids)'); nets=[sq]+[Net(np.eye(4)+rng.uniform(-.15,.15,(4,4))) for _ in range(3)]
    for d,i in E.items():
        o=[]
        for N in nets:
            x=np.array(d)@N.M; v=[]
            for _ in range(3): k=rng.normal(size=4); k-=x*(k@x)/(x@x); k*=.05/np.linalg.norm(k); l,err,z=N.answer(k,only(i)); v.append((l[i].real*.0025*N.vol/(x@x),err,z))
            o.append((round(float(np.mean([a for a,_,_ in v])),4),'answered' if max(b for _,b,_ in v)<1e-4 else 'no lengths answer it',v[0][2]))
        print('  ',d,o)
    print('3. one time link alone: part that no lengths answer',[round(N.answer(np.array([.03,.02,.01,.04]),only(T))[1],3) for N in nets])
