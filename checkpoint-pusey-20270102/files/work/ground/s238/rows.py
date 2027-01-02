import numpy as np, itertools
src=open('/home/user/obelisk-everything/framework-20261223/checks/ThreeWaysScan.py',encoding='utf8').read(); exec(src[:src.index("print('1. and 2.')")])
rng=np.random.default_rng(238)
def law(n,e,L,T):
    """the crowd of steps 230 and 234, and the same by rows of links: is it the same, thing by thing?"""
    G,V=start(n,e); on,s,act,*_=whole(G,V); N=len(V); m=N//2; box=(L,)*n; x=rng.integers(0,1<<N,box); y=x.copy(); same=True
    seat=lambda z,k:(z>>k)&1
    for t in range(T):
        # as before: act, then each thing goes on by its sign
        x=act[x]; z=np.zeros_like(x)
        for i in range(N): z|=np.roll(seat(x,i)<<i,tuple(V[i]),tuple(range(n)))
        x=z
        # by rows: for each meaning a row through each place; its even seat there holds v, its odd seat -v
        y=act[y]; w=np.zeros_like(y)
        for k in range(m):
            even,odd=seat(y,k),seat(y,k+m)
            even,odd=odd,even                                        # first set of links: joins the two seats of each place
            a=np.roll(odd,tuple(V[k]),tuple(range(n))); b=np.roll(even,tuple(-V[k]),tuple(range(n))); even,odd=a,b      # second set: joins the odd seat here with the even seat of the next place on the row
            w|=(even<<k)|(odd<<(k+m))
        y=w; same&=(x==y).all()
    return same
print('pair',law(2,[(0,1)],32,200),'row of 3',law(3,[(0,1),(1,2)],16,200))
