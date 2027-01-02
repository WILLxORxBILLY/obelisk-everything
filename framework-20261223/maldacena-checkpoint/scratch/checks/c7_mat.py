import numpy as np, itertools, math
I=np.eye(2);X=np.array([[0,1],[1,0]],complex);Z=np.diag([1,-1]).astype(complex);Y=1j*X@Z
P={"I":I.astype(complex),"X":X,"Y":Y,"Z":Z}
def W(s):
    m=np.eye(1)
    for c in s: m=np.kron(m,P[c])
    return m
def b(s,t): return sum(1 for a,c in zip(s,t) if a!="I" and c!="I" and a!=c)&1
# OTOC of words after Clifford turns
rng=np.random.default_rng(0); words=["".join(w) for w in itertools.product("IXYZ",repeat=2)]
ok=True
for _ in range(300):
    U=np.eye(4,dtype=complex)
    for _ in range(rng.integers(1,8)):
        a=words[rng.integers(1,16)]; U=(np.eye(4)+1j*W(a))/math.sqrt(2)@U
    w,v=words[rng.integers(1,16)],words[rng.integers(1,16)]
    Wt=U.conj().T@W(w)@U; F=np.trace(Wt@W(v)@Wt@W(v)).real/4
    lab=[s for s in words if abs(abs(np.trace(W(s)@Wt))/4-1)<1e-9]
    ok&= len(lab)==1 and abs(F-(-1)**b(lab[0],v))<1e-9
print("OTOC <W(t)VW(t)V> = (-1)^B(label of W(t), V) for 300 random turn circuits on two cells:",ok)
# a non-Clifford turn angle: OTOC leaves ±1
for th in(0,math.pi/8,math.pi/4):
    U=math.cos(th)*np.eye(2)+1j*math.sin(th)*Z; Wt=U.conj().T@X@U
    print("angle",round(th,3),"OTOC(X(t),X) =",round((np.trace(Wt@X@Wt@X).real/2),4),"  cos(4θ)=",round(math.cos(4*th),4))
# teleportation as recovery
bell=np.zeros(4,complex);bell[0]=bell[3]=1/math.sqrt(2)
def bellm(i,j): return np.kron(np.eye(2),np.linalg.matrix_power(Z,i)@np.linalg.matrix_power(X,j))@bell
fib={}
res=[]
for wd in "XYZ":
    for s in(1,-1):
        val,vec=np.linalg.eigh(P[wd]); psi=vec[:,np.argmin(abs(val-s))]
        st=np.kron(psi,bell).reshape(4,2)
        for i in(0,1):
            for j in(0,1):
                bob=bellm(i,j).conj()@st; p=np.vdot(bob,bob).real; bob/=math.sqrt(p)
                r=np.vdot(bob,P[wd]@bob).real
                sgn=(-1)**b(wd,"IXZY"[j+2*i])
                res.append((wd,s,(i,j),round(p,3),round(r),sgn,round(r)==s*sgn))
print("teleportation: Bob's sign = Alice's sign * (-1)^B(question, outcome word) in all",len(res),"cases:",all(x[-1] for x in res),"; each outcome has probability",{x[3] for x in res})
for wd in "XYZ":
    rec1={};rec2={}
    for w,s,o,p,r,g,_ in res:
        if w!=wd: continue
        rec1.setdefault(r,set()).add(s); rec2.setdefault((r,o),set()).add(s)
    print("  question",wd,": constant on fibres of Bob's record:",all(len(v)==1 for v in rec1.values()),"; of (Bob, outcome):",all(len(v)==1 for v in rec2.values()))
# modular Hamiltonian gap = Hilbert distance
for m in(0.1,0.5,0.9):
    rho=(np.eye(2)+m*Z)/2; K=-np.log(np.diag(rho).real); print("m",m,"gap of -log rho",round(K[1]-K[0],6),"log((1+m)/(1-m))",round(math.log((1+m)/(1-m)),6))
# KMS: X(t)=rho^{it} X rho^{-it}: <X(t)X> continued by one unit equals <X X(t)>
