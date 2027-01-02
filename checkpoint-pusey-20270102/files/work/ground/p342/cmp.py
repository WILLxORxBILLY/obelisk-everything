import sys, math; sys.dont_write_bytecode=True; G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'; sys.path.insert(0,G+'p342')
import numpy as np, LineScan as Q, BehindScan as H
nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); P,ln=H.depths(start,T,40); W={k:H.split(P[k],A,I,K) for k in range(41)}; mp=[(a,b) for a in range(K) for b in range(a+1,K) if A[a][b]]
print('things of depth 3 and 4 by the program',round(math.exp(ln[3]),2),round(math.exp(ln[4])),'; exact depth 3: 3568')
mean=list(st); ends=[0,5]
for r in range(3):
    k=len(mean); o=ends[-2]; mean+=[mean[i]^mean[j] for i in range(k) for j in range(k) if (i>=o or j>=o) and B[mean[i]][mean[j]]]; ends.append(len(mean))
L=np.bincount([ix[m] for m in mean[ends[3]:ends[4]]],minlength=K); allm=np.bincount([ix[m] for m in mean],minlength=K); print('per meaning, depth 3:',L.tolist(),'law',np.round(P[3]*math.exp(ln[3]),1).tolist()); new4=int((allm@A@allm)-sum(np.bincount([ix[m] for m in mean[:ends[3]]],minlength=K)@A@np.bincount([ix[m] for m in mean[:ends[3]]],minlength=K) for _ in (0,))); print('things of depth 4, exact',new4,'; with both makers of depth 3',int(L@A@L))
n=20; r=P[20].copy()
for i in range(1,17): r=r@W[n-i]
v=r*2.**16; res=[]
for a,b in mp:
    c=[m for m in range(K) if A[a][m]*A[b][m]]; x=np.array([[v[I[p][q]]*W[3][I[p][q]][p]/max(L[p]*L[q],1) if A[p][q] else 0 for q in range(K)] for p in range(K)]); w=1-np.exp(-x); D=L[:,None]*2*w*(1-w)*A
    N4=math.exp(ln[4])*P[4]; y=np.where(N4>0,v/np.maximum(N4,1e-9),0); w2=1-np.exp(-y); D2=(P[3]*math.exp(ln[3]))[:,None]*A*(2*w2*(1-w2))[I]; res.append([float(np.trace(np.linalg.matrix_power(M[np.ix_(c,c)],4)))/8 for M in (D,D2)])
res=np.array(res); print('all 60 pairs of meanings: mean number of rings, makers of depth 3',res[:,0].mean().round(1),'; as in step 330',res[:,1].mean().round(1)); print('every third pair:',res[::3].mean(0).round(1))
