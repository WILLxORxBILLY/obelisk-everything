"""How fast a place beats is a name (CHAIN step 674). Agent-written, Jan 2, 2027. Proof: BeatIsAName.lean.
1. Do things hold back a difference of beats, as they hold back a difference of angles (step 578)? The net of step 578 with an i, things with a mass M, each wave that turns back held by one thing. At place x all counts 1 + u cos(2 pi x / n), links at the mean of their two ends. The second difference of the cost for each place, over u^2 and over the square of the wave number. If it is above 0, a difference costs something, and like would pull like. If it is below 0, like pushes like.
2. A mass in a box of n places each way, with nothing at its border. Lengths by k lap w = rho, beats by lap (u + w) = 0. Is u = - w, and how does u fall off? And how far do things and light fall, by step 518: the pull on a mass is the slope of u, and on light the slope of u - w."""
import math
import numpy as np
def cost(n,M,u):
    P=np.arange(n); X,Y,Z=[a.ravel() for a in np.meshgrid(P,P,P,indexing='ij')]; ix=lambda x,y,z: (x%n)*n*n+(y%n)*n+z%n; I=ix(X,Y,Z); N=lambda x: 1+u*math.sqrt(2)*np.cos(2*np.pi*x/n); H=np.zeros((n**3,)*2,complex); H[I,I]=M*(-1.)**(X+Y+Z)*N(X)
    for J,s,c in ((ix(X+1,Y,Z),np.ones(n**3),(N(X)+N(X+1))/2),(ix(X,Y+1,Z),(-1.)**X,N(X)),(ix(X,Y,Z+1),(-1.)**(X+Y),N(X))): H[I,J]+=-.5j*s*c; H[J,I]+=.5j*s*c
    w=np.linalg.eigvalsh(H); return float(w[w<0].sum())/n**3
def box(n):
    k=np.pi*np.arange(1,n+1)/(n+1); S=np.sqrt(2/(n+1))*np.sin(np.outer(np.arange(1,n+1),k)); W=sum(np.meshgrid(*[2-2*np.cos(k)]*3,indexing='ij'))
    def turn(f):
        for i in range(3): f=np.moveaxis(np.tensordot(S,f,(1,i)),0,i)
        return f
    return lambda q: turn(turn(q)/W)
if __name__=='__main__':
    for M in (0.,.5):
        row=[]
        for n in (6,8,10): e=.05; z=cost(n,M,0); d=(cost(n,M,e)+cost(n,M,-e)-2*z)/e**2; row.append((n,round(d/(4*math.sin(math.pi/n)**2),4)))
        print('1. things of mass',M,': (wave length in links, second difference over the square of the wave number)',row)
    n=63; inv=box(n); rho=np.zeros((n,)*3); m=n//2; rho[m,m,m]=1; w=inv(rho); lap=lambda f: 6*f-sum(np.pad(f,1)[tuple(slice(1+(s if i==d else 0),n+1+(s if i==d else 0)) for i in range(3))] for d in range(3) for s in (1,-1)); u=-inv(lap(w)); print('2. mass 1, k = 1 : u = - w',bool(np.allclose(u,-w)),'; 4 pi r u at 4, 8 and 12 links, against the same with no border, by hand -1 and a little more',[round(float(4*math.pi*r*u[m+r,m,m]),3) for r in (4,8,12)],'; pull on light over pull on a mass',round(float(((u-w)[m+9,m,m]-(u-w)[m+7,m,m])/(u[m+9,m,m]-u[m+7,m,m])),3))
