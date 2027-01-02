import sys; sys.dont_write_bytecode=True
import numpy as np, math, LineScan as Q, BehindScan as H
W,rho,K,X,ix,I,A=H.sizes(Q.STARTS[1],1200); y=W.sum(0)
# the tail of the sum: sizes fall off as s^(-3/2), odd and even apart
for p in (1199,1200): y=y+W[p]*p**1.5*(2/math.sqrt(p+1))/2
J=np.array([[2*y[I[m2][m]]*A[m2][m] for m in range(K)] for m2 in range(K)]); ev,V=np.linalg.eig(J.T); i=int(np.argmax(ev.real)); u=np.abs(V[:,i].real); print('largest number of the table, should be 1:',round(float(ev[i].real),4))
def sh(v): return np.round(v/v.sum()*K,2).tolist()
print('what a part of each meaning can go into:',sh(u)); print('parts of large size in a large thing:',sh((W[1199]+W[1200])*u)); print('by size of the part',{k:sh(W[k]*u) for k in (3,4,5,6,7)})
# a thing of size s: parts of size k, each thing once; all different from about size log s on
for s in (300,1000,3000,10**6,10**12,10**24):
    c=s/ (sum(k*0+ (W[k]*u).sum() for k in range(1,1201))); t=np.zeros(K)
    for k in range(1,1201):
        n=W[k]/rho**k if k<250 else np.full(K,1e250); e=c*W[k]*u      # how many of this size and meaning there are; how often they occur
        t+=np.where(n>0,n*(1-np.exp(-np.where(n>0,e/np.where(n>0,n,1),0))),0)
    print('size %.0e'%s,'worst and best meaning',round(float(t.min()/t.sum()*K),3),round(float(t.max()/t.sum()*K),3),sh(t))
