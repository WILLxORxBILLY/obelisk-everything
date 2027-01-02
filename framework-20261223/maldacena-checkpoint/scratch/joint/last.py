import sys; sys.argv=["full.py","none"]
exec(open("full.py").read())
cfg=[c for c in cf if sum(c)%2==0]
_,terms=build(4,0,cfg); T={}
def SS(A,x):
    if A not in T: T[A]=tens(terms,8,A)
    return ent(np.einsum('abk,k->ab',T[A],x)[:,:,None])
def I3(x): return SS((0,),x)+SS((1,),x)+SS((2,),x)-SS((0,1),x)-SS((0,3),x)-SS((0,2),x)+SS((3,),x)
sh=[round(I3(np.eye(8)[i]),4)+0 for i in range(8)]; print("ring lines 2 bits. I3 for the 8 definite loop states:",sh)
v=[]
for _ in range(6):
    x=rng.normal(size=8)+1j*rng.normal(size=8); v.append(round(I3(x/np.linalg.norm(x)),3))
print("I3 for 6 random superpositions:",v)
two=np.zeros(8); two[cfg.index((1,1,1,1))]=two[cfg.index((0,0,0,0))]=.5**.5; print("I3 for {no lines}+{whole ring}:",round(I3(two),4))
