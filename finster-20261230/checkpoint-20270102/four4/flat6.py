"""Six plain links at each point.  Logarithm of the ways for each point, 1/2 mean log(1 + w^2), for: all rolled up ; the square net in three directions ; the flat net of triangles.
Flat net: steps a, b and c = a b^-1, each two other, so every way round a corner cancels ; -A^2 = sum (2 - T^2 - T^-2), and c^2 = -a^2 b^-2.  Checked against the determinant of a real table of signs."""
import numpy as np
t=(np.arange(96)+.5)*2*np.pi/96; C=np.cos(t); a,b=np.meshgrid(t,t); x=C[:,None,None]+C[None,:,None]+C[None,None,:]
print('rolled up          %.5f'%(.5*np.log(7))); print('square net, d = 3  %.5f'%(.5*np.log(7-2*x).mean())); print('triangles, flat    %.5f'%(.5*np.log(7-2*(np.cos(a)+np.cos(b)-np.cos(a-b))).mean())); print('triangles, other sign %.5f'%(.5*np.log(7-2*(np.cos(a)+np.cos(b)+np.cos(a-b))).mean()))
def table(L,s):
    n=L*L; A=np.zeros((n,n)); i=lambda x,y:(x%L)*L+y%L
    for x in range(L):
        for y in range(L):
            p=i(x,y)
            for q,v in ((i(x+1,y),1),(i(x,y+1),(-1)**x),(i(x+1,y-1),s*(-1)**x)): A[p,q]+=v; A[q,p]-=v
    return A
for s in (1,-1):
    A=table(24,s); S=A@A.T; d=np.diag(S); off=S-np.diag(d); k=np.count_nonzero(np.abs(off)>1e-9,1)
    print('real signs, c sign %+d: links at a point %d, two-step ways left over (all straight on) %s, log ways for each point %.5f'%(s,np.count_nonzero(A[0]),set(k.tolist()),np.linalg.slogdet(np.eye(len(A))+A)[1]/len(A)))
