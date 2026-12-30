"""Step 190, second road. A square net with no end (here 1,024 by 1,024 places, closed), everything that can be made, counted at the edge weight (steps 158 and 164): the weight P(d) of all things that join two
places d apart. For a region A: C(A), the weight of all things with one end in A and one outside, that is, of all that is other to A. Squares, squares on their corner, and round pieces. Against the ordinary
length of the border, and against the number of links it cuts. Then the same below the edge. Needs numpy. Agent-written, Dec 30, 2026."""
import numpy as np
N=1024; t=2*np.pi*np.fft.fftfreq(N); g=2*(1-np.cos(t)); S=np.sqrt(g[:,None]+g[None,:])
def weights(e0):
    lo,hi=0,3
    for _ in range(70):      # nothing joins a place to itself: the mean of e is 1
        m=(lo+hi)/2
        if np.sqrt(e0**2+(m*S)**2).mean()<1: lo=m
        else: hi=m
    return lo,np.fft.ifft2((1-np.sqrt(e0**2+(lo*S)**2))/4).real
x=np.arange(N)-N//2; X,Y=np.meshgrid(x,x,indexing='ij')
def region(kind,s):
    A={'square':(X>=0)&(X<s)&(Y>=0)&(Y<s),'on its corner':np.abs(X)+np.abs(Y)<=s,'round':X*X+Y*Y<=s*s}[kind]
    links=sum(int((A&~np.roll(A,k,ax)).sum()) for ax in (0,1) for k in (1,-1))
    border={'square':4*s,'on its corner':4*2**.5*(s+.5),'round':2*np.pi*(A.sum()/np.pi)**.5}[kind]
    return A.astype(float),border,links
def C(P,A): return float((P*(A.sum()-np.fft.ifft2(np.abs(np.fft.fft2(A))**2).real)).sum())
c,P=weights(0); k=c/(8*np.pi)
A,_,_=region('round',3); pts=np.argwhere(A>0); direct=sum(P.sum()-sum(P[(q-p)[0],(q-p)[1]] for q in pts) for p in pts); assert abs(direct-C(P,A))<1e-9
print('edge weight w = %.5f. P at (20,0) and (12,16), both 20 away, times 20^3 / kappa: %.3f, %.3f, kappa = sqrt(8w)/(8 pi) = %.5f'%(c*c/8,P[20,0]*8000/k,P[12,16]*8000/k,k))
for kind,sizes in (('square',(32,64,128)),('on its corner',(22,45,90)),('round',(20,40,80))):
    r=[(b,l,C(P,A)) for A,b,l in (region(kind,s) for s in sizes)]
    print('%-14s'%kind,'border',['%.0f'%b for b,_,_ in r],'links cut',[l for _,l,_ in r],'C',['%.2f'%v for *_,v in r],'| growth of C / border for each doubling, over 2 kappa log 2:',['%.3f'%((r[i+1][2]/r[i+1][0]-r[i][2]/r[i][0])/(2*k*np.log(r[i+1][0]/r[i][0]))) for i in (0,1)])
print('C / border itself at the edge, for square, on its corner, round, at borders near 128, 256, 512:',[['%.4f'%(C(P,A)/b) for A,b,_ in (region(kd,s) for kd,s in row)] for row in ((('square',32),('on its corner',22),('round',20)),(('square',64),('on its corner',45),('round',40)),(('square',128),('on its corner',90),('round',80)))])
for e0 in (.3,.1):
    _,Q=weights(e0); print('below the edge, e0 =',e0,': C / border for square, on its corner, round, at two sizes:',[['%.4f'%(C(Q,A)/b) for A,b,_ in (region(kd,s) for s in ss)] for kd,ss in (('square',(64,128)),('on its corner',(45,90)),('round',(40,80)))])
# what is shared just adds up, for weights at random; and the spread of the number of free electrons in a region is a cut of the same form (the Maldacena session's points)
rng=np.random.default_rng(190); n=60; W=rng.random((n,n)); W=W+W.T; np.fill_diagonal(W,0)
cut=lambda s:W[np.ix_(s,[q for q in range(n) if q not in set(s)])].sum(); sh=lambda a,b:cut(a)+cut(b)-cut(a+b); a,b,d=list(range(9)),list(range(9,22)),list(range(30,41)); assert abs(sh(a,b+d)-sh(a,b)-sh(a,d))<1e-9
M=24; k_=2*np.pi*np.fft.fftfreq(M); g=np.fft.ifft2((k_[:,None]**2+k_[None,:]**2<1.5**2).astype(float)).real; q=np.array([(u,v) for u in range(M) for v in range(M)])
G_=g[(q[:,None,0]-q[None,:,0])%M,(q[:,None,1]-q[None,:,1])%M]; m=(q[:,0]<8)&(q[:,1]<8); I=G_[np.ix_(m,m)]; v1=np.trace(I@(np.eye(m.sum())-I)); v2=(G_[np.ix_(m,~m)]**2).sum(); assert abs(v1-v2)<1e-9
print('what is shared just adds up: yes. Free electrons, 24 by 24, a piece of 8 by 8: spread of the number %.6f, sum of |G|^2 across the border %.6f'%(v1,v2))
