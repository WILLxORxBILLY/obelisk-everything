# 40-digit: a start on the 36-family where K(v) has no inverse, and two different starts (all amounts > 0) with the same shares of very large items
from lib import *
import pickle,mpmath as mp,time
mp.mp.dps=40; F=FAMS['quad36']; n=F.n
lab,x,q=pickle.load(open('cross_1.pkl','rb')); m=int(lab.max())+1; size=np.bincount(lab); rep=[int(np.where(lab==o)[0][0]) for o in range(m)]
f,r,_,l=pickle.load(open('best_quad36_1.pkl','rb')); x1=np.maximum(r[4],1e-13); x1=x1/x1.max(); lx=[mp.log(mp.mpf(float(x1[i]))) for i in rep]
# reduced table: C[o][p][s] = number of u in orbit p, other to rep o, with rep o + u in orbit s  -> (K(y)z)_o = sum C y_s z_p
C=np.zeros((m,m,m),int)
for o in range(m):
    for u in range(n):
        if F.adj[rep[o],u]: C[o,lab[u],lab[F.sum[rep[o],u]]]+=1
nz=[(o,p,s,int(C[o,p,s])) for o in range(m) for p in range(m) for s in range(m) if C[o,p,s]]
def KM(y):
    M=mp.zeros(m,m)
    for o,p,s,c in nz: M[o,p]+=c*y[s]
    return M
def solve(t,st):
    z,A,v=st; xx=[mp.exp((1-t)*a) for a in lx]
    for it in range(12):
        KA=KM(A); Kv=KM(v); Av=mp.matrix(A); vv=mp.matrix(v)
        F1=Av-z*mp.matrix(xx)-KA*Av; F2=2*KA*vv-vv; s=mp.fsum(int(size[o])*v[o] for o in range(m))-1
        J=mp.zeros(2*m+1,2*m+1); R=mp.zeros(2*m+1,1)
        for i in range(m):
            R[i,0]=-F1[i]; R[m+i,0]=-F2[i]; J[i,2*m]=-xx[i]; J[2*m,m+i]=int(size[i])
            for j in range(m): J[i,j]=(1 if i==j else 0)-2*KA[i,j]; J[m+i,j]=2*Kv[i,j]; J[m+i,m+j]=2*KA[i,j]-(1 if i==j else 0)
        R[2*m,0]=-s; d=mp.lu_solve(J,R); A=[A[i]+d[i] for i in range(m)]; v=[v[i]+d[m+i] for i in range(m)]; z=z+d[2*m]
        if max(abs(d[i]) for i in range(2*m+1))<mp.mpf(10)**-34: break
    return (z,A,v),xx
z,A,v=q[2:]; st=(mp.mpf(float(z)),[mp.mpf(float(A[i])) for i in rep],[mp.mpf(float(v[i]/v.sum())) for i in rep])
t0,t1=mp.mpf('0.3529'),mp.mpf('0.3531'); st,_=solve(t0,st); d0=mp.det(KM(st[2])); st,_=solve(t1,st); d1=mp.det(KM(st[2])); print('det changes sign:',mp.nstr(d0,5),mp.nstr(d1,5))
for _ in range(12):
    t2=t1-d1*(t1-t0)/(d1-d0); st,xx=solve(t2,st); d2=mp.det(KM(st[2])); t0,d0,t1,d1=t1,d1,t2,d2
    if abs(t1-t0)<mp.mpf(10)**-30: break
z,A,v=st; print('singular at t =',mp.nstr(t1,20),'det',mp.nstr(d1,3),'| z_c',mp.nstr(z,10),'| all start amounts >0:',min(xx)>0)
# kernel by inverse iteration
Kv=KM(v); k=mp.matrix([1]*m)
for _ in range(4):
    k=mp.lu_solve(Kv+mp.mpf(10)**-25*mp.eye(m),k); k=k/max(abs(k[i]) for i in range(m))
print('|K(v)k|',mp.nstr(max(abs(a) for a in Kv*k),3))
def st_of(s): B=[A[i]+s*k[i] for i in range(m)]; M=KM(B)*mp.matrix(B); return B,[B[i]-M[i] for i in range(m)]
s=mp.mpf(1)
while True:
    B1,y1=st_of(s); B2,y2=st_of(-s)
    if min(B1+B2)>0 and min(y1+y2)>0: break
    s/=2
for B in (B1,B2): print('same v: max |2K(A)v - v| =',mp.nstr(max(abs(a) for a in 2*KM(B)*mp.matrix(v)-mp.matrix(v)),3))
T1=mp.fsum(int(size[i])*y1[i] for i in range(m)); T2=mp.fsum(int(size[i])*y2[i] for i in range(m))
print('orbit size member | share in start one | share in start two | share among very large items (both)')
for i in range(m): print(i,size[i],format(F.S[rep[i]],'06b'),mp.nstr(y1[i]/T1,9),mp.nstr(y2[i]/T2,9),mp.nstr(v[i],9))
# independent float check: solve both starts forward
for y in (y1,y2):
    full=np.array([float(y[lab[i]]) for i in range(n)]); zz,AA,vv=F.solve(full/full.max()); print('forward check: max difference of v',abs(vv-np.array([float(v[lab[i]]) for i in range(n)])).max())
