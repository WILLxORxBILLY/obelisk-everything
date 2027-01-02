"""Signs alone, exactly.  A signed vector is a code word with a sign +-1 on each of its 1s and 0 elsewhere (no carry beyond
the sign).  Inner product x.y/2, length^2 = weight/2.
For three code words, a place is a column a in {0,1}^3.  Signs are free, so:
   column 100 (one word): 2 ways, no effect;   column 110: 2*(P + 1/P)   (P counts x1.x2);
   column 111: 2*(PQR + P/Q/R + Q/P/R + R/P/Q)   (products s1s2, s1s3, s2s3).
So the count for every table follows from the numbers n_a of each column, which follow from the exact table of all code-word
triples (weights, pair overlaps, triple overlap).  All arithmetic is with whole numbers (Python ints where large)."""
import numpy as np, itertools, sys
from math import comb
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return np.array(v)
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
C={'e8 e8':span([b<<(8*i) for i in range(2) for b in h8]),'d16':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
pc=np.array([bin(i).count('1') for i in range(1<<16)])
def code_triples(W):                        # exact histogram over all 256^3 triples of (w1,w2,w3,o12,o13,o23,t)
    w=pc[W]; O=pc[W[:,None]&W[None]]; H={}
    for i in range(256):
        T=pc[(W[i]&W)[:,None]&W[None]]
        k=((((((w[i]*17+w[:,None])*17+w[None])*17+O[i][:,None])*17+O[i][None])*17+O)*17+T).ravel()
        u,n=np.unique(k,return_counts=True)
        for a,b in zip(u.tolist(),n.tolist()): H[a]=H.get(a,0)+b
    out={}
    for k,n in H.items():
        d=[]
        for _ in range(7): d.append(k%17); k//=17
        t,o23,o13,o12,w3,w2,w1=d; out[(w1,w2,w3,o12,o13,o23,t)]=n
    return out
def binom_row(n):                            # (P + 1/P)^n as array over exponents -n..n
    a=np.zeros(2*n+1,np.int64)
    for k in range(n+1): a[2*k]=comb(n,k)
    return a
def joint(t):                                # (PQR + P/Q/R + Q/P/R + R/P/Q)^t over exponents -t..t in each
    A=np.zeros((2*t+1,)*3,np.int64)
    for k1 in range(t+1):
        for k2 in range(t+1-k1):
            for k3 in range(t+1-k1-k2):
                k4=t-k1-k2-k3; m=comb(t,k1)*comb(t-k1,k2)*comb(t-k1-k2,k3)
                A[t+k1-k2-k3+k4, t+k1-k2+k3-k4, t+k1+k2-k3-k4]+=m      # P: +k1 -k2 -k3 +k4 ... see check below
    return A
def conv_axis(A,v,ax):
    return np.apply_along_axis(lambda r:np.convolve(r,v),ax,A)
def signed_counts(H,keep):                   # keep(w1,w2,w3) selects the vectors; returns {(w1,w2,w3,P,Q,R): count}
    out={}
    for (w1,w2,w3,o12,o13,o23,t),n in H.items():
        if not keep(w1,w2,w3): continue
        n110,n101,n011=o12-t,o13-t,o23-t; nz=w1+w2+w3-o12-o13-o23+t       # number of nonzero columns
        A=joint(t); A=conv_axis(A,binom_row(n110),0); A=conv_axis(A,binom_row(n101),1); A=conv_axis(A,binom_row(n011),2)
        mult=n*2**nz; offP,offQ,offR=t+n110,t+n101,t+n011
        for idx in zip(*np.nonzero(A)):
            key=(w1,w2,w3,int(idx[0])-offP,int(idx[1])-offQ,int(idx[2])-offR); out[key]=out.get(key,0)+int(A[idx])*mult
    return out
if __name__=='__main__':
    # check of the column-111 table against brute force over its 8 sign choices
    for t in (1,2,3):
        B={}
        for S in itertools.product(itertools.product((-1,1),repeat=3),repeat=t):
            P=sum(s[0]*s[1] for s in S); Q=sum(s[0]*s[2] for s in S); R=sum(s[1]*s[2] for s in S); B[(P,Q,R)]=B.get((P,Q,R),0)+1
        A=joint(t); ok=all(A[P+t,Q+t,R+t]*2**t==c for (P,Q,R),c in B.items()) and A.sum()*2**t==8**t
        assert ok, t
    print('column 111 table agrees with all sign choices for 1, 2 and 3 such places')
    H={nm:code_triples(W) for nm,W in C.items()}; print('code-word triples counted:',{nm:sum(h.values()) for nm,h in H.items()})
    import pickle; pickle.dump(H,open('H.pkl','wb'))
