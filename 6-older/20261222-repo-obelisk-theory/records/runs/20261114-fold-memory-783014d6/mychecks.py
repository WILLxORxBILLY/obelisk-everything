import numpy as np
rng=np.random.default_rng(7)
s1=np.array([[0,1],[1,0]],complex); s2=np.array([[0,-1j],[1j,0]]); s3=np.array([[1,0],[0,-1]],complex); I=np.eye(2)
def J(S0,s): return 0.5*(S0*I+s[0]*s1+s[1]*s2+s[2]*s3)
def bloch(M): return np.real([np.trace(M), np.trace(M@s1), np.trace(M@s2), np.trace(M@s3)])
# 1. arms: half sum of landings = positive part = Frobenius-nearest PSD; mirror = |J|
worst=0
for _ in range(2000):
    n=rng.normal(size=3); n/=np.linalg.norm(n)
    D=rng.uniform(0,1); r=rng.uniform(D,2)
    M=J(D,r*n); w,V=np.linalg.eigh(M)
    pos=V@np.diag(np.maximum(w,0))@V.conj().T; absM=V@np.diag(abs(w))@V.conj().T
    down=J(r,r*n); across=J(D,D*n); mirror=J(r,D*n)
    worst=max(worst,np.abs((down+across)/2-pos).max(),np.abs(mirror-absM).max())
print("1 arms: half-sum = positive part, mirror = |J|; worst err",worst)
# 2. a real (drawn-cone) state is the even mix of one pure complex state and its conjugate;
#    the drawn disc at each depth is the shadow of a hemisphere of pure states
worst=0
for _ in range(2000):
    S0=rng.uniform(0.01,1); ang=rng.uniform(0,2*np.pi); q=rng.uniform(0,1)
    z,x=S0*q*np.cos(ang),S0*q*np.sin(ang); y=np.sqrt(max(S0**2-z*z-x*x,0))
    R=J(S0,[x,0,z]); P=J(S0,[x,y,z])
    worst=max(worst,np.abs(np.linalg.det(P)), np.abs((P+P.conj())/2-R).max())
print("2 real state = (pure + conjugate)/2; worst err",worst)
# 3. entropy gap under the lift: the drawn point's own entropy = what the dropped phase hides
def h2(p):
    p=np.clip(p,1e-15,1-1e-15); return -(p*np.log2(p)+(1-p)*np.log2(1-p))
q=0.6; print("3 drawn point at relative distance 0.6: own entropy",h2((1+q)/2),"bits; its lift is pure (0 bits)")
# 4. V unnormalised = is - isn't = (is+isn't) * (is-isn't)/(is+isn't)
r00,r11,r22=0.5,0.2,0.3; print("4 depth",r00+r11,"lean",(r00-r11)/(r00+r11),"product",(r00+r11)*(r00-r11)/(r00+r11),"= z",r00-r11)
# 5. purity on the centre line with real weight on is and isn't
print("5 centre line, is=isn't=0.4, neither=0.2: depth",0.8,"relative arrow length",0.0)
