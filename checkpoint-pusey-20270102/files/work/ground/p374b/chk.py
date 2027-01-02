import numpy as np, sys
sys.dont_write_bytecode=True
import MassScan as S
B=S.bodies(); names=list(B); vec={}
for n in names: b,p=B[n]; 
T={n:S.table(B[n][0]) for n in names}
# sums per beat
F={}
for n in names:
    b,p=B[n]; t=T[n]/p[3]; F[n]=(t[:3,3],t[3,3])
ok=True; out=[]
for i,m in enumerate(names):
    for n in names[i:]:
        (p1,N1),(p2,N2)=F[m],F[n]; dot=N1*N2-p1@p2; M1=N1**2-p1@p1; M2=N2**2-p2@p2
        t1=T[m]/B[m][1][3]; t2=T[n]/B[n][1][3]; e=np.diag([1,1,1,-1.]); tr=lambda t:np.trace(e@t); ein=2*np.trace(e@t1@e@t2)-tr(t1)*tr(t2); f=(2*dot**2-M1*M2)/(N1*N2); ok&=abs(ein-f)<1e-9
print('all 28 pulls are (2 (P1.P2)^2 - M1^2 M2^2)/(N1 N2):',ok)
rng=np.random.default_rng(3)
for _ in range(4):
    k=rng.normal(size=4)*.02; M=S.H(k); M=(M+M.conj().T)/2; e,U=np.linalg.eigh(M); o=np.argsort(abs(e)); z=int((abs(e)<1e-9*abs(e).max()).sum()); Z=U[:,o[:z]]
    ov=[float(np.linalg.norm(Z.conj().T@S.wave(*B[n],k))/np.linalg.norm(S.wave(*B[n],k))) for n in names]; print('directions with no answer',z,'; size of the next %.1e'%(abs(e)[o[z]]/abs(e).max()),'; the seven bodies meet them by at most %.1e'%max(ov))
