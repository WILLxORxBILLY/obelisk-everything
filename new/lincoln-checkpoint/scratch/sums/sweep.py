import numpy as np, itertools
from collections import Counter
I=np.eye(2,dtype=complex);X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex);S=dict(I=I,X=X,Y=Y,Z=Z)
def mat(w):
    m=np.eye(1,dtype=complex)
    for c in w: m=np.kron(m,S[c])
    return m
def basis(r): return [''.join(p) for p in itertools.product('IXYZ',repeat=r) if set(p)!={'I'}]
def comm(A,B): return A@B-B@A
def silent_dim(P,r):
    ws=basis(r); M=np.array([comm(P,mat(w)).flatten() for w in ws]).T
    return len(ws)-np.linalg.matrix_rank(M,tol=1e-8)
def silent_basis(P,r):
    ws=basis(r); M=np.array([comm(P,mat(w)).flatten() for w in ws]).T
    u,s,v=np.linalg.svd(M); rk=(s>1e-8).sum(); return [sum(c*mat(w) for c,w in zip(row.conj(),ws)) for row in v[rk:]]
def derived(B):
    C=np.array([comm(a,b).flatten() for a,b in itertools.combinations(B,2)]); return np.linalg.matrix_rank(C,tol=1e-8)
# all full silent sets with signs, r = 1,2,3 : take the stabilizer states' pools
print('pool of a full silent set, equal weights: what is silent to it')
for r,lines in ((1,[['X'],['Y'],['Z']]),(2,None),(3,None)):
    ws=basis(r); ok={(a,b):np.allclose(comm(mat(a),mat(b)),0) for a in ws for b in ws}
    if lines is None:
        lines=[]
        n=2**r-1
        def grow(cur,rest):
            if len(lines)>=(400 if r==2 else 12): return
            if len(cur)==n: lines.append(cur); return
            for i,w in enumerate(rest): grow(cur+[w],[q for q in rest[i+1:] if ok[(w,q)]])
        grow([],ws)
        lines=[l for l in lines if len(l)==n]
    res=Counter();c=0
    for l in lines:
        for sg in itertools.product((1,-1),repeat=len(l)):
            P=sum(s*mat(w) for s,w in zip(sg,l)); ev=np.round(np.linalg.eigvalsh(P)).astype(int)
            if sorted(ev)!=sorted([2**r-1]+[-1]*(2**r-1)): continue   # signs must be consistent (a sharp state)
            c+=1; B=silent_basis(P,r); res[(len(B),derived(B))]+=1
            if r==3 and c>=6: break
        if r==3 and c>=6: break
    print(f' {r} pair(s): silent sets {len(lines)}, sharp states tested {c}, (silent dimension, dimension without the U(1)): {dict(res)}')
P=mat('ZI')+mat('IZ')+mat('ZZ'); print('reads of ZI+IZ+ZZ on the four sharp states:',np.real(np.diag(P)).astype(int))
B=silent_basis(P,2); 
# su(3) check: Killing form of the derived algebra negative definite, rank 2, dimension 8
D=[comm(a,b) for a,b in itertools.combinations(B,2)]; D=np.array([d.flatten() for d in D]); u,s,v=np.linalg.svd(D); D=[row.reshape(4,4) for row in v[:8]]
D=[ (d-d.conj().T) for d in D]+[1j*(d+d.conj().T) for d in D]; A=np.array([np.concatenate([d.flatten().real,d.flatten().imag]) for d in D]); u,s,v=np.linalg.svd(A); k=(s>1e-8).sum(); G=[(row[:16]+1j*row[16:]).reshape(4,4) for row in v[:k]]
F=np.array([np.concatenate([g.flatten().real,g.flatten().imag]) for g in G]); co=lambda m: np.linalg.lstsq(F.T,np.concatenate([m.flatten().real,m.flatten().imag]),rcond=None)[0]
ad=[np.array([co(comm(g,h)) for h in G]).T for g in G]; Kf=np.array([[np.trace(a@b) for b in ad] for a in ad]).real
rng=np.random.default_rng(1); q=sum(c*a for c,a in zip(rng.normal(size=k),ad)); print('real dimension',k,'| Killing form all negative',(np.linalg.eigvalsh(Kf)<-1e-6).all(),'| rank',k-np.linalg.matrix_rank(q,tol=1e-6),'-> SU(3)' )
ws=basis(2); print('single words silent to the pool:',[w for w in ws if np.allclose(comm(P,mat(w)),0)])
nine=[{'ZI':1},{'IZ':1},{'ZZ':1},{'XX':1,'YY':1},{'XY':1,'YX':-1},{'XI':1,'XZ':-1},{'YI':1,'YZ':-1},{'IX':1,'ZX':-1},{'IY':1,'ZY':-1}]
N=[sum(c*mat(w) for w,c in d.items()) for d in nine]; print('nine whole-number sums, all silent:',all(np.allclose(comm(P,n),0) for n in N),'independent:',np.linalg.matrix_rank(np.array([n.flatten() for n in N])))
print('weights (w1,w2,w3) -> silent dimension'); 
for w in ((1,1,1),(2,2,2),(1,1,2),(1,2,3),(1,1,0),(1,0,0)): print('  ',w,silent_dim(w[0]*mat('ZI')+w[1]*mat('IZ')+w[2]*mat('ZZ'),2))
