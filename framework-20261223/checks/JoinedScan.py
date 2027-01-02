"""Light and charge in one run (CHAIN step 550). Agent-written, Jan 2, 2027. Proof: Joined.lean.
A closed net. Things are waves on places with four numbers that have an i, a mass, and a charge q = 1 or -1 (steps 502, 506, 534). Light is a number on each link and each square (step 526), and the angle on each link (step 510).
In each round:
  things  go by the round of all ways, with the angles on the links as they are;
  links   change by what goes round on the squares, less e q times what the things carry over them in this round;
  squares change by what goes round on the links;
  angles  change by c times what is on the links, one half before the things go and one half after the light. c is not chosen by hand: it is the one number for which nothing is lost in all.
1. Is what ends at each place still e times the charge there, after all rounds?
2. What the things have (half of how far one round turns them), what light has (the sum of all squares over 2), and the sum: how do they change?
3. Two lumps at rest, broad enough to stay whole for a while: how far from each other after some rounds, for like and for opposite charges, and with no charge?
4. With c turned round, so that much is lost: what then?"""
import math, sys
import numpy as np
import numpy.fft as ft
N=24; M=0.8
s0=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]).astype(complex)]; alpha=[np.kron(np.diag([1,-1]),s) for s in s0]; beta=np.kron(np.array([[0,1],[1,0]]),np.eye(2)).astype(complex)
on=lambda S,f: np.einsum('ab,bxyz->axyz',S,f)
def table(f,u): # (1/2) sum of steps with the angles, and i m beta. Steps count 1/2, so that things and light have one speed
    return sum(on(alpha[d],u[d]*np.roll(f,-1,d+1)-np.roll(u[d].conj()*f,1,d+1)) for d in range(3))/2+1j*M*on(beta,f)
def go(f,u): # (1 - A) new = (1 + A) old, by conjugate gradients on 1 - A^2
    A=lambda h: table(h,u); b=f+A(f); b=b+A(b); x=f.copy(); r=b-(x-A(A(x))); p=r.copy(); s=(abs(r)**2).sum()
    while s>1e-16: z=p-A(A(p)); a=s/(p.conj()*z).sum().real; x+=a*p; r-=a*z; t=(abs(r)**2).sum(); p=r+t/s*p; s=t
    return x
k=2*np.pi*ft.fftfreq(N); K=np.meshgrid(k,k,k,indexing='ij'); D=np.array([np.exp(1j*q)-1 for q in K]); D2=(abs(D)**2).sum(0)
fw=lambda a,d: np.roll(a,-1,d)-a; bw=lambda a,d: a-np.roll(a,1,d)
curl=lambda l: np.array([fw(l[(d+2)%3],(d+1)%3)-fw(l[(d+1)%3],(d+2)%3) for d in range(3)]); back=lambda s: np.array([bw(s[(d+2)%3],(d+1)%3)-bw(s[(d+1)%3],(d+2)%3) for d in range(3)]); out=lambda l: sum(bw(l[d],d) for d in range(3))
def light(l,s,j): # links less what goes round on squares, with the sign that loses nothing: l' - l = back(s' + s) - j, s' - s = - curl(l' + l)
    b=l+2*back(s)-back(curl(l))-j; B=ft.fftn(b,axes=(1,2,3)); l2=ft.ifftn((B+D*(D.conj()*B).sum(0))/(1+D2),axes=(1,2,3)).real; return l2,s-curl(l2+l)
def rest_light(q): Q=ft.fftn(q-q.mean()); D2_=np.where(D2>0,D2,1); w=Q/D2_; return np.array([-ft.ifftn(D[d]*w).real for d in range(3)]) # least cost with these ends (step 530)
def lump(c,width): # at rest, all of one way of turning
    X=np.meshgrid(*[np.arange(N)]*3,indexing='ij'); g=np.exp(-sum(((x-a+N/2)%N-N/2)**2 for x,a in zip(X,c))/(4*width**2)); S=np.array([np.sin(q) for q in K]); E=np.sqrt((S**2).sum(0)+M*M); G=ft.fftn(g); v=np.array([1,0,1,0])/math.sqrt(2); f=np.array([G*a for a in v]); f=f+(sum(on(alpha[d],S[d]*f) for d in range(3))+M*on(beta,f))/E; f=ft.ifftn(f,axes=(1,2,3)); return f/np.sqrt((abs(f)**2).sum())
def run(qs,e,rounds,r=8,c0=-1):
    c=N//2; th=[lump((c-r//2,c,c),2.5),lump((c+r//2,c,c),2.5)]; n=lambda: sum(q*(abs(f)**2).sum(0) for q,f in zip(qs,th)); l=rest_light(e*n()); s=np.zeros((3,N,N,N)); a=np.zeros((3,N,N,N)); log=[]; X=np.arange(N)-c
    # things have half of how far one round turns them
    have=lambda: sum(float(np.angle((f.conj()*go(f,np.exp(1j*q*a))).sum()))/2 for q,f in zip(qs,th)); lig=lambda: float((l**2).sum()+(s**2).sum())/2; middle=lambda f: float(((abs(f)**2).sum((0,2,3))*X).sum())
    for t in range(rounds+1):
        if t%(rounds//4)==0: log.append((t,have(),lig(),middle(th[1])-middle(th[0])))
        a=a+c0*e*l; j=np.zeros((3,N,N,N)); new=[]
        for q,f in zip(qs,th):
            u=np.exp(1j*q*a); g=go(f,u); new.append(g); h=g+f
            for d in range(3): j[d]-=e*q*(h.conj()*on(alpha[d],u[d]*np.roll(h,-1,d+1))).sum(0).real/2
        l,s=light(l,s,j); a=a+c0*e*l; th=new # c = - e: what things gain is what light gives, see Joined.work
    end=abs(out(l)-e*(n()-n().mean())).max(); return log,end
if __name__=='__main__':
    T=8; e=3; names=(('no charge',(1,1),0,-1),('like',(1,1),e,-1),('opposite',(1,-1),e,-1),('like, c turned round',(1,1),e,1)); res={nm:run(q,x,T,c0=c) for nm,q,x,c in names}
    print('1. what ends at each place is e times the charge there, off by less than 1e-6 after',T,'rounds',{k:bool(v[1]<1e-6) for k,v in res.items()})
    for nm in ('like','opposite','like, c turned round'): L=res[nm][0]; print('2.',nm,': (round, things, light, sum), less the first round',[(t,round(h-L[0][1],3),round(g-L[0][2],3),round(h+g-L[0][1]-L[0][2],3)) for t,h,g,_ in L])
    print('3. distance of the two middles, by round :',{nm:[(t,round(x,2)) for t,_,_,x in v[0]] for nm,v in res.items()}); z=res['no charge'][0]; print('3. the same, less that with no charge :',{nm:[round(x-y[3],2) for (_,_,_,x),y in zip(v[0],z)] for nm,v in res.items() if nm!='no charge'})
