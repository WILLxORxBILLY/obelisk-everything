"""What is left over when squares do not quite add? (CHAIN step 510) Agent-written, Jan 2, 2027. Proofs: RingAngle.lean, Mirror.lean.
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
    N=192
    X,Y=np.meshgrid(np.arange(N)-N//2,np.arange(N)-N//2,indexing='ij'); q=2*math.pi*np.fft.fftfreq(N); Q=np.meshgrid(q,q,indexing='ij')
    def run(F,k,width,rounds): # a wave that goes to the right, all of one sign of turning, and one F on all squares: angles F x on the links up. It does not come to the border
        uy=np.exp(1j*F*X)
        def A(f): return ((sig[0]@(np.roll(f,-1,1)-np.roll(f,1,1)).reshape(2,-1))+(sig[1]@(uy*np.roll(f,-1,2)-np.roll(uy.conj()*f,1,2)).reshape(2,-1))).reshape(2,N,N)
        def turn(f): # (1 + A) / (1 - A) f = (1 + A)^2 / (1 - A^2) f
            b=A(f)+f; b=A(b)+b; x=b/2; r=b-(x-A(A(x))); p=r.copy(); s=(abs(r)**2).sum()
            while s>1e-18: z=p-A(A(p)); al=s/(p.conj()*z).sum().real; x+=al*p; r-=al*z; t=(abs(r)**2).sum(); p=r+t/s*p; s=t
            return x
        R=k/F if F else 0; g=np.fft.fft2(np.exp(-(X**2+(Y+R)**2)/(4*width**2)+1j*k*X)); n=np.sqrt(np.sin(Q[0])**2+np.sin(Q[1])**2)+1e-15; a,b=np.sin(Q[0])/n,np.sin(Q[1])/n; f=np.array([g+a*g-b*g,-g-a*g-b*g]) # the half of one sign
        f=np.array([np.fft.ifft2(x) for x in f]); f/=math.sqrt((abs(f)**2).sum()); path=[]; film=[]
        for t in range(rounds+1):
            w=(abs(f)**2).sum(0); path.append((float((w*np.hypot(X,Y)).sum()),math.atan2(float((w*Y).sum()),float((w*X).sum())),float((w*X).sum()))); film.append(w); f=turn(f)
        return np.array(path),film
    import sys; sys.path.insert(0,sys.argv[1]); import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    from matplotlib.colors import LinearSegmentedColormap
    cm=LinearSegmentedColormap.from_list('b',['#fcfcfb','#b7d3f6','#3987e5','#0d366b']); k=.25; F=.006; fig,ax=plt.subplots(1,2,figsize=(10,6.1),facecolor='#fcfcfb')
    R=k/F
    for a,(Fi,title) in zip(ax,((0,'Nothing left over round the squares:\nthe wave goes straight on'),(F,'A small angle left over round each square:\nthe wave bends round'))):
        if Fi: c,film=run(F,k,10,40); dy=0
        else:
            c,film=run(0,k,10,30); dy=-R
        im=np.max([film[t]/film[t].max() for t in range(0,len(film),10)],axis=0); im=np.roll(im,int(round(dy)),1); im=np.roll(im,-45,0) if not Fi else im
        a.imshow(np.minimum(im,1).T**1.3,origin='lower',extent=[-N/2,N/2,-N/2,N/2],cmap=cm,interpolation='bilinear'); a.set_title(title,fontsize=12.5,color='#0b0b0b',pad=10); a.set_xlim(-72,72); a.set_ylim(-72,72); a.set_xticks([-50,0,50]); a.set_yticks([-50,0,50]); a.tick_params(colors='#52514e',length=0,labelsize=10); a.set_xlabel('links',color='#52514e',fontsize=11)
        for s_ in a.spines.values(): s_.set_color('#d9d8d4')
    fig.text(.5,.03,'One wave on a flat net of squares, starting to the right, shown every ten rounds. Each picture of it is shaded by its own darkest spot. Computed, not drawn.',ha='center',color='#52514e',fontsize=9.5)
    fig.subplots_adjust(left=.05,right=.985,top=.87,bottom=.16,wspace=.1); fig.savefig('bend.png',dpi=170)
