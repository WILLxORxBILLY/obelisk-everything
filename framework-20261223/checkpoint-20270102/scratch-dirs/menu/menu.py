"""Step 66 scan: does 'one share per menu' give Born's rule for words alone?
States are stabilizer projectors; a menu is an orthonormal basis of them. A share table obeying the
premise is p(s) = tr(rho P_s) for a unit-trace Hermitian rho built from word expectations c_w;
the premise is linear in c. Check whether every vertex of that polytope is a density matrix."""
import itertools, numpy as np
from scipy.optimize import linprog
I=np.eye(2); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); Y=1j*X@Z
P1=[I,X,Y,Z]
def run(n):
    words=[]
    for t in itertools.product(range(4),repeat=n):
        m=P1[t[0]]
        for k in t[1:]: m=np.kron(m,P1[k])
        words.append((t,m))
    nonid=[w for w in words if any(w[0])]
    d=2**n
    # stabilizer states: projectors from maximal commuting signed groups
    projs=[]
    def comm(a,b): return np.allclose(a@b,b@a)
    for gens in itertools.combinations(nonid,n):
        ms=[g[1] for g in gens]
        if not all(comm(a,b) for a,b in itertools.combinations(ms,2)): continue
        for signs in itertools.product([1,-1],repeat=n):
            P=np.eye(d)
            for s,m in zip(signs,ms): P=P@(np.eye(d)+s*m)/2
            if abs(np.trace(P).real-1)<1e-9 and not any(np.allclose(P,Q) for Q in projs): projs.append(P)
    S=len(projs)
    orth=[[abs(np.trace(a@b))<1e-9 for b in projs] for a in projs]
    bases=[b for b in itertools.combinations(range(S),d) if all(orth[i][j] for i,j in itertools.combinations(b,2))]
    # constraint: tr(rho P_s) >= 0, rho = (I + sum c_w w)/d
    A=[]; bvec=[]
    for P in projs:
        row=[-np.trace(P@w[1]).real/d for w in nonid]
        A.append(row); bvec.append(np.trace(P).real/d)
    A=np.array(A); bvec=np.array(bvec)
    rng=np.random.default_rng(1); worst=0; nonq=0; trials=400
    for _ in range(trials):
        obj=rng.normal(size=len(nonid))
        r=linprog(obj,A_ub=A,b_ub=bvec,bounds=[(-1,1)]*len(nonid),method='highs')
        c=r.x; rho=(np.eye(d)+sum(ci*w[1] for ci,w in zip(c,nonid)))/d
        ev=np.linalg.eigvalsh(rho).min()
        if ev< -1e-9: nonq+=1
        worst=min(worst,ev)
    return S,len(bases),nonq,trials,worst
for n in (1,2):
    S,nb,nonq,tr,w=run(n)
    print(f"cells={n}: sharp answers {S}, menus {nb}; vertices that are not quantum states: {nonq}/{tr}; lowest eigenvalue {w:.4f}")

# exact two-cell example: find a vertex and print its word expectations
import fractions
n=2
words=[]
for t in itertools.product(range(4),repeat=n):
    m=np.kron(P1[t[0]],P1[t[1]]); words.append((t,m))
nonid=[w for w in words if any(w[0])]
names="IXYZ"
def vertex(seed):
    S_,nb_,*_=0,0
    return None
