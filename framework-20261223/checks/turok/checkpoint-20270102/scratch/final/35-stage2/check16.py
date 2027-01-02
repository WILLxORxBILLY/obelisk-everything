"""Check the method on the twins (length 16) against the exact stage-2 tables of section 7t (balance.npz):
for the word-only kinds (signed weight-4, signed weight-8, weight-4 with a 2), evaluate the exact table at random points."""
import numpy as np, itertools, random
from gf import *
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return np.array(v,dtype=np.uint64)
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
codes={'E8pE8':span([b<<(8*i) for i in range(2) for b in h8]),'D16p':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
if __name__=='__main__':
    Bz=np.load('balance.npz'); rnd=random.Random(5)
    kind_len={0:2,2:4,4:4}; ok=True
    for trial in range(2):
        pt=tuple(rnd.randrange(2,p-1) for _ in range(3))
        for nm,W in codes.items():
            w=pc(W); Wn=W[(w==4)|(w==8)]; C=triple_classes(Wn); mine=tables(C,16,pt)
            A=Bz[nm]; ref={}
            for k1,k2,k3 in itertools.product((0,2,4),repeat=3):
                lens=(kind_len[k1],kind_len[k2],kind_len[k3]); arr=A[k1,k2,k3]
                for i,j,l in zip(*np.nonzero(arr)):
                    e=[2*(int(i)-4),2*(int(j)-4),2*(int(l)-4)]          # raw x.y
                    ref[lens]=(ref.get(lens,0)+int(arr[i,j,l])*pow(pt[0],e[0],p)*pow(pt[1],e[1],p)*pow(pt[2],e[2],p))%p
            same=all(mine.get(k,0)==ref.get(k,0) for k in set(mine)|set(ref)); ok&=same
            print('twins %s, point %d: method equals the exact stage-2 table for all length patterns: %s'%(nm,trial,same),flush=True)
    print('method checked:',ok)
