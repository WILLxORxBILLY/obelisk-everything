"""Exact counts: all 256^3 triples of words of each twin, sorted by their table of whole comparisons
(3 weights, 3 overlaps), and then with the triple overlap added.  Weights are 0,4,..,16 and overlaps even, so the keys are small."""
import numpy as np
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return np.array(v)
h8=[0b11110000,0b11001100,0b10101010,0b11111111]; C={'e8 e8':span([b<<(8*i) for i in range(2) for b in h8]),'d16':span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])}
pc=np.array([bin(i).count('1') for i in range(1<<16)]); H2={}; H3={}
for n,W in C.items():
    w=pc[W]//4; O=pc[W[:,None]&W[None]]; assert (O%2==0).all() and (pc[W]%4==0).all(); O//=2
    h2=np.zeros(5**3*9**3,np.int64); h3=np.zeros(5**3*9**3*17,np.int64)
    for i in range(256):
        T=pc[(W[i]&W)[:,None]&W[None]]; g=((((w[i]*5+w[:,None])*5+w[None])*9+O[i][:,None])*9+O[i][None])*9+O
        h2+=np.bincount(g.ravel(),minlength=len(h2)); h3+=np.bincount((g*17+T).ravel(),minlength=len(h3))
    H2[n],H3[n]=h2,h3; assert h2.sum()==256**3
def show(k,t=None):
    o=[]
    for _ in range(3): o.append(2*(k%9)); k//=9
    ws=[]
    for _ in range(3): ws.append(4*(k%5)); k//=5
    return 'weights %s overlaps %s'%([int(v) for v in ws[::-1]],[int(v) for v in o[::-1]])+('' if t is None else ' triple overlap %d'%t)
d2=np.nonzero(H2['e8 e8']!=H2['d16'])[0]; d3=np.nonzero(H3['e8 e8']!=H3['d16'])[0]
print('all 16,777,216 triples, sorted by whole comparisons: kinds %d, kinds where the counts differ: %d'%((H2['d16']+H2['e8 e8']>0).sum(),len(d2)))
for k in d2[:4]: print('   ',show(k),'  e8 e8 %d  d16 %d'%(H2['e8 e8'][k],H2['d16'][k]))
print('sorted by comparisons plus the triple overlap: kinds %d, kinds where the counts differ: %d'%((H3['d16']+H3['e8 e8']>0).sum(),len(d3)))
