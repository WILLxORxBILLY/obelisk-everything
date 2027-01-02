import numpy as np
from math import sqrt
L=400; T=120; d=.25; mv=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(0,0)]; ch=[((c-1)%6,(c+1)%6,c) for c in range(6)]
i,j=np.meshgrid(np.arange(L)-L//2,np.arange(L)-L//2,indexing='ij'); X=i+j/2; Y=j*sqrt(3)/2; R=np.hypot(X,Y)
def step(f,eps):   # chances of each kind at each place; eps=None: full rule, else only first order in a weak heap
    g=f.copy(); one=1-f
    for a,b,c in ch:
        o=[k for k in range(7) if k not in (a,b,c,6)]; rest=np.prod([one[k] for k in o],0)
        r=rest*(f[a]*f[b]*one[c]*one[6]-f[c]*f[6]*one[a]*one[b]); g[a]-=r; g[b]-=r; g[c]+=r; g[6]+=r
    return np.array([np.roll(g[k],mv[k],(0,1)) for k in range(7)])
def ring(n,ang):
    # along a direction: mean over a narrow wedge, by distance
    th=np.arctan2(Y,X); out=[]
    m=np.min([np.abs((th-ang-k*np.pi/3+np.pi)%(2*np.pi)-np.pi) for k in range(6)],0)<.06; r=np.arange(50,115); v=[n[m&(abs(R-q)<.75)].mean() for q in r]; k=int(np.argmax(v)); return int(r[k]),float(v[k])
for name,amp,w in (("very weak heap, 4 wide",1e-4,4.),("very weak, 1 wide",1e-4,1.),("very weak, 12 wide",1e-4,12.),("strong heap, 4 wide",.6,4.),("strong heap, 12 wide",.6,12.)):
    f=np.full((7,L,L),d)+amp*np.exp(-R**2/2/w**2)*np.ones((7,1,1)); pos=[]
    for t in range(1,T+1):
        f=step(f,None)
        if t in (60,120): pos.append((t,ring(f.sum(0)-7*d,0),ring(f.sum(0)-7*d,np.pi/6)))
    a,b=pos; print(name,": beat 60 top at",a[1][0],a[2][0],"; beat 120 top at",b[1][0],b[2][0],"; per beat between them",round((b[1][0]-a[1][0])/60,3),"; height along/between links",round(b[1][1]/b[2][1],3))
print("speed x 120 =",round(120*sqrt(3/7),1),"; spread by damping, sqrt(2*0.378*120) =",round(sqrt(2*.378*120),1))
