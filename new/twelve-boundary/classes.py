import numpy as np
from pathlib import Path


M=4096;P=65521
def read(f):
 a=np.zeros((int(f.readline()),M),np.int64)
 for row in a:
    l=np.fromstring(f.readline(),sep=' ',dtype=np.int64)
    row[l[::2]]=l[1::2]
 return a
def clean(K):
 C=[int.from_bytes(s,'little') for s in np.packbits(K.T.astype(np.uint8),axis=1,bitorder='little')]
 while True:
    blocks={}
    for i,z in enumerate(C):
        if z:blocks.setdefault(z,[]).append(i)
    bad=set()
    for z,H in blocks.items():
        span={H[0]}
        for j in H[1:]:
            if j not in span:span|={x^H[0]^j for x in span}
            if any(not C[x] for x in span):
                bad.add(z);break
    if not bad:return C
    while bad:
        z=bad.pop()
        p=1<<(z.bit_length()-1)
        C=[x^z if x&p else x for x in C]
        bad={x^z if x&p else x for x in bad}-{0}
def impose(R,Z):
 for j in Z:
    I=np.flatnonzero(R[:,j])
    if not len(I):continue
    a=I[0]
    if len(I)>1:
        v=R[a]*pow(int(R[a,j]),-1,P)%P
        R[I[1:]]=(R[I[1:]]-R[I[1:],j,None]*v)%P
    R[a]=0
 return R[np.any(R,axis=1)]
def walsh(R):

 d=1
 while d<M:
    a=R.reshape(-1,2,d)
    x=a[:,0,:].copy()
    a[:,0,:]+=a[:,1,:]
    a[:,1,:]=x-a[:,1,:]
    d*=2
 R%=P
 return R

def classes(R):
 if not len(R):return [0]*M
 assert not R[:,0].any()
 R=R.copy()
 first=R[R.astype(bool).argmax(axis=0),np.arange(M)]
 R[:,first>P//2]=(-R[:,first>P//2])%P
 D={}
 return [D.setdefault(x.tobytes(),len(D)) for x in R.T.astype(np.uint16)]
from collections import Counter
def hull(H):
 a=H[0]
 B={a}
 for b in H:
    if b not in B:B|={x^a^b for x in B}
 return B
def closure(z):
 blocks={}
 for i,t in enumerate(z):blocks.setdefault(t,[]).append(i)
 G={}
 for q,h in blocks.items():
    if q==0:continue
    S=hull(h)
    while True:
        T=set(z[x]for x in S)
        if 0 in T:break
        if sum(len(blocks[c]) for c in T)==len(S):
            G[q]=S;break
        S=hull([v for c in T for v in blocks[c]])
 return blocks,G

def generate(i):
 with Path(f'mod/{i}').open() as f:
    R=read(f);a=len(R)
    if not a:return i,0,0,[0]*M
    if a<=240:
        K=read(f);C=clean(K)
        R=impose(R,np.flatnonzero(~np.array(C,dtype=bool)))
    R=walsh(R)
    while True:
        t=classes(R)
        B,G=closure(t)
        if len(B)==len(G)+1:break
        if a>240:
            f.seek(0);R=read(f);K=read(f);C=clean(K)
            R=walsh(impose(R,np.flatnonzero(~np.array(C,dtype=bool))))
        while True:
            I=[x for h in B if h not in G for x in B[h]]
            R=impose(R,I)
            t=classes(R)
            B,G=closure(t)
            if len(B)==len(G)+1:break
        break
    return i,a,len(R),t
if __name__=='__main__':
 for i in range(2048):
    i,a,b,v=generate(i)
    print(i,a,b,*v)
