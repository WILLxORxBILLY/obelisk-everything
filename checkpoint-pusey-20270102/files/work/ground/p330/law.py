import sys, math; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q, BehindScan as H
def rings(st0,ns,L=4):
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(st0); P,ln=H.depths(start,T,40); W={k:H.split(P[k],A,I,K) for k in range(41)}; l2=math.log(2); out=[]
    pr=[(a,b) for a in range(K) for b in range(K) if A[a][b]]; pr=pr if len(pr)<200 else [pr[i] for i in range(0,len(pr),len(pr)//60)]
    for n in ns:
        r=P[min(n,40)].copy(); N=[]
        for i in range(1,n):
            r=r@W[min(n-i,40)]; d=n-i                                      # links of depth d, places of depth d-1
            if d>40 or ln[d-1]>n*l2: continue                              # far more places there than things behind one: no ring
            c=ln[d]+np.log(np.maximum(P[d],1e-300)); v=np.log(np.maximum(r,1e-300))+i*l2; x=np.exp(np.clip(v-c,-700,6)); q=np.where((r>0)&(P[d]>0),-2*np.expm1(-x)*np.exp(-x),0.)
            if not q.any(): continue
            big=math.log(q.max()); M=A*(q/q.max())[I]; D=P[d-1][:,None]*M; t=0.
            for a,b in pr: C=np.nonzero(A[a]*A[b])[0]; Z=D[np.ix_(C,C)]; t+=np.trace(np.linalg.matrix_power(Z,L))
            if t>0: N.append((math.log(t/len(pr)/(2*L))+L*(ln[d-1]+big),d))
        m=max(N) if N else (-999,0); tot=m[0]+math.log(sum(math.exp(y-m[0]) for y,_ in N)) if N else -999
        out.append((n,tot/math.log(10),m[1]))
    return nm,out
if __name__=='__main__':
    for a in Q.STARTS[1:]:
        nm,o=rings(a,range(8,201)); print(nm,[(n,round(10**t,1) if t<4 else '10^%.1f'%t,d) for n,t,d in o if n in (8,9,10,12,14,16,17,18,20,25,30,35,40,45,50,60,80,100,120,150,200)]); print('   fewest from depth 17 on',min((t,n) for n,t,_ in o if n>=17),'depths 17 on with fewer than one:',[n for n,t,_ in o if n>=17 and t<0])
        nm,o=rings(a,(14,16,18,25,50,100),6); print('   rings of six',[(n,round(10**t,1) if t<4 else '10^%.1f'%t) for n,t,_ in o])
