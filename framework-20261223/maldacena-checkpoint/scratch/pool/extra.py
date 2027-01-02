import sys; sys.path.insert(0,'../checks')
from area import *
import codes as C
# 1. spectrum behind 1.1414 in the pentagon code
(n,st,lg),_=C.twotile(); V0=word_code(n,[C.show(s,n) for s in st]); A=(0,1,4,6)
V,_=np.linalg.qr(pool(2,1,"YYYZIIYI")@pool(2,1,"XIYZYIZI")@V0); r=analyse(V,A,n)
for Q,(da,db,ar) in zip(r["Q"],r["blocks"]):
    t=split(V@Q/math.sqrt(Q.shape[1]),A,n); rho=np.einsum('abk,cbk->ac',t,t.conj()); e=np.linalg.eigvalsh(rho)[::-1]
    print("pentagon block: da,db",da,db,"area",round(ar,4),"side-A spectrum x625:",[round(x*625,3) for x in e if x>1e-9])
# 2. linear response of the entropy to the shared question on the four-cell code
V0=word_code(4,["ZZII","IIZI","IIIZ"]); V,_=np.linalg.qr(pool(2,1,"ZIXY")@pool(2,1,"IIXY")@V0); z=V.conj().T@W("ZIII")@V
w,u=np.linalg.eigh(z); one,zero=u[:,:1],u[:,1:]     # z=-1 , z=+1
h=lambda p:H(np.array([p,1-p]))
print("p = weight on the responding block; S_A - h(p) should be p*0.9427:")
for p in(0,.25,.5,.75,1):
    x=math.sqrt(p)*zero+math.sqrt(1-p)*one; print("  p",p,"S_A",round(SA(V@x,[0,2],4),4),"minus h(p):",round(SA(V@x,[0,2],4)-h(p),4))
# Renyi-2 vs von Neumann on the responding block
print("block 0: von Neumann",round(h(9/25),4),"Renyi-2",round(-math.log2((81+256)/625),4),"(flat would be equal)")
# 3. three cells or fewer: dimension argument checked by the largest possible area difference
print("one side needs dimension >= 1+2 = 3 for one empty and one entangled block, so 2 cells per side, 4 in all")
# 4. one stage of two histories never responds: all (1+w) stages on the copy code
V0=word_code(4,["ZZII","IIZI","IIIZ"]); bad=0;tot=0
ws=["".join(x) for x in itertools.product("IXYZ",repeat=4) if set(x)!={"I"}]
for w1 in ws:
    for ph in(1,-1,1j,-1j):
        M=(np.eye(16)+ph*W(w1))@V0; u,s,vh=np.linalg.svd(M,full_matrices=False); V=u[:,s>1e-9]
        if V.shape[1]<2: continue
        r=analyse(V,(0,2),4,check=False); tot+=1; bad+= nonconstant(r) is True
print("two histories in one stage, all signed words on the copy code: cases",tot,"responding",bad)
# 5. V basis: 2 - J times the word J is 1 + 2J
print("J*(2-J) = 1+2J:",np.allclose(J("X")@pool(2,-1,"X"),pool(1,2,"X")))
# all three-history single stages 1 + J_a + J_b
hit=0;tot=0;vals={}
rng=np.random.default_rng(2); pairs=[(a,b) for i,a in enumerate(ws) for b in ws[i+1:]]; rng.shuffle(pairs)
for a,b in pairs[:6000]:
    M=(np.eye(16)+J(a)+J(b))@V0; u,s,vh=np.linalg.svd(M,full_matrices=False); V=u[:,s>1e-9]
    if V.shape[1]<2: continue
    r=analyse(V,(0,2),4,check=False); tot+=1
    if nonconstant(r): hit+=1; k=tuple(sorted(round(x[2],4) for x in r["blocks"])); vals[k]=vals.get(k,0)+1
print("three histories in one stage, 6000 random pairs:",tot,"responding",hit,vals)
