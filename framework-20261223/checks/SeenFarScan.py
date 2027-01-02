"""How strong is a charge, seen from far? (CHAIN step 578.) Agent-written, Jan 2, 2027. Proof: SeenFar.lean.
The net of steps 490 and 538 with an i: one number for each point, steps with the signs of a winning ring, a mass M. Eight points are two alike with four numbers each. Each wave that turns back is held by one thing (things are odd, step 514), and this is what "nothing there" means here. Light is an angle on each link, and a push V on each place. What does it cost the things? That adds to 1/e^2, the count that light has of its own: P_E by a push, P_B by what goes round the squares. Rounds are taken short here.
1. By the whole table of a closed net of 8 or 10 places each way, and by the sum over waves: the same?
2. What the things add, seen at wave number q, with hardly any mass: how much more for each doubling of the distance? Is it the same for push and for round the squares, so that light has one speed, that of things? By hand: 2 ln 2 / (6 pi^2).
3. From very far, with mass M: what is added in all, and how strong is a charge if light has no count of its own, and if each link counts 1?"""
import math
import numpy as np
def by_table(n,M,eps=.02): # second difference of the cost, by a push and by an angle that go as cos(2 pi x / n)
    P=np.arange(n); X,Y,Z=[a.ravel() for a in np.meshgrid(P,P,P,indexing='ij')]; ix=lambda x,y,z: (x%n)*n*n+(y%n)*n+z%n; I=ix(X,Y,Z); q=2*np.pi/n; c=math.sqrt(2)*np.cos(q*X)
    def cost(v,a):
        H=np.zeros((n**3,)*2,complex); H[I,I]=M*(-1.)**(X+Y+Z)+v*c
        for J,sg,ph in ((ix(X+1,Y,Z),np.ones(n**3),0*c),(ix(X,Y+1,Z),(-1.)**X,a*c),(ix(X,Y,Z+1),(-1.)**(X+Y),0*c)): H[I,J]+=-.5j*sg*np.exp(1j*ph); H[J,I]+=.5j*sg*np.exp(-1j*ph)
        w=np.linalg.eigvalsh(H); return w[w<0].sum()/n**3
    z=cost(0,0); Q=4*math.sin(q/2)**2; return -2*(cost(eps,0)-z)/eps**2/Q,2*(cost(0,eps)-z)/eps**2/Q
def by_waves(n,q,M,half=.5): # q: how many times 2 pi / n
    k=2*np.pi*(np.arange(n)+half)/n; m=n//4; h=2*np.pi*(np.arange(m)+.5)/n if half else None; kx=k[:,None,None]
    if half: ky,kz,w=h[None,:,None],h[None,None,:],16/n**3
    else: ky,kz,w=k[None,:,None],k[None,None,:],1/n**3
    d=2*np.pi*q/n; s,t=np.sin(kx),np.sin(kx+d); y2=np.sin(ky)**2; r=y2+np.sin(kz)**2+M*M; E,F=np.sqrt(s*s+r),np.sqrt(t*t+r); nn=(s*t+r)/(E*F); Q=4*math.sin(d/2)**2
    push=((1-nn)/(E+F)).sum()*w; para=((1-y2)*(1+nn-2*y2/(E*F))/(E+F)).sum()*w; dia=(y2/E+0*F).sum()*w; return 2*push/Q/4,2*(dia-para)/Q/4 # a quarter: four numbers at each place are four copies of this net
def from_far(M,N=40): # q = 0 : the sum of cos^2 (E^2 - sin^2) / (2 E^5), all corners, with a fine look near the corner
    g,w=np.polynomial.legendre.leggauss(N); a,wa=(g+1)/2,w/2; L=np.log(np.pi/2); lo=math.log(M)-12; parts=np.linspace(lo,L,max(4,int((L-lo)/3))); tot=0
    for u,v in zip(parts,parts[1:]):
        r=np.exp(u+(v-u)*a); R=r[:,None,None]; A=a[None,:,None]; B=a[None,None,:]; S=[np.sin(R)**2,np.sin(R*A)**2,np.sin(R*B)**2]; E2=sum(S)+M*M; f=sum((1-x)*(E2-x) for x in S)/3/(2*E2**2.5); tot+=(f*R**3*(v-u)*wa[:,None,None]*wa[None,:,None]*wa[None,None,:]).sum()*3
    return tot*64/(2*np.pi)**3/4 # 8 corners, 8 parts of each
if __name__=='__main__':
    for n,M in ((8,.5),(10,.5)): print('1. net of',n,', M =',M,': by the table (push, round the squares)',tuple(round(float(x),4) for x in by_table(n,M)),', by waves',tuple(round(float(x),4) for x in by_waves(n,1,M,0)))
    n=768; row=[(q,*by_waves(n,q,1e-3)) for q in (8,16,32,64,128)]; print('2. (wave length in links, added by a push, added round the squares)',[(n//q,round(float(a),4),round(float(b),4)) for q,a,b in row],'; more for each doubling',[(round(float(x[1]-y[1]),4),round(float(x[2]-y[2]),4)) for x,y in zip(row,row[1:])],'; by hand',round(2*math.log(2)/(6*math.pi**2),4))
    print('3. check at M = 0.1 : one sum',round(float(from_far(.1)),5),', waves with the longest wave of a net of 512',round(float(by_waves(512,1,.1)[0]),5))
    for p in (1,3,6,12,22): a=float(from_far(10.**-p)); print('3. M = 10^-%d : added'%p,round(a,4),'; e^2 if light has no count of its own',round(1/a,2),', if each link counts 1',round(1/(1+a),3),'; 4 pi / e^2 :',round(4*math.pi*a,1),'and',round(4*math.pi*(1+a),1))
