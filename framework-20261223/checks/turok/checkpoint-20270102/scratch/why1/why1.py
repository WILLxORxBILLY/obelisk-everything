"""Why stage 1 needs no carry digit.  Code coordinates, inner product x.y/2.  A carry root is +-2 in one place.
A. Split all triples of the 480 roots by the number k of carry roots among them; compare each part.
B. Recompute the parts k=1 and k=2 from one-word and two-word data only, and compare with A exactly.
C. Stage 2, one table (length^2 2,2,4; inner products -1,-2,0): which kinds of vector carry the difference?"""
import numpy as np, itertools
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return v
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
CODES={'E8+E8':span([b<<(8*i) for i in range(2) for b in h8]),'D16+':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
E=np.eye(16,dtype=int)
def signed(pos):
    out=np.zeros((2**len(pos),16),int)
    for r,s in enumerate(itertools.product((-1,1),repeat=len(pos))): out[r,pos]=s
    return out
def words(W,k): return [[i for i in range(16) if w>>(15-i)&1] for w in W if bin(w).count('1')==k]
CR=np.array([s*2*E[i] for i in range(16) for s in (-1,1)])                         # the 32 carry roots
def keyhist(T): return {k:v for k,v in zip(*np.unique(T,return_counts=True))}
# ---- A
A={}
for nm,W in CODES.items():
    S=np.vstack([signed(p) for p in words(W,4)]); R=np.vstack([S,CR]); c=np.r_[np.zeros(len(S),int),np.ones(32,int)]
    M=(R@R.T)//2+2; H=np.zeros(4*125,np.int64)
    for i in range(len(R)):
        k=((c[i]+c[:,None]+c[None])*125+M[i][:,None]*25+M[i][None]*5+M).ravel(); H+=np.bincount(k,minlength=len(H))
    A[nm]=H.reshape(4,125)
print('A. stage 1, all 480^3 triples split by the number k of carry roots (0 to 3):')
for k in range(4):
    a,b=A['E8+E8'][k],A['D16+'][k]; print('   k=%d: triples %d and %d, kinds %d, kinds where the counts differ: %d'%(k,a.sum(),b.sum(),int(((a>0)|(b>0)).sum()),int((a!=b).sum())))
# ---- B: from one-word and two-word data
def local(*vsets):                     # histogram of (v1.v2, v1.v3, v2.v3)/2 + 2 over the given sets, packed in 125
    H=np.zeros(125,np.int64)
    for v1 in vsets[0]:
        P=(vsets[1]@v1)//2+2; Q=(vsets[2]@v1)//2+2; Rr=(vsets[1]@vsets[2].T)//2+2
        H+=np.bincount((P[:,None]*25+Q[None]*5+Rr).ravel(),minlength=125)
    return H
def perm(H,order):                     # reorder the three inner products when the slots are permuted
    out=np.zeros_like(H)
    for k in np.nonzero(H)[0]:
        t=(k//25,(k//5)%5,k%5); u=tuple(t[i] for i in order); out[u[0]*25+u[1]*5+u[2]]+=H[k]
    return out
w0=[0,1,2,3]; other={0:[4,5,6,7],2:[0,1,4,5],4:[0,1,2,3]}
L1={o:local(signed(w0),signed(other[o]),CR) for o in (0,2,4)}                       # slots (word, word, carry)
L2=local(signed(w0),CR,CR)                                                            # slots (word, carry, carry)
L3=local(CR,CR,CR)
for nm,W in CODES.items():
    ws=words(W,4); pairs={o:sum(1 for a in ws for b in ws if len(set(a)&set(b))==o) for o in (0,2,4)}
    s3=sum(pairs[o]*L1[o] for o in (0,2,4))                     # carry in slot 3: (P,Q,R)=(w1.w2, w1.c, w2.c)
    N1=s3+perm(s3,(1,2,0))+perm(s3,(1,0,2))                     # carry in slot 1: (c.w1, c.w2, w1.w2); slot 2: (w1.c, w1.w2, c.w2)
    t=len(ws)*L2
    # word in slot 1: (w.c1, w.c2, c1.c2); word in slot 2: (c1.w, c1.c2, w.c2); word in slot 3: (c1.c2, c1.w, c2.w)
    N2=t+perm(t,(0,2,1))+perm(t,(2,0,1))
    print('B. %s: ordered pairs of weight-4 words by overlap 0, 2, 4: %s'%(nm,[pairs[o] for o in (0,2,4)]))
    print('   k=1 recomputed from those pair counts equals the direct count, cell by cell: %s'%(N1==A[nm][1]).all())
    print('   k=2 recomputed from the number of words (%d) equals the direct count: %s;   k=3 has no code word: %s'%(len(ws),(N2==A[nm][2]).all(),(L3==A[nm][3]).all()))
# ---- C
print('C. stage 2, the table length^2 2,2,4 with inner products -1,-2,0; counts by kind of each vector:')
for nm,W in CODES.items():
    s4=np.vstack([signed(p) for p in words(W,4)]); s8=np.vstack([signed(p) for p in words(W,8)])
    c4=np.array([a*2*E[i]+b*2*E[j] for i,j in itertools.combinations(range(16),2) for a in (-1,1) for b in (-1,1)])
    mx=np.array([v+s*2*E[k] for p in words(W,4) for v in signed(p) for k in range(16) if k not in p for s in (-1,1)])
    roots={'signed root':s4,'carry root':CR}; v3s={'signed weight-8':s8,'two 2s':c4,'word and a 2':mx}; out={}
    for (n1,R1),(n2,R2),(n3,V3) in itertools.product(roots.items(),roots.items(),v3s.items()):
        a=R1@R2.T; b=R1@V3.T; tot=0
        for i in range(len(R1)):
            j=np.nonzero(a[i]==-2)[0]; kk=np.nonzero(b[i]==-4)[0]
            if len(j) and len(kk): tot+=int(((R2[j]@V3[kk].T)==0).sum())
        out[(n1,n2,n3)]=tot
    print('   %s: total %d'%(nm,sum(out.values()))); A[nm+'C']=out
for key in A['E8+E8C']:
    a,b=A['E8+E8C'][key],A['D16+C'][key]
    if a or b: print('      %-12s %-12s %-16s E8+E8 %8d   D16+ %8d   %s'%(key+(a,b,'same' if a==b else 'DIFFERENT')))
