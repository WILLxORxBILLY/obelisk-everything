"""A small mass with no small number (CHAIN step 582). Agent-written, Jan 2, 2027. Proof: GrowsFar.lean.
1. A place of 4, 8 and 12 points: one, two and three alike with the three steps of step 506. Which small turns of the points go past all three steps, so that they are free names at each place? And which are left if there is a mass?
2. With two alike the names do not agree with each other, so light that carries them has names itself. Take the turn that sets the two alike apart as what is there, an angle that goes as cos(2 pi x / n). The light of the other two turns is two waves that go along it, and each has a turn of its own, plus or minus, that feels what goes round a square twice. What does it cost? By the whole table of a closed net and by a sum over waves.
3. How does that change with the distance, and what do things add (step 578)? By hand: 1/(12 pi^2) for going, -12/(12 pi^2) for the turn of its own, and 1/(24 pi^2) for each place of eight points (the two alike have half the angle), times the logarithm of the distance.
4. At which length has the strength no end, if each link counts 1?"""
import math
import numpy as np
def names(alike,mass):
    x,z,y=np.array([[0,1],[1,0.]]),np.diag([1.,-1]),np.array([[0,1.],[-1,0]]); I=np.eye(2); S=[np.kron(x,I),np.kron(z,I),np.kron(y,y)]; J=np.kron(y,x); B=[np.kron(s,np.eye(alike)) for s in S]+([np.kron(J,np.eye(alike))] if mass else [])
    assert all(np.allclose(a@b+b@a,0) for i,a in enumerate(S+[J]) for b in (S+[J])[:i]); N=4*alike; T=[]
    for i in range(N):
        for j in range(i): t=np.zeros((N,N)); t[i,j]=1; t[j,i]=-1; T.append(t)
    M=np.array([np.concatenate([(t@b-b@t).ravel() for b in B]) for t in T]); u,s,v=np.linalg.svd(M.T,full_matrices=True); s=np.concatenate([s,np.zeros(len(T)-len(s))]); K=[sum(c*t for c,t in zip(r,T)) for r in v[s<1e-9]]
    agree=all(np.allclose(a@b,b@a) for a in K for b in K); return len(K),agree
def by_table(n,m2,eps=.03):
    P=np.arange(n); X,Y,Z=[a.ravel() for a in np.meshgrid(P,P,P,indexing='ij')]; ix=lambda x,y,z: (x%n)*n*n+(y%n)*n+z%n; I=ix(X,Y,Z); q=2*np.pi/n; c=lambda x: math.sqrt(2)*np.cos(q*x); out=[]
    def cost(a,turn):
        H=np.zeros((n**3,)*2,complex); H[I,I]=6+m2+turn*2*a*(c(X+1)-c(X-1))/2
        for J,ph in ((ix(X+1,Y,Z),0*c(X)),(ix(X,Y+1,Z),a*c(X)),(ix(X,Y,Z+1),0*c(X))): H[I,J]-=np.exp(1j*ph); H[J,I]-=np.exp(-1j*ph)
        return np.sqrt(np.linalg.eigvalsh(H)).sum()/n**3
    z=cost(0,0); Q=4*math.sin(q/2)**2; return [2*2*(cost(eps,t)-z)/eps**2/Q for t in (0,1)] # both waves; without and with the turn of its own
def by_waves(n,q,m2=0.,half=.5):
    k=2*np.pi*(np.arange(n)+half)/n; h=k[:n//2] if half else k; w=(4 if half else 1)/n**3; d=2*np.pi*q/n; a,b=2-2*np.cos(k)[:,None,None],2-2*np.cos(k+d)[:,None,None]; cy,cz=np.cos(h)[None,:,None],np.cos(h)[None,None,:]; r=4-2*cy-2*cz+m2; E,F=np.sqrt(a+r),np.sqrt(b+r); Q=4*math.sin(d/2)**2; g=1/(E*F*(E+F))
    go=2*(cy/(2*E)-(1-cy**2)*g).sum()*w/Q*2; turn=-4*g.sum()*w*math.sin(d)**2/Q; return go,turn
if __name__=='__main__':
    print('1. (alike, free names, do they agree with each other; and with a mass)',[(a,*names(a,False),*names(a,True)) for a in (1,2,3)])
    for n in (8,10): t=by_table(n,.25); g=by_waves(n,1,.25,0); print('2. net of',n,': by the table (going, with the turn of its own)',[round(float(x),4) for x in t],', by waves',[round(float(g[0]),4),round(float(sum(g)),4)])
    n=384; row=[(q,*by_waves(n,q)) for q in (4,8,16,32,64)]; print('3. (wave length in links, added by going, by the turn of its own, both)',[(n//q,round(float(a),4),round(float(b),4),round(float(a+b),4)) for q,a,b in row]); print('   more for each doubling',[(round(float(x[1]-y[1]),4),round(float(x[2]-y[2]),4)) for x,y in zip(row,row[1:])],'; by hand',round(math.log(2)/(12*math.pi**2),4),round(-math.log(2)/math.pi**2,4))
    for name,eights in (('one place of eight',1),('eight of them, as on the net of step 506',8)):
        b=(11-eights/2)/(12*math.pi**2); print('4.',name,': 1/g^2 less by',round(b,4),'times the logarithm of the distance; no end at 10 to the power of',[(k,round(k/b/math.log(10),1)) for k in (.25,1,2,4)],'(the count k of each link first)')
