"""Triple counts using symmetry.  Distinct triples: count (i, j, k) with i < j, i < k, j != k (each set twice), then add all 6
orders of the three slots and halve.  Triples with a repeated word: counted directly from the pair overlaps."""
import numpy as np, itertools
PERM=list(itertools.permutations(range(3)))
def enc(w1,w2,w3,o12,o13,o23,t): return ((((((w1*2+w2)*2+w3)*9+o12)*9+o13)*9+o23)*9+t)
def dec(key):
    k=key; t=k%9; k//=9; o23=k%9; k//=9; o13=k%9; k//=9; o12=k%9; k//=9; b3=k%2; k//=2; b2=k%2; b1=k//2
    return (b1,b2,b3,o12,o13,o23,t)
def classes(W):
    W=np.asarray(W,dtype=np.uint64); n=len(W); w=np.bitwise_count(W).astype(np.int64); b=(w==8).astype(np.int64)
    O=np.bitwise_count(W[:,None]&W[None]).astype(np.int64); L=2*2*2*9**4; H=np.zeros(L,np.int64)
    for i in range(n-2):
        s=W[i+1:]; bs=b[i+1:]; Oi=O[i,i+1:]; Os=O[i+1:,i+1:]
        T=np.bitwise_count((W[i]&s)[:,None]&s[None]).astype(np.int64)
        k=((((((b[i]*2+bs[:,None])*2+bs[None])*9+Oi[:,None])*9+Oi[None])*9+Os)*9+T)
        np.fill_diagonal(k,L)            # j == k: drop
        H+=np.bincount(k.ravel(),minlength=L+1)[:L]
    full=np.zeros(L,np.int64)
    for key in np.nonzero(H)[0].tolist():
        b1,b2,b3,o12,o13,o23,t=dec(key); bb=(b1,b2,b3); oo={(0,1):o12,(0,2):o13,(1,2):o23}
        for s in PERM:   # new slot m holds old slot s[m]
            ob=lambda x,y:oo[tuple(sorted((s[x],s[y])))]
            full[enc(bb[s[0]],bb[s[1]],bb[s[2]],ob(0,1),ob(0,2),ob(1,2),t)]+=H[key]
    full//=2
    # repeated words: (i,i,k), (i,k,i), (k,i,i) with k != i, and (i,i,i)
    I,K=np.nonzero(~np.eye(n,dtype=bool)); oik=O[I,K]
    for key in (enc(b[I],b[I],b[K],w[I],oik,oik,oik),enc(b[I],b[K],b[I],oik,w[I],oik,oik),enc(b[K],b[I],b[I],oik,oik,w[I],oik)):
        full+=np.bincount(key,minlength=L)
    full+=np.bincount(enc(b,b,b,w,w,w,w),minlength=L)
    out={}
    for key in np.nonzero(full)[0].tolist():
        b1,b2,b3,o12,o13,o23,t=dec(key); out[(4+4*b1,4+4*b2,4+4*b3,o12,o13,o23,t)]=int(full[key])
    return out
if __name__=='__main__':
    import json, time; from gf import words, triple_classes
    M=json.load(open('match48.json'))
    for pat in M:
        W=words(M[pat],48); t0=time.time(); a=classes(W); t1=time.time(); bref=triple_classes(W); print('%s: fast %.1f s, equal to the old count: %s'%(pat,t1-t0,a==bref))
