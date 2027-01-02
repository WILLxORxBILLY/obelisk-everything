import numpy as np
from numpy.fft import fftn,ifftn
# A[d] = number of things (up to a common factor) whose two end points differ by d; A' = S + 2 (A*A) off 0
def go(dim,n,L,steps):
    A=np.zeros((L,)*dim); S=np.zeros_like(A)
    for s in steps: S[tuple(x%L for x in s)]+=1
    A=S.copy(); scale=0.; out=[]
    idx=np.stack(np.meshgrid(*[np.where(np.arange(L)<L//2,np.arange(L),np.arange(L)-L)]*dim,indexing='ij')); r2=(idx**2).sum(0)
    for t in range(1,n+1):
        C=np.real(ifftn(fftn(A)**2)); C[(0,)*dim]=0; A=S*np.exp(-2*scale)*1.0+2*C if False else (S/np.exp(2*scale) if scale<300 else 0*S)+2*C
        T=A.sum(); 
        # keep numbers in range: divide by T
        A/=T; scale=2*scale+np.log(T)
        out.append((t,float((r2*A).sum())))
    return A,out
A,o=go(1,11,1<<13,[(1,),(-1,)])
print('row: round, mean square length:',[(t,round(v,2)) for t,v in o]); print('  ratio of one round to the last:',[round(o[i+1][1]/o[i][1],4) for i in range(len(o)-1)])
v=o[-1][1]; print('  against the bell curve at 1,2,3 spreads:',[round(A[int(k*v**.5)]/A[1]*1/np.exp(-(int(k*v**.5)**2-1)/(2*v)),4) for k in (1,2,3)])
A,o=go(2,9,1<<9,[(1,0),(-1,0),(0,1),(0,-1)])
print('square net: mean square length:',[(t,round(v,2)) for t,v in o])
for n in (3,5,7,9):
    A,_=go(2,n,1<<9,[(1,0),(-1,0),(0,1),(0,-1)]); print('  round',n,'kinds at distance 5: (5,0) against (3,4):',round(A[5,0]/A[3,4],4),'| distance 10: (10,0) against (6,8):',round(A[10,0]/A[6,8],4) if A[6,8]>0 else None)
