import numpy as np
rng=np.random.default_rng(3)
s=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.array([[1,0],[0,-1]],complex)]
def J(S0,v): return 0.5*(S0*np.eye(2)+sum(v[i]*s[i] for i in range(3)))
def coords(M): return np.real([np.trace(M)]+[np.trace(M@si) for si in s])
def interval(c): return c[0]**2-c[1]**2-c[2]**2-c[3]**2
w=0
for _ in range(500):
    T=rng.normal(size=(2,2))+1j*rng.normal(size=(2,2)); T/=np.sqrt(np.linalg.det(T))  # det T = 1
    c=rng.normal(size=4); M=J(c[0],c[1:])
    w=max(w,abs(interval(coords(T@M@T.conj().T))-interval(c)))
print("det-1 boundary steps keep depth^2 - distance^2 exactly; worst err",w)
# repair direction: from place (D,r) to ((D+r)/2,(D+r)/2) in (depth, distance)
D,r=0.5,0.8; d=np.array([(D+r)/2-D,(D+r)/2-r]); print("repair step",d,"interval of step",d[0]**2-d[1]**2)
# which-hemisphere: overlap of the two lifts and the drawn point's entropy
def h2(p): return -(p*np.log2(p)+(1-p)*np.log2(1-p))
for q in [0.0,0.3,0.6,0.9]:
    y=np.sqrt(1-q*q); a=np.array([q,y,0.0]); b=np.array([q,-y,0.0])
    ov=(1+a@b)/2; ent=h2((1+q)/2) if q<1 else 0
    print(f"q={q}: overlap of the two hidden pure states {ov:.3f} (q^2={q*q:.3f}); drawn entropy {ent:.3f} bits")
