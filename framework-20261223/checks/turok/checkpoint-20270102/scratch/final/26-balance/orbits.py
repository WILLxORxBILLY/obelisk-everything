"""Stage 2 in code coordinates (x.x <= 8, inner product x.y/2): the 62,400 vectors of each space in five kinds, and their classes
under symmetries.  Each symmetry is a swap of places that keeps the code (checked) and/or a sign change of one place.
Classes are found by joining each vector with its images under these symmetries (exact; any subgroup of symmetries is valid)."""
import numpy as np, itertools
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return v
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
CODES={'E8+E8':span([b<<(8*i) for i in range(2) for b in h8]),'D16+':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
KINDS=['signed weight-4','single 2','signed weight-8','two 2s','weight-4 with a 2']
E=np.eye(16,dtype=np.int8)
def signed(pos):
    out=np.zeros((2**len(pos),16),np.int8)
    for r,s in enumerate(itertools.product((-1,1),repeat=len(pos))): out[r,pos]=s
    return out
def vectors(W):
    wd=lambda k:[[i for i in range(16) if w>>(15-i)&1] for w in W if bin(w).count('1')==k]
    K=[np.vstack([signed(p) for p in wd(4)]),
       np.array([s*2*E[i] for i in range(16) for s in (-1,1)]),
       np.vstack([signed(p) for p in wd(8)]),
       np.array([a*2*E[i]+b*2*E[j] for i,j in itertools.combinations(range(16),2) for a in (-1,1) for b in (-1,1)]),
       np.array([v+s*2*E[k] for p in wd(4) for v in signed(p) for k in range(16) if k not in p for s in (-1,1)])]
    V=np.vstack(K); kind=np.concatenate([np.full(len(k),i) for i,k in enumerate(K)]); return V,kind
def place_perms(nm):
    P=[]
    if nm=='E8+E8':                                    # affine maps of F_2^3 on each half (positions = 3-bit numbers), and the swap of halves
        def aff(A,t):
            m=[0]*8
            for i in range(8):
                x=np.array([(i>>2)&1,(i>>1)&1,i&1]); y=(A@x+t)%2; m[i]=int(y[0]*4+y[1]*2+y[2])
            return m
        gens=[aff(np.eye(3,dtype=int),np.array(t)) for t in ((1,0,0),(0,1,0),(0,0,1))]+[aff(np.array(A),np.zeros(3,int)) for A in ([[1,1,0],[0,1,0],[0,0,1]],[[0,0,1],[1,0,0],[0,1,0]])]
        for g in gens: P.append(g+list(range(8,16))); P.append(list(range(8))+[8+x for x in g])
        P.append(list(range(8,16))+list(range(8)))
    else:                                              # blocks {2a,2a+1}: swap blocks 0,1; cycle all blocks; swap inside blocks 0 and 1 together
        blk=lambda f:[2*f(i//2)+(i%2) for i in range(16)]
        P.append(blk(lambda a:{0:1,1:0}.get(a,a))); P.append(blk(lambda a:(a+1)%8)); P.append([1,0,3,2]+list(range(4,16)))
    return P
def check_perm(W,p):                                   # the new place of position i is p[i]
    S=set(W)
    for w in W:
        u=0
        for i in range(16):
            if w>>(15-i)&1: u|=1<<(15-p[i])
        if u not in S: return False
    return True
def classes(nm,W):
    V,kind=vectors(W); n=len(V); index={v.tobytes():i for i,v in enumerate(V)}; assert len(index)==n
    parent=list(range(n))
    def find(a):
        while parent[a]!=a: parent[a]=parent[parent[a]]; a=parent[a]
        return a
    gens=[]
    for p in place_perms(nm):
        assert check_perm(W,p), (nm,p); inv=np.argsort(p); gens.append(V[:,inv])     # the entry at place i moves to place p[i]
    for i in range(16): F=V.copy(); F[:,i]*=-1; gens.append(F)
    for G in gens:
        img=np.array([index[g.tobytes()] for g in G])     # every image is again a vector of the list
        for a,b in enumerate(img):
            ra,rb=find(a),find(int(b))
            if ra!=rb: parent[ra]=rb
    root=np.array([find(i) for i in range(n)]); reps,size=np.unique(root,return_counts=True)
    for r in reps: assert len(set(kind[root==r]))==1                                # a class never mixes kinds
    return V,kind,reps,size
if __name__=='__main__':
    for nm,W in CODES.items():
        V,kind,reps,size=classes(nm,W)
        print('%s: %d vectors, kinds %s'%(nm,len(V),[int((kind==k).sum()) for k in range(5)]))
        print('   %d classes: %s'%(len(reps),[(KINDS[kind[r]],int(s)) for r,s in zip(reps,size)]))
