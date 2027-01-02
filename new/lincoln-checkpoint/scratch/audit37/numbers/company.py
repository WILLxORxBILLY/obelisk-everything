# Does "the order matters" look at the two only? The nine mirrors of a cube (as changes of each other), and the four among them that are the mirrors of a square.
import itertools
V=[(1,0,0),(0,1,0),(0,0,1)]+[t for t in itertools.product((-1,0,1),repeat=3) if sum(map(abs,t))==2 and next(a for a in t if a)>0]
norm=lambda t: tuple(-a for a in t) if next(a for a in t if a)<0 else tuple(t)
def R(u,w):
    d=2*sum(a*b for a,b in zip(u,w)); q=sum(a*a for a in u); return norm(tuple(b-d*a//q for a,b in zip(u,w)))
print(len(V),'things; carried along:',all(R(u,R(v,w))==R(R(u,v),R(u,w)) for u in V for v in V for w in V),'; undoable:',all(R(u,R(u,w))==w for u in V for w in V))
S4=[v for v in V if v[2]==0]
print('the four are closed:',all(R(u,w) in S4 for u in S4 for w in S4))
o=lambda u,w,W: any(R(u,R(w,k))!=R(w,R(u,k)) for k in W)
u,w=(1,0,0),(1,1,0)
print('is',u,'other to',w,'? among the four:',o(u,w,S4),'| among the nine:',o(u,w,V))
