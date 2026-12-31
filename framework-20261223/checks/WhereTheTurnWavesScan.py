"""Where the turn makes a wave (CHAIN step 218). Agent-written, Dec 31, 2026. The act: new = g x (sum over the neighbours) - (the value before). g = 1 is the turn in whole numbers.
1. All connected nets of up to 11 places on which no wave has a neighbour sum of more than 2 times itself (J. H. Smith's theorem, 1970, checked). Complete: take away a place that does not cut such a net in two, and what is left is one of them, with less than 2. So each is one less by a place.
2. The act in whole numbers on each of them, from 1 at one place. 3. Nets of three neighbours and more. 4. Run 43's act as the mean of the row's turn over the directions; what one run does."""
import numpy as np, itertools, random
def top(A): return np.linalg.eigvalsh(A)[-1]
def key(A): return tuple(np.round(np.linalg.eigvalsh(A),6)+0.0),tuple(sorted(A.sum(0).astype(int)))
def name(A):
    n=len(A); d=sorted(A.sum(0).astype(int)); m=int(A.sum())//2
    if m==n: return 'ring' if set(d)=={2} else '?'
    if d[-1]<=2: return 'row'
    if d.count(3)==2: return 'row, a fork at each end'
    if d[-1]==4: return 'row, a fork at each end'      # five places: four about one
    c=int(np.argmax(A.sum(0))); arms=[]
    for b in np.flatnonzero(A[c]):
        k,p,q=1,c,b
        while True:
            z=[x for x in np.flatnonzero(A[q]) if x!=p]
            if not z: break
            p,q,k=q,z[0],k+1
        arms.append(k)
    arms.sort(); return 'row, a fork at one end' if arms[:2]==[1,1] else 'three arms %d %d %d'%tuple(arms)
below=[np.zeros((1,1))]; rows={}
def beats(A,T=400):
    A=A.astype(object); u=[0]*len(A); v=[1]+[0]*(len(A)-1); s=(tuple(u),tuple(v)); big=1; a,b=np.array(u,object),np.array(v,object)
    for t in range(1,T+1):
        a,b=b,A.dot(b)-a; big=max(big,max(abs(x) for x in b))
        if (tuple(a),tuple(b))==s: return 'back after %d, greatest %d'%(t,big)
    return 'not back in %d, greatest %d'%(T,big)
print('1, 2. nets where no neighbour sum is more than 2 times the wave; begin with 1 at one place')
for n in range(2,12):
    new,edge={}, {}
    for A in below:
        for r in range(1,min(4,n-1)+1):      # five links or more to the new place: root 5 > 2
            for S in itertools.combinations(range(n-1),r):
                B=np.zeros((n,n)); B[:-1,:-1]=A; B[-1,list(S)]=B[list(S),-1]=1
                s=top(B)
                if s<2-1e-9: new.setdefault(key(B),B)
                elif s<2+1e-9: edge.setdefault(key(B),B)
    below=list(new.values())
    print(' %2d places | below 2:'%n,'; '.join(sorted('%s (%s)'%(name(B),beats(B)) for B in below)))
    if edge: print('            just 2:','; '.join(sorted('%s (%s)'%(name(B),beats(B)) for B in edge.values())))
print('3. more neighbours: greatest whole number after 10, 20, 30, 40 beats, from 1 at one place, on nets without end; and the factor for each beat, (n + root(n^2 - 4))/2')
for k in (1,2,3):
    L={1:101,2:101,3:45}[k]; T={1:40,2:40,3:20}[k]; a=np.zeros((L,)*k,object if k<3 else np.int64); b=a.copy(); b[(L//2,)*k]=1; out=[]
    for t in range(1,T+1):
        a,b=b,sum(np.roll(b,e,x) for x in range(k) for e in (1,-1))-a
        if t%10==0: out.append('%.3g'%float(np.abs(b).max()))
    n=2*k; print('  %d direction(s):'%k,out,'| %.3f'%((n+np.sqrt(n*n-4))/2))
print("4. the row's turn along a direction picked by chance at each beat, square net 32 x 32, a bump 3 links wide, 24 beats")
rng=np.random.default_rng(218); L=32; x=np.minimum(np.arange(L),L-np.arange(L)); bump=np.exp(-(x[:,None]**2+x[None,:]**2)/18.)
def along(b,l): return np.roll(b,1,l)+np.roll(b,-1,l)
a,b=bump.copy(),bump.copy()
for t in range(24): a,b=b,.5*(along(b,0)+along(b,1))-a
for how in ('one pick for all','a pick for each place'):
    for M in (4000,):
        S=np.zeros((L,L)); Q=0
        for _ in range(M):
            u,v=bump.copy(),bump.copy()
            for t in range(24):
                p=rng.integers(2) if how=='one pick for all' else rng.integers(2,size=(L,L)); u,v=v,np.where(p==0,along(v,0),along(v,1))-u
            S+=v; Q+=(v**2).mean()
        print('  %s: mean of %d runs less the act of run 43: %.3f, one run less it: %.3f (root mean square); by chance alone the first would be %.3f'%(how,M,np.sqrt(((S/M-b)**2).mean()),np.sqrt(max(Q/M-(b**2).mean(),0)),np.sqrt(max(Q/M-(b**2).mean(),0)/M)))
for how in ('one pick for all','a pick for each place'):
    u,v=bump.copy(),bump.copy(); g=0.; T=4000
    for t in range(T):
        p=rng.integers(2) if how=='one pick for all' else rng.integers(2,size=(L,L)); u,v=v,np.where(p==0,along(v,0),along(v,1))-u; z=np.abs(v).max()+np.abs(u).max(); u/=z; v/=z; g+=np.log(z)
    print('  one long run, %s: grows by a factor of %.4f at each beat'%(how,np.exp(g/T)))
print('5. the greatest speed of all waves, 1,000,000 drawn for each line, by the formula g sin(a)/sin(w) (the Maldacena session); bound g x root k')
for k in (1,2,3):
    for g in (1/k,.8/k):
        a=rng.uniform(-np.pi,np.pi,(1000000,k)); a[:300000]*=.05; c=g*np.cos(a).sum(1); s=np.sqrt(1-c*c); ok=s>1e-3
        print('  %d direction(s), g = %.3f: %.5f | bound %.5f'%(k,g,np.sqrt(((g*np.sin(a[ok])/s[ok,None])**2).sum(1)).max(),g*np.sqrt(k)))
print('6. run 43 on a square net, 0 and then 1 at one place: the last place above 1/1000 of the greatest, in links beyond t/root 2; what can be touched ends at t along a row')
def near(b): s=np.zeros_like(b); s[1:]+=b[:-1]; s[:-1]+=b[1:]; s[:,1:]+=b[:,:-1]; s[:,:-1]+=b[:,1:]; return s
for T in (50,100,200,400):
    L=int(T*.72)+60; a=np.zeros((2*L+1,)*2); b=a.copy(); b[L,L]=1
    for t in range(1,T): a,b=b,.5*near(b)-a
    z=np.maximum(np.abs(a),np.abs(b)); m=z.max(); far=lambda v,l:np.flatnonzero(v>m/1000)[-1]*l-T/2**.5
    print('  t = %d: along a row %+.1f, along the slant %+.1f'%(T,far(z[L,L:],1),far(np.diagonal(z)[L:],2**.5)))
print('7. the turn by odd and even on a square net, 0 and then 1 at one place: how many places are odd, how many of them beyond the round edge, the farthest in links')
for T in (51,101,201):
    n=2*T+5; m=T+2; a=np.zeros((n,n),np.uint8); b=a.copy(); b[m,m]=1
    for t in range(1,T): s=np.zeros_like(b); s[1:]^=b[:-1]; s[:-1]^=b[1:]; s[:,1:]^=b[:,:-1]; s[:,:-1]^=b[:,1:]; a,b=b,s^a
    y,x=np.nonzero(b); x=x-m; y=y-m; print('  beat %d: %d, %d, %d'%(T,len(x),(2*(x*x+y*y)>(T-1)**2).sum(),(abs(x)+abs(y)).max()))
print('8. run 43 on a square net from 1 at one place, standing: the greatest amount, and the sum of the squares over two beats')
for T in (50,100,200,400):
    L=int(T*.72)+60; a=np.zeros((2*L+1,)*2); a[L,L]=1; b=.25*near(a)
    for t in range(1,T): a,b=b,.5*near(b)-a
    print('  beat %d: %.4f, %.3f'%(T,max(np.abs(a).max(),np.abs(b).max()),(a*a).sum()+(b*b).sum()))
print('9. with a mass the greatest speed is not the same all round (the Maldacena session): square net, f = 2g, greatest speed along a row over that along the slant')
for f in (1,.999,.99,.9,.5):
    g=f/2; a=np.concatenate((np.geomspace(1e-5,.1,200001),np.linspace(.1,np.pi-1e-6,400001))); q=1-(g*(np.cos(a)+1))**2; row=(g*np.sin(a)/np.sqrt(q)).max(); q=1-(2*g*np.cos(a))**2; sl=(2**.5*g*np.sin(a)/np.sqrt(q)).max(); print('  f = %.3f: %.4f | along the slant %.4f, bound %.4f'%(f,row/sl,sl,g*2**.5))
print('10. a direction picked at each beat: the factor by which the mean square of a wave grows at each beat (the greatest root of its 3 x 3 table)')
for w in ((np.pi,0),(np.pi/2,0),(.3,0)):
    c=2*np.cos(np.array(w)); print('  wave (%.2f, %.2f): %.3f'%(w+(np.abs(np.linalg.eigvals([[(c**2).mean(),-2*c.mean(),1],[c.mean(),-1,0],[1,0,0]])).max(),)))
