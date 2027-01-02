"""The roots (length^2 2) of the two size-16 spaces, written from their bit codes: a word plus a carry, x = word + 2*(whole numbers).
Bit roots: signs +-1 on a weight-4 word (28 words x 16 signs = 448).  Carry roots: +-2 in one place (32).  Inner product x.y/2.
Count triples by their table of inner products: with bit roots only, and with the carry roots added."""
import numpy as np, itertools
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return v
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
codes={'e8 e8':span([b<<(8*i) for i in range(2) for b in h8]),'d16':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
def roots(W):
    bit=[]
    for w in W:
        pos=[i for i in range(16) if w>>(15-i)&1]
        if len(pos)!=4: continue
        for s in itertools.product((-1,1),repeat=4):
            v=np.zeros(16,int); v[pos]=s; bit.append(v)
    carry=[]
    for i in range(16):
        for s in (-2,2): v=np.zeros(16,int); v[i]=s; carry.append(v)
    return np.array(bit),np.array(carry)
def hist3(R):
    M=(R@R.T)//2+4; n=len(R); H=np.zeros(9**3,np.int64)
    for i in range(n): H+=np.bincount((M[i][:,None]*81+M[i][None]*9+M).ravel(),minlength=729)
    return H
out={}
for nm,W in codes.items():
    b,c=roots(W); assert len(b)==448 and len(c)==32
    U=np.array([[w>>(15-i)&1 for i in range(16)] for w in W if bin(w).count('1')==4])   # the 28 words, no signs
    MU=U@U.T; HU=np.zeros(5**3,np.int64)
    for i in range(len(U)): HU+=np.bincount((MU[i][:,None]*25+MU[i][None]*5+MU).ravel(),minlength=125)
    out[nm]=(HU,hist3(b),hist3(np.vstack([b,c])))
for k,label in ((0,'the 28 weight-4 words, no signs'),(1,'with all signs (448 roots)'),(2,'and the 32 carry roots (480)')):
    d=(out['e8 e8'][k]!=out['d16'][k]).sum(); print('%-34s kinds of triple: %3d, kinds where the counts differ: %d'%(label,(out['d16'][k]+out['e8 e8'][k]>0).sum(),d))
print('   example without signs, three words with no places in common: e8 e8 %d, d16 %d'%(out['e8 e8'][0][0],out['d16'][0][0]))
