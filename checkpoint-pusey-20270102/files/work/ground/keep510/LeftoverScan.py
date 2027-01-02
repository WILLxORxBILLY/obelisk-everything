"""What is left over when squares do not quite add? (CHAIN step 510) Agent-written, Jan 2, 2027. Proofs: Leftover.lean, Mirror.lean.
Nets with the same law at each place (step 506), with the i of the place written as the i of numbers: two such numbers in a place, in two or three directions. Each link may turn by an angle, and round a square the angles add to F. Names at a place can be turned, so only F is a fact.
1. New names at each place, at random: does the number of ways change?
2. The number of ways without any F, and with one F on all squares of a closed net: by how much does its logarithm fall, over F^2 and the number of squares? Random angles: is the number ever greater than without?
3. F that goes up and down slowly: is the fall the same number times the sum of F^2 over all squares?
4. A wave that goes through a net with one F on all squares: does it go round in a circle, how large, and how fast? Beside it: the radius p / F, with p = k the turn from link to link."""
import itertools, math
import numpy as np
rng=np.random.default_rng(7)
sig=[np.array([[0,1],[1,0]],complex),np.array([[1,0],[0,-1]],complex),np.array([[0,-1j],[1j,0]])]
def net(L,ang): # closed; going all the way round turns the sign. ang[d][p]: the angle of the link from p in direction d
    P=list(itertools.product(*map(range,L))); at={p:i for i,p in enumerate(P)}; A=np.zeros((2*len(P),)*2,complex)
    for p in P:
        for d in range(len(L)):
            q=p[:d]+((p[d]+1)%L[d],)+p[d+1:]; B=sig[d]*np.exp(1j*ang[d][p])*(-1 if p[d]==L[d]-1 else 1); i,j=at[p],at[q]; A[2*i:2*i+2,2*j:2*j+2]+=B; A[2*j:2*j+2,2*i:2*i+2]-=B.conj().T
    return A
log=lambda A: np.linalg.slogdet(np.eye(len(A))+A)[1]
none=lambda L: [np.zeros(L) for _ in L]
def even(L,n): # one F on all squares of the first two directions: n whole turns in all
    F=2*math.pi*n/(L[0]*L[1]); a=none(L); x=np.arange(L[0]).reshape((-1,)+(1,)*(len(L)-1)); y=np.arange(L[1]).reshape((1,-1)+(1,)*(len(L)-2)); a[1]=a[1]+F*x; a[0][L[0]-1]=(-F*L[0]*y)[0]; return F,a
def rings(L,a): return [a[d]+np.roll(a[e],-1,d)-np.roll(a[d],-1,e)-a[e] for d,e in itertools.combinations(range(len(L)),2)]
if __name__=='__main__':
    for L in ((8,8),(6,6,6)):
        a=[rng.normal(size=L) for _ in L]; al=rng.uniform(0,2*math.pi,size=L); b=[x+np.roll(al,-1,d)-al for d,x in enumerate(a)]; print('1.',L,': new names at each place leave the number of ways as it is',bool(abs(log(net(L,a))-log(net(L,b)))<1e-9))
    for L in ((12,12),(16,16),(20,20),(8,8,8)):
        top=log(net(L,none(L))); out=[]
        for n in (1,2,3): F,a=even(L,n); out.append(round(float((top-log(net(L,a)))/(F*F*math.prod(L))),4))
        more=sum(log(net(L,[rng.normal(size=L)*s for _ in L]))>top+1e-9 for s in (.01,.1,.5,1,3) for _ in range(4 if len(L)<3 else 1)); print('2.',L,': fall of the logarithm, over F^2 and the squares, for 1, 2, 3 whole turns',out,'; random angles, more ways than without',more)
    L=(24,24); top=log(net(L,none(L))); x=np.arange(24)
    for m,h in ((1,.02),(1,.1),(2,.05)):
        a=none(L); a[1]=a[1]+(h*np.sin(2*math.pi*m*x/24))[:,None]; S=sum(float((r**2).sum()) for r in rings(L,a)); print('3.',L,': F goes up and down',m,'time(s), height of the angles',h,': fall over the sum of F^2',round(float((top-log(net(L,a)))/S),4))
    N=128; F=.05; X,Y=np.meshgrid(np.arange(N)-N//2,np.arange(N)-N//2,indexing='ij'); uy=np.exp(1j*F*X) # angles F x on the links up; the wave does not come to the border
    def act(f): return sig[0]@(np.roll(f,-1,1)-np.roll(f,1,1)).reshape(2,-1)+sig[1]@(uy*np.roll(f,-1,2)-np.roll(uy.conj()*f,1,2)).reshape(2,-1)
    A=lambda f: act(f).reshape(2,N,N)
    def round_(f): # (1 + A) / (1 - A) f = (1 + A)^2 / (1 - A^2) f
        b=A(f)+f; b=A(b)+b; x=b.copy()/2; r=b-(x-A(A(x))); p=r.copy(); s=(abs(r)**2).sum()
        while s>1e-20: q=p-A(A(p)); al=s/(p.conj()*q).sum().real; x+=al*p; r-=al*q; t=(abs(r)**2).sum(); p=r+t/s*p; s=t
        return x
    for k in (.6,.9):
        R=k/F; g=np.exp(-((X-0)**2+(Y+R)**2)/(2*6.0**2)+1j*k*X); v=np.linalg.eigh(-1j*2j*math.sin(k)*sig[0])[1]; f=[v[:,i][:,None,None]*g for i in (0,1)][1]; path=[]
        for t in range(0,int(2*math.pi*R/4)+2):
            w=(abs(f)**2).sum(0); w/=w.sum(); path.append((float((w*X).sum()),float((w*Y).sum()))); f=round_(f)
        c=np.array(path); half=c[:int(len(c)*.8)]; M=np.c_[2*half,np.ones(len(half))]; s=np.linalg.lstsq(M,(half**2).sum(1),rcond=None)[0]; rad=math.sqrt(s[2]+s[0]**2+s[1]**2); off=float(np.abs(np.hypot(half[:,0]-s[0],half[:,1]-s[1])-rad).max()); sp=float(np.hypot(*(c[1:5]-c[:4]).T).mean())
        print('4. F =',F,', k =',k,': the middle of the wave goes round in a circle of radius',round(rad,1),', k / F =',round(R,1),', off it by at most',round(off,1),', links in each round',round(sp,2)); np.save('path%d.npy'%round(10*k),c) if __import__('os').environ.get('KEEP_PATH') else None
