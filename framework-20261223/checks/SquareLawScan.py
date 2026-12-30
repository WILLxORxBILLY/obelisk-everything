"""Step 158, second road. Everything that can be made on a net with no end, a start item with weight w, a thing with the product: P(d) = w S(d) + 2 * sum of P(e) P(d - e), d other than 0.
1. The row: numbers of things by size, by the rule for things and not by waves; how fast they grow. 2. The row at the edge, w = pi^2/128: P(d) = 1/(4(4d^2 - 1)), put into the rule. 3. The square law
on the row, on counts added up by size. 4. The edge weight of the row, the square and the cubic net, and how P falls with the distance there. Python standard library only. Agent-written, Dec 30, 2026."""
from math import pi,cos,sqrt,fsum
from itertools import product
M=22; N=[None,{1:1,-1:1}]
for m in range(2,M+1):
    A={}
    for a in range(1,m):
        for e,x in N[a].items():
            for f,y in N[m-a].items():
                if e+f: A[e+f]=A.get(e+f,0)+2*x*y
    N.append(A)
t=[0]+[sum(N[m].values()) for m in range(1,M+1)]; print('row: things of 1, 2, 3, ... start items that go from a place:',t[1:9])
g=[sqrt(t[m+2]/t[m]*((m+2)/m)**1.5) for m in range(1,M-1)]; print('growth for each further start item (over two items, m^(-3/2) taken out):',[round(x,3) for x in g[-4:]],'| 128/pi^2 =',round(128/pi**2,3)); assert abs(g[-1]-128/pi**2)<.15
w=pi**2/128; P=lambda d:1/(4*(4*d*d-1)) if d else 0.; K=20000
for d in (1,2,3,10):
    s=(w if d==1 else 0)+2*fsum(P(e)*P(d-e) for e in range(-K,K+1)); assert abs(s-P(d))<1e-11; print('at the edge, d =',d,': 1/(4(4d^2-1)) =',round(P(d),10),'| start + 2 x sum =',round(s,10))
w=.05; p=lambda q:sum(w**m*sum(v*cos(q*d) for d,v in N[m].items()) for m in range(1,M+1)); e0=1-4*p(0.); s0=2.
print('square law on the row, w = 0.05, sizes up to',M,': e^2 less (e0^2 + 8w(s0 - s)) at five waves:',['%.1e'%((1-4*p(q))**2-e0**2-8*w*(s0-2*cos(q))) for q in (.3,.8,1.4,2.2,3.1)])
def edge(k,L):   # mean over all waves of sqrt(s0 - s), and P(d) at the edge
    a=[2*pi*(i+.5)/L for i in range(L)]; c=[2-2*cos(x) for x in a]
    return a,c
for k,L,D in ((1,4000,((5,),(20,))),(2,400,((5,0),(3,4),(10,0),(6,8))),(3,72,((3,0,0),(2,2,1),(6,0,0),(4,4,2)))):
    a,c=edge(k,L); half=range(L//2); mean=0.; out=[0.]*len(D); n=0
    cs=[[[cos(x*d[i]) for x in a] for i in range(k)] for d in D]
    for ix in product(half,repeat=k):       # the net is alike under each axis turned round, so half of each axis is enough
        r=sqrt(sum(c[i] for i in ix)); mean+=r; n+=1
        for j in range(len(D)):
            f=r
            for q in range(k): f*=cs[j][q][ix[q]]
            out[j]-=f
    mean/=n; wc=1/(8*mean**2); amp=sqrt(8*wc)/4; pd=[amp*o/n for o in out]; far={1:1/pi,2:1/(2*pi),3:1/pi**2}[k]*amp
    print('%d dimensions: edge weight %.5f, so %.3f times as many things for each further start item |'%(k,wc,1/wc),'P times distance^%d:'%(k+1),{d:round(v*sum(x*x for x in d)**((k+1)/2),5) for d,v in zip(D,pd)},'| far away it should be',round(far,5),flush=True)
