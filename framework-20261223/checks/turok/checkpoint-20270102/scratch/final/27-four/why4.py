"""Recompute each part of the four-root count from bit data alone, and compare with the direct count (four.py) cell by cell.
k carry roots, 4-k signed roots.  A part with m code words depends on the m words only through how they overlap:
the sizes of the regions of their Venn diagram.  So: count the ordered m-tuples of weight-4 words by region sizes (bit data),
build one example for each, and enumerate all signs and all carry roots for it."""
import numpy as np, itertools
from orbits import CODES
D=np.load('four.npz'); DIRECT={'E8+E8':D['E8pE8'],'D16+':D['D16p']}
E=np.eye(16,dtype=np.int64); CR=np.array([s*2*E[i] for i in range(16) for s in (-1,1)])
def signed(pos):
    out=np.zeros((2**len(pos),16),np.int64)
    for r,s in enumerate(itertools.product((-1,1),repeat=len(pos))): out[r,pos]=s
    return out
def regions(ws):                     # region sizes of the Venn diagram of the words (each a set of places)
    m=len(ws); out=[]
    for a in itertools.product((0,1),repeat=m):
        if any(a): out.append(sum(1 for i in range(16) if all((i in w)==bool(b) for w,b in zip(ws,a))))
    return tuple(out)
def example(reg,m):                  # words with these region sizes
    ws=[[] for _ in range(m)]; i=0
    for a,n in zip([a for a in itertools.product((0,1),repeat=m) if any(a)],reg):
        for _ in range(n):
            for j in range(m):
                if a[j]: ws[j].append(i)
            i+=1
    return ws
def local(slots):                    # slots: list of arrays of vectors; histogram of the six inner products in slot order
    V=[np.asarray(s) for s in slots]
    ip=lambda a,b:(V[a]@V[b].T)//2+2
    P12,P13,P14,P23,P24,P34=ip(0,1),ip(0,2),ip(0,3),ip(1,2),ip(1,3),ip(2,3)
    k=(((((P12[:,:,None,None]*5+P13[:,None,:,None])*5+P14[:,None,None,:])*5+P23[None,:,:,None])*5+P24[None,:,None,:])*5+P34[None,None,:,:])
    return np.bincount(k.ravel(),minlength=5**6)
for nm,W in CODES.items():
    w4=[[i for i in range(16) if w>>(15-i)&1] for w in W if bin(w).count('1')==4]; H=DIRECT[nm]; res=[]
    for c in range(5):                                # c carry roots, 4-c signed roots
        m=4-c; cls={}
        for t in itertools.product(range(28),repeat=m):  # ordered m-tuples of weight-4 words, by region sizes (bit data)
            key=regions([set(w4[i]) for i in t]); cls[key]=cls.get(key,0)+1
        tot=np.zeros(5**6,np.int64)
        for slots_c in itertools.combinations(range(4),c):     # which of the four slots hold the carry roots
            for reg,n in cls.items():
                ws=example(reg,m) if m else []; it=iter(ws); sl=[CR if s in slots_c else signed(next(it)) for s in range(4)]
                tot+=n*local(sl)
        res.append(((tot==H[c]).all(),len(cls)))
    print('%s: recomputed from bit data equals the direct count, cell by cell, for k = 0..4: %s'%(nm,[r[0] for r in res]))
    print('   number of overlap classes used for k = 0..4: %s'%[r[1] for r in res])
# the bit data itself: ordered triples of weight-4 words by region sizes, in both spaces
cl={}
for nm,W in CODES.items():
    w4=[set(i for i in range(16) if w>>(15-i)&1) for w in W if bin(w).count('1')==4]; c={}
    for t in itertools.product(range(28),repeat=3): k=regions([w4[i] for i in t]); c[k]=c.get(k,0)+1
    cl[nm]=c
keys=sorted(set(cl['E8+E8'])|set(cl['D16+'])); dif=[k for k in keys if cl['E8+E8'].get(k,0)!=cl['D16+'].get(k,0)]
print('ordered triples of weight-4 words by overlap class: %d classes, %d differ'%(len(keys),len(dif)))
names=[''.join(str(j+1) for j in range(3) if a[j]) for a in itertools.product((0,1),repeat=3) if any(a)]   # region = the words it lies in
for k in dif: print('   places in only %s: E8+E8 %d, D16+ %d'%(', '.join('%s=%d'%(n,v) for n,v in zip(names,k)),cl['E8+E8'].get(k,0),cl['D16+'].get(k,0)))
