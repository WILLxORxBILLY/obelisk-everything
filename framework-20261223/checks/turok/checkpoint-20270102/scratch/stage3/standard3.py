"""Independent check of the 'full' table in standard coordinates (doubled, so entries are whole; inner product = (2v.2w)/4).
E8+E8 from E8 = D8 plus (1/2,...,1/2); D16+ = D16 plus (1/2,...,1/2).  Any root can be moved to any other by a symmetry, so the
first root is fixed and the count is times 480.  Two different first roots are used as a check of that."""
import numpy as np, itertools
def e8_by_norm(n2):            # doubled coordinates, length^2 = n2 (so sum of squares 4*n2)
    out=[]
    for v in itertools.product(range(-6,7,2),repeat=8):              # integer vectors, doubled: even entries
        if sum(x*x for x in v)==4*n2 and (sum(v)//2)%2==0: out.append(v)
    for v in itertools.product((-5,-3,-1,1,3,5),repeat=8):           # half-integer vectors, doubled: odd entries
        if sum(x*x for x in v)==4*n2 and (sum(v)//2)%2==0: out.append(v)
    return np.array(out)
def d16p_by_norm(n2):
    out=[]
    def rec(prefix,left,odd):
        if len(prefix)==16:
            if left==0: out.append(tuple(prefix))
            return
        vals=(-5,-3,-1,1,3,5) if odd else (-4,-2,0,2,4)
        for x in vals:
            if x*x<=left: rec(prefix+[x],left-x*x,odd)
    rec([],4*n2,False); rec([],4*n2,True)
    V=np.array(out); keep=((V.sum(1)//2)%2==0) if True else None
    return V[keep]
E2=e8_by_norm(2); E4=e8_by_norm(4); E6=e8_by_norm(6); assert (len(E2),len(E4),len(E6))==(240,2160,6720)
Z=lambda a:np.zeros((len(a),8),int); cat=lambda a,b:np.hstack([a,b])
EE_R=np.vstack([cat(E2,Z(E2)),cat(Z(E2),E2)])
EE_6=np.vstack([cat(E6,Z(E6)),cat(Z(E6),E6)]+[np.array([np.concatenate([a,b]) for a in A for b in B]) for A,B in ((E4,E2),(E2,E4))])
D_R=d16p_by_norm(2); D_6=d16p_by_norm(6)
print('sizes: E8+E8 roots %d, length^2 6: %d;  D16+ roots %d, length^2 6: %d'%(len(EE_R),len(EE_6),len(D_R),len(D_6)))
assert len(EE_R)==len(D_R)==480 and len(EE_6)==len(D_6)==1050240
def table(R,V,i):
    v1=R[i]; P=(R@v1)//4; Q=(V@v1)//4; B=np.rint(V.astype(np.float32)@R.T.astype(np.float32)).astype(np.int64)//4
    H=np.zeros(25**3,np.int64)
    for s in range(0,len(V),100000):
        H+=np.bincount((((P[None,:]+12)*25+(Q[s:s+100000,None]+12))*25+(B[s:s+100000]+12)).ravel(),minlength=len(H))
    return 480*H
T={}
for nm,R,V in (('E8+E8',EE_R,EE_6),('D16+',D_R,D_6)):
    h1=table(R,V,0); h2=table(R,V,len(R)//2+7); print('%s: two different first roots give the same table: %s'%(nm,(h1==h2).all())); T[nm]=h1
F=np.load('full.npy')                                                  # code-coordinate table: index (P'+12)//2 ... with x.y = 2 * inner product
def to_std(A):
    out=np.zeros(25**3,np.int64)
    for k in np.nonzero(A)[0]:
        P,Q,R=k//625*2-12,(k//25)%25*2-12,k%25*2-12; out[((P//2+12)*25+(Q//2+12))*25+(R//2+12)]+=A[k]
    return out
for i,nm in enumerate(('E8+E8','D16+')): print('%s: standard-coordinate table equals the code-coordinate table, cell by cell: %s'%(nm,(to_std(F[i])==T[nm]).all()))
print('E8+E8 and D16+ equal in standard coordinates too:',(T['E8+E8']==T['D16+']).all())
