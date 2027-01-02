"""Compare: 'full' and 'cut' (full minus the T4 part), two roots and one vector of length^2 6.  Then pairs (one root, one vector)."""
import numpy as np
F=np.load('full.npy'); T4=np.load('t4.npy'); C=F-T4
names=['E8+E8','D16+']
def show(k): P,Q,R=k//625*2-12,(k//25)%25*2-12,k%25*2-12; return 'inner products (half of x.y) %d, %d, %d'%(P//2,Q//2,R//2)
tot=480*480*1050240
print('totals: full',[int(F[i].sum())==tot for i in (0,1)],' cut',[int(C[i].sum())==480*480*(1050240-1792) for i in (0,1)])
for lab,A in (('full (carry digit up to 3)',F),('cut (carry digit up to 2)',C)):
    d=np.nonzero(A[0]!=A[1])[0]; print('%-28s kinds %d, kinds where the counts differ: %d'%(lab,int(((A[0]>0)|(A[1]>0)).sum()),len(d)))
    for k in d[:4]: print('      %s:  E8+E8 %d, D16+ %d'%(show(k),A[0][k],A[1][k]))
# pairs: sum out the second root (the P and R axes are about it): one root and one vector of length^2 6, by their inner product
for lab,A in (('full',F),('cut',C)):
    pr=[A[i].reshape(25,25,25).sum(axis=(0,2))//480 for i in (0,1)]
    print('pairs, %-4s: counts by inner product E8+E8 %s | D16+ %s  same: %s'%(lab,pr[0][pr[0]>0].tolist(),pr[1][pr[1]>0].tolist(),(pr[0]==pr[1]).all()))
