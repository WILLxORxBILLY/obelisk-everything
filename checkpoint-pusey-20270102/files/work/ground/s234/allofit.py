import numpy as np, itertools
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); exec(src[:src.index("print('1. and 2.')")])
q=src[src.index("def null("):src.index("G2,V2=")]; exec(q); q=src[src.index("def slow("):src.index("print('  streams")]; exec(q)
def whole(G,V):
    """all of it: every thing at a place is turned by all that are other to it. What is there twice turns nothing in the end. So the odd ones turn, if they are silent to each other; else nothing happens"""
    F,perm,m=rules(G,V); N=len(V); P=1<<np.arange(N); s=np.arange(1<<N); on=((s[:,None]>>np.arange(N))&1).astype(np.int16); odd=(on[:,:m]+on[:,m:])==1; O=(F[:m,:m]%2)
    calm=np.einsum('si,ij,sj->s',odd.astype(int),O,odd.astype(int))==0; out=s.copy()
    for w in range(m):
        g=calm&odd[:,w]; b=((out[:,None]>>np.arange(N))&1); out=np.where(g,(b*P[perm[w]]).sum(1),out)
    return on,s,out,calm
for nm,n,e in (('pair',2,[(0,1)]),('row of 3',3,[(0,1),(1,2)])):
    G,V=start(n,e); on,s,o,calm=whole(G,V); N=len(V); m=N//2; ex=lambda x:((x[:,None]>>np.arange(N))&1); ch=ex(o)-on
    fl=lambda x,q:(x&~((1<<q)|(1<<(q+m))))|(((x>>q)&1)<<(q+m))|(((x>>(q+m))&1)<<q)
    print(nm,'states',len(s),'| calm',calm.sum(),'| changes',(o!=s).sum(),'| own way back',(o[o]==s).all(),'| count, direction kept',(ch.sum(1)==0).all() and (ch@V==0).all(),'| no sign read',all((o[fl(s,j)]==fl(o[s],j)).all() for j in range(m)),'| same as before',(o==mutual2(G,V)[2]).all())
    dirs=((1,0),(.5,3**.5/2),(1,.3)) if n==2 else ((1,0,0),(0,1,0),(0,0,1),(1,1,1),(1,2,3),(3,-1,2))
    print('  ',waves(G,V,o,on,.5,dirs,.01)); 
    K=kept(on,o,N) if 'kept' in globals() else None; print('   kept',K.shape[1],'sums',[sums(K,V,L) for L in ((6,8) if n==2 else (4,6))])
rng=np.random.default_rng(234); a=[]
for h in ((1,0,0),(0,1,0),(1,0,1),(1,0,-1),(1,1,1),(1,-1,1)):
    y,k=ripple1(G,V,o.astype(np.int16),h,(256,28,28),420,.2,rng); a.append('%.3f'%(fit(y,k*3**-.5,.5*k*k)[0]/k))
print(a)
