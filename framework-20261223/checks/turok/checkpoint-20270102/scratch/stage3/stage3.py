"""Stage 3, exactly: two roots (length^2 2) and one vector of length^2 6, in E8+E8 and D16+.
Code coordinates: x = code word (mod 2) + 2*(whole numbers), inner product x.y/2.  A vector of length^2 6 has x.x = 12, so an
entry can be at most 3; the entries +-3 occur only as a weight-4 word with one entry +-3 (28*4*16 = 1792 vectors).
'cut': without those 1792 vectors (carry cut at +-2).  'full': with them.
Sign changes of single places are symmetries, so the first root is taken with entries >= 0 and counted 2^(nonzero entries) times."""
import numpy as np, itertools, os
from concurrent.futures import ProcessPoolExecutor
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return v
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
CODES={'E8+E8':span([b<<(8*i) for i in range(2) for b in h8]),'D16+':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
E=np.eye(16,dtype=np.int8)
def signed(pos):
    out=np.zeros((2**len(pos),16),np.int8)
    for r,s in enumerate(itertools.product((-1,1),repeat=len(pos))): out[r,pos]=s
    return out
def build(W):
    words={k:[[i for i in range(16) if w>>(15-i)&1] for w in W if bin(w).count('1')==k] for k in (4,8,12)}
    roots=np.vstack([signed(p) for p in words[4]]+[s*2*E[i:i+1] for i in range(16) for s in (-1,1)])
    T1=np.vstack([signed(p) for p in words[12]])
    T2=np.vstack([v+s*2*E[k] for p in words[8] for v in signed(p) for k in range(16) if k not in p for s in (-1,1)])
    T3=np.vstack([v+a*2*E[i]+b*2*E[j] for p in words[4] for v in signed(p) for i,j in itertools.combinations([k for k in range(16) if k not in p],2) for a in (-1,1) for b in (-1,1)])
    T4=np.vstack([v+np.int8(2)*np.sign(v)*E[q] for p in words[4] for v in signed(p) for q in p])                # one entry +-1 -> +-3
    T5=np.vstack([a*2*E[i]+b*2*E[j]+c*2*E[k] for i,j,k in itertools.combinations(range(16),3) for a in (-1,1) for b in (-1,1) for c in (-1,1)])
    return roots,{'T1 weight-12 words':T1,'T2 weight-8 word and one 2':T2,'T3 weight-4 word and two 2s':T3,'T4 weight-4 word with one 3':T4,'T5 three 2s':T5}
G={}
def job(a):
    nm,i=a; R,V3,B=G[nm]; v1=R[i]; m=2**int((v1!=0).sum()); P=(R.astype(np.int32)@v1.astype(np.int32)); Q=(V3.astype(np.int32)@v1.astype(np.int32))
    H=np.zeros(25*25*25,np.int64); pk=(P+12)//2
    for s in range(0,len(V3),60000):
        k=((pk[None,:]*25+(Q[s:s+60000,None]+12)//2)*25+(B[s:s+60000].astype(np.int32)+12)//2)
        H+=np.bincount(k.ravel(),minlength=len(H))
    return m*H
if __name__=='__main__':
    for nm,W in CODES.items():
        R,T=build(W); V3=np.vstack(list(T.values())); n4=len(T['T4 weight-4 word with one 3'])
        assert len(R)==480 and len(V3)==1050240 and n4==1792, (len(R),len(V3),n4)
        assert ((R.astype(int)**2).sum(1)==4).all() and ((V3.astype(int)**2).sum(1)==12).all()
        for v in (R,V3): assert len({tuple(r) for r in v.tolist()})==len(v)                                 # no vector twice
        cut=np.vstack([v for k,v in T.items() if not k.startswith('T4')])                                   # T4 put last for 'cut'
        V3=np.vstack([cut,T['T4 weight-4 word with one 3']])
        B=(V3.astype(np.float32)@R.T.astype(np.float32)).astype(np.int8)
        G[nm]=(R,V3,B); print(nm,{k:len(v) for k,v in T.items()},'all length^2 6:',len(V3))
    res={}
    with ProcessPoolExecutor(4) as ex:
        for nm in CODES:
            R=G[nm][0]; reps=[i for i in range(len(R)) if (R[i]>=0).all()]; assert len(reps)==44
            res[nm]=sum(ex.map(job,[(nm,i) for i in reps]))
    np.save('full.npy',np.stack([res[nm] for nm in CODES]))
    # the T4 part alone (small), to get 'cut' = full - T4 part
    T4part={}
    for nm in CODES:
        R,V3,B=G[nm]; G[nm]=(R,V3[-1792:],B[-1792:]); reps=[i for i in range(len(R)) if (R[i]>=0).all()]
        T4part[nm]=sum(job((nm,i)) for i in reps)
    np.save('t4.npy',np.stack([T4part[nm] for nm in CODES]))
    print('done')
