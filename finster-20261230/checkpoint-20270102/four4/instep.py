"""Beside the kept J, two cells (kinds 1..15, form w).  A full record: three sure things.  For each of them as time: which of its three space words are sure, and are the others other to a sure thing?"""
import itertools,collections,numpy as np
w=lambda a,b:sum(((a>>2*i&1)*(b>>2*i+1&1)+(a>>2*i+1&1)*(b>>2*i&1)) for i in range(2))&1; V=range(1,16); T=collections.Counter()
L={frozenset((h,r,h^r)) for h in V for r in V if h!=r and not w(h,r)}
for l in L:
    for c in l:
        ax={frozenset((v,v^c)) for v in V if v!=c and not w(v,c)}; sure=[a for a in ax if a<=l]; rest=[a for a in ax if a not in sure]
        T['space words %d; sure ones %d, made of the two other sure things: %s; each of the rest is other to both of those: %s'%(len(ax),len(sure),all(a==l-{c} for a in sure),all(w(v,s) for a in rest for v in a for s in l-{c}))]+=1
print('records',len(L)); [print(k,':',v) for k,v in T.items()]
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1.,-1]);Y=1j*X@Z; k=np.kron
W,H,B,C=1j*k(I,Z),1j*k(Z,I),1j*k(X,I),1j*k(Y,I); g=np.random.default_rng(5); e=0
for _ in range(200):
    t,x,y,z=g.normal(size=4); M=t*W+x*H+y*B+z*C; e=max(e,abs(abs(np.linalg.det(M))**.5-abs(t*t-x*x-y*y-z*z)))
    for n in range(4):
        v=np.eye(4)[n]; sw,sh=(W[n,n]/1j).real,(H[n,n]/1j).real; e=max(e,abs(v@M@v-1j*(t*sw+x*sh)))
print('form t^2-x^2-y^2-z^2 holds, and in each state where all three are sure only t +- x is left: error below 1e-9:',e<1e-9)
