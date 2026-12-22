import sys, math
from fractions import Fraction
def run(n, diag='file', R=36, dt=0.05, start='count', times=(0.25,1,5,10,20,30)):
    I = R*n  # radius bands 0..I-1
    idx = {}; places=[]
    for i in range(I):
        for j in range(n):
            if j<=i:
                idx[(i,j)]=len(places); places.append((i,j))
    N=len(places)
    def share(i,j):
        if j==i:
            return 0.5 if diag=='file' else 0.5+1.0/(12*(i+0.5))
        return 1.0
    sh=[share(i,j) for (i,j) in places]
    cnt=[sh[k]*(places[k][0]+0.5)/n**3 for k in range(N)]
    d=[(i-j)/n for (i,j) in places]
    core=[1 if i<=n-1 else 0 for (i,j) in places]
    A=[];B=[];RA=[];RB=[]; face=[]
    for k,(i,j) in enumerate(places):
        if (i+1,j) in idx:
            m=idx[(i+1,j)]
            A.append(k);B.append(m);RA.append(2*(i+1)/(2*i+1)/sh[k]);RB.append(2*(i+1)/(2*i+3)/sh[m])
            if i==n-1: face.append(len(A)-1)
        if (i,j+1) in idx:
            m=idx[(i,j+1)]
            A.append(k);B.append(m);RA.append(1/sh[k]);RB.append(1/sh[m])
    L=len(A)
    if start=='count':
        tot=sum(c for c,cr in zip(cnt,core) if cr)
        u=[c/tot if cr else 0.0 for c,cr in zip(cnt,core)]
    else:
        u=[0.0]*N; u[idx[start]]=1.0
    links=list(zip(A,B,RA,RB))
    flinks=[links[l] for l in face]
    out=[]; m=0.0; step=0
    targets=[t*n*n for t in times]; ti=0
    nsteps=int(round(targets[-1]/dt))
    for s in range(nsteps+1):
        mcur=s*dt
        if ti<len(targets) and abs(mcur-targets[ti])<1e-9:
            ct=sum(x for x,cr in zip(u,core) if cr)
            G=sum(x*dd for x,dd in zip(u,d))
            Gc=sum(x*dd for x,dd,cr in zip(u,d,core) if cr)
            F=n*n*sum(ra*u[a]-rb*u[b] for a,b,ra,rb in flinks)
            out.append((times[ti],sum(u),ct,G,Gc/ct,F,u[N-1]))
            ti+=1
        if s==nsteps: break
        f=[(a,b,dt*(ra*u[a]-rb*u[b])) for a,b,ra,rb in links]
        for a,b,x in f:
            u[a]-=x; u[b]+=x
    # count mean departure on core
    tc=sum(c for c,cr in zip(cnt,core) if cr); dc=sum(c*dd for c,dd,cr in zip(cnt,d,core) if cr)
    return N,out,dc/tc
if __name__=='__main__':
    n=int(sys.argv[1]); diag=sys.argv[2]; R=int(sys.argv[3]); dt=float(sys.argv[4]); st=sys.argv[5]
    start='count' if st=='count' else tuple(int(x) for x in st.split(','))
    N,out,md=run(n,diag,R,dt,start)
    print(n,diag,R,dt,st,'places',N,'count mean dep core',md)
    for t,tot,ct,G,Mc,F,last in out:
        print(f"t={t}: tot {tot:.7f} core {ct:.6g} G {G:.6g} Mcore {Mc:.6g} F {F:.6g} | 6t*core {6*t*ct:.4f} G/sqrt(pi t) {G/math.sqrt(math.pi*t):.4f} (G+0.5)/sqrt {(G+0.5)/math.sqrt(math.pi*t):.4f} 6t2F {6*t*t*F:.4f} lastcell {last:.2e}")
