import numpy as np
from math import pi,sin
from fractions import Fraction as Fr
# exact numbers of things by size on an endless row: N[m][d] = things of m start items that join a place to the one d further on; [u,v] both orders
M=26; N=[None,{1:1,-1:1}]
for m in range(2,M+1):
    A={}
    for a in range(1,m):
        for e,x in N[a].items():
            for f,y in N[m-a].items():
                if e+f: A[e+f]=A.get(e+f,0)+2*x*y
    N.append(A)
t=[0]+[sum(N[m].values()) for m in range(1,M+1)]
print('row: things of m start items from a place:',t[1:8])
r=[t[m+1]/t[m] for m in range(1,M)]; # growth with the usual m^(-3/2) taken out
print('growth, corrected for m^(-3/2):',[round(r[m-1]*((m+1)/m)**1.5,4) for m in (5,10,15,20,25)],' 128/pi^2 =',round(128/pi**2,4))
# at the edge w = pi^2/128: P(d) = 1/(4(4d^2-1)) ?
w=pi**2/128; P=lambda d:1/(4*(4*d*d-1)) if d else 0.
for d in (1,2,3,7):
    s=sum(P(e)*P(d-e) for e in range(-200000,200001)); print('d',d,'P',round(P(d),8),' start + 2 sum:',round((w if d==1 else 0)+2*s,8))
# partial sums of the counts at the edge go to it
print('sum of N[m][d] w^m up to m =',M,':',[round(sum(N[m].get(d,0)*w**m for m in range(1,M+1)),5) for d in (1,2,3)],'against',[round(P(d),5) for d in (1,2,3)])
# the square law below the edge, on the square net, by iterating the rule itself
L=64; S=np.zeros((L,L)); 
for a,b in ((1,0),(-1,0),(0,1),(0,-1)): S[a%L,b%L]=1
for w2 in (.02,.028):
    Q=w2*S
    for _ in range(4000):
        C=np.real(np.fft.ifft2(np.fft.fft2(Q)**2)); C[0,0]=0; Q2=w2*S+2*C
        if abs(Q2-Q).max()<1e-16: break
        Q=Q2
    q=np.real(np.fft.fft2(Q)); s=np.real(np.fft.fft2(S)); e=1-4*q
    print('square net, w =',w2,'| total at a place',round(q[0,0],5),'| largest error of e^2 = e0^2 + 8w(s0 - s):',float(abs(e**2-e[0,0]**2-8*w2*(s[0,0]-s)).max()),'| mean of e over all waves',round(float(e.mean()),12))
