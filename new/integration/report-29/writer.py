"""Exhaustive rational hidden-seed repair at a singular, noncommuting control."""
from itertools import product
import numpy as np
import random,json
# rank 2, d=3, two rational orthonormal bases multiplied by 5
V=np.array([[[3,-4],[4,3],[0,0]],[[3,0],[0,5],[4,0]]],dtype=np.int64)
P=V@V.transpose(0,2,1)
assert (P[0]@P[1]!=P[1]@P[0]).any()
B=8;m=4;L=512
def test(signs):
    rng=random.Random(1297)
    states={():np.ones((L,1),dtype=np.int64)}
    dims=[1];err=[];bad=[];off=[];gram=0
    for t in range(1,m+1):
        n=dims[-1];h=(n+1)//2;d=3*h;dims.append(d)
        Q=[]
        for j in range(L):
            U=np.eye(2*h,dtype=np.int64);idx=list(range(2*h));rng.shuffle(idx)
            diag=np.array([rng.choice([1,-1]) for _ in idx],dtype=np.int64)
            U=U[idx,:n]*(diag[:,None]if signs else 1)
            Q.append(U)
        Q=np.array(Q);nextstates={}
        for x in [0,1]:
            W=np.kron(V[x],np.eye(h,dtype=np.int64))@Q
            assert np.all(W.transpose(0,2,1)@W==25*np.eye(n,dtype=np.int64))
            gram+=L
            for w,a in states.items():
                b=(W@a[:,:,None])[:,:,0];nextstates[w+(x,)]=b
                u=b.reshape(L,3,h)
                R=(u@u.transpose(0,2,1)).sum(axis=0)
                # Actual output R/(L*25^t) and correction J/(2*L*25^t).
                den=L*25**t
                assert R.trace()==den and np.array_equal(P[x]@R,25*R)
                J=B*(den//25)*P[x]-2*(B-1)*R
                assert np.array_equal(J+2*(B-1)*R,B*(den//25)*P[x])
                assert J.trace()==2*den and np.array_equal(P[x]@J,25*J)
                E=V[x].T@J@V[x]
                if min(E[0,0],E[1,1])<0 or int(E[0,0])*int(E[1,1])<int(E[1,0])**2:
                    bad.append(''.join(map(str,w+(x,))))
                err.append(int(np.max(abs(2*R-(den//25)*P[x])))*10**6//(2*den)+1)
                off.append(int(abs(R[0,1]))*10**6//den+1)
        states=nextstates
    return dict(widths=dims,gram=gram,prefixes=len(err),ppm=err,offPPM=off,negative=bad)
a=test(True);b=test(False)
assert not a['negative'] and b['negative']
# With no promotion or deletion, any leakage onto an excluded axis makes correction negative.
assert 0*B-(B-1)*1<0
print(json.dumps(dict(signed=a,removed=b,schedules=L,exceptionCount=B),indent=1))
