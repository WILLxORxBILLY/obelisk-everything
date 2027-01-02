"""What keeps a mass small? Three cures tried (CHAIN step 554). Agent-written, Jan 2, 2027.
The net of step 490 in D directions. In the last one links count p and q by turns (step 542), in the others r. Each wave has E^2 = 4 r^2 (sum of sin^2 of the others) + p^2 + q^2 - 2 p q cos 2k, and the logarithm of the number of ways is half the sum of log(1 + E^2), here for each point of a net without end. m = (p - q) / (p + q).
1. Each link counts 1, or it costs something to differ from it: kappa m^2 for each point. How much do the ways gain by m, and for which kappa is there a small m? (the Lincoln session's cure)
2. The count of a link only grows, each round by how often it acts in the ways (the Ellis session's cure). Does m stay where it is?
3. Why: how much more often does the link that counts more act? If it were just in the measure of its count, m would stay."""
import math
import numpy as np
def grid(D,n): k=(np.arange(n)+.5)*np.pi/n; K=np.meshgrid(*[k]*D,indexing='ij'); return sum(4*np.sin(x)**2 for x in K[:-1])+0*K[-1],np.cos(2*K[-1])
class Net:
    def __init__(s,D): s.D=D; s.o,s.c=grid(D,{1:4000,2:400,3:60}[D])
    def W(s,p,q,r): return float(np.log1p(r*r*s.o+p*p+q*q-2*p*q*s.c).mean()/2)
    def acts(s,p,q,r): # how often a link acts, in all ways weighted as they count: half of g d/dg of the logarithm. For p and q two points share a link, and each point has one of each
        x=1/(1+r*r*s.o+p*p+q*q-2*p*q*s.c); return float((p*(p-q*s.c)*x).mean()),float((q*(q-p*s.c)*x).mean()),float((r*r*s.o*x).mean()/2/max(1,s.D-1))
if __name__=='__main__':
    for D in (1,2,3):
        N=Net(D); w=lambda m: N.W(1+m,1-m,1)-N.W(1,1,1); a=w(.01)/1e-4; M=np.linspace(0,1,401); G=np.array([w(m) for m in M]); best=lambda kap: float(M[np.argmax(G-kap*M*M)]); steps=[(f,round(best(f*a),3)) for f in (.5,.8,.9,.95,.99,1.01)]
        fine=np.linspace(0,.2,2001); Gf=np.array([w(m) for m in fine]); need=next((f for f in np.linspace(1,.9,100001) if fine[np.argmax(Gf-f*a*fine**2)]>=.01),None)
        print('1.',D,'direction(s) : gain by m is',round(a,4),'m^2 at first, with m = 0.1, 0.03, 0.01 :',[round(w(m)/m/m,4) for m in (.1,.03,.01)],'; best m when the cost is this part of it',steps,'; for m = 0.01 the cost must be',round(float(need),6) if need else None,'of it')
    for D in (1,3):
        N=Net(D); en=lambda m: float(np.sqrt(N.o+(1+m)**2+(1-m)**2-2*(1-m*m)*N.c).mean()); print('1.',D,'direction(s), for the mean of E in place of the number of ways : gain over m^2 for m = 0.1, 0.03, 0.01 :',[round((en(m)-en(0))/m/m,3) for m in (.1,.03,.01)])
    for D in (1,3):
        N=Net(D); out=[]
        for start in (1,10):
            p,q,r=start*1.01,start*.99,start*1.; row=[]; t=0
            for T in (10,100,1000,10000):
                while t<T:
                    h=max(1,t//20); a,b,c=N.acts(p,q,r); p+=h*a; q+=h*b; r+=h*c; t+=h
                row.append((T,round((p-q)/(p+q),4)))
            out.append((start,row))
        print('2.',D,'direction(s), m = 0.01 at first, by (count of each link at first, (round, m))',out)
    for D in (1,2,3):
        N=Net(D); out=[]
        for g in (1,3,10,100): a,b,_=N.acts(g*1.001,g*.999,g); out.append((g,round(math.log(a/b)/math.log(1.001/.999),3)))
        print('3.',D,'direction(s) : (count of each link, by which power of the count it acts more often)',out)
