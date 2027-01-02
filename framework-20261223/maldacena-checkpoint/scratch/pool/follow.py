import sys; sys.argv=[sys.argv[0],"none"]+sys.argv[1:]
from loops import *
from chain import link,turns
rng=np.random.default_rng(7)
def Sreg(nv,E,cfg,psi,A):
    T=tensor(nv,E,A,cfg); T=T[abs(T).sum((1,2))>0][:,abs(T).sum((0,2))>0]; return ent(np.einsum('abk,k->ab',T,psi)[:,:,None])
def I3(nm,psi):
    nv,E=G[nm]; cfg=loops(nv,E); s=lambda *A:Sreg(nv,E,cfg,psi,A)
    return s(0)+s(1)+s(2)-s(0,1)-s(1,2)-s(0,2)+s(0,1,2)
h=lambda p:H([p,1-p])
print("square, loop present with weight p: I3 (RT needs <= 0), h(p):",[(p,round(I3("square",np.array([math.sqrt(1-p),math.sqrt(p)])),4),round(h(p),4)) for p in(0,.1,.5,.9,1)])
v=[]
for _ in range(40):
    x=rng.normal(size=8)+1j*rng.normal(size=8); v.append(I3("K4",x/np.linalg.norm(x)))
print("K4, 40 random superpositions of loop states: I3 min/max",round(min(v),4),round(max(v),4)," sharp loop states:",[round(I3("K4",np.eye(8)[i]),4) for i in range(8)])
print("block sizes after contracting a scrambled vertex, relative to the mean:")
for m in(1,3,5,7,9):
    U=turns(m,4*m+6,rng); sz=[]
    for a in((3,4),(5,0)):
        for b in((3,4),(5,0)): sz.append(float((abs(link(*a,m)[:,None]*U*link(*b,m)[None,:])**2).sum())*2**m)
    sz2=[float((abs(link(*a,m)[:,None]*U*link(3,4,m)[None,:])**2).sum())*2**m for a in((5,5),(1,7))]
    print("  m",m,"blocks (line,line),(line,empty),(empty,line),(empty,empty):",[round(x,3) for x in sz]," | (5,5),(1,7) against (3,4):",[round(x,3) for x in sz2])
