import sys, random, math
from rest import Rest
join=int(sys.argv[1]); n=int(sys.argv[2]); g=float(sys.argv[3]); ntr=int(sys.argv[4])
R=Rest(n,join); pts=R.branch(40.0 if join==1 else 120.0); st=R.at_gain(pts,g)
ref={k:R.amp(v) for k,v in st.items()}
print("ref amps", ref)
top=R.top(g); found={}
random.seed(1)
for tr in range(ntr):
    kind=tr%5
    if kind==0: x=[top[k]*10**random.uniform(-6,0.5) for k in range(n)]
    elif kind==1: c=random.randrange(n); x=[top[k]*10**random.uniform(-4,0.3)*(1 if abs(k-c)<=1 else 1e-6) for k in range(n)]
    elif kind==2: m=random.randrange(1,n); x=[top[k]*10**random.uniform(-4,0.3)*(1 if k<m else 1e-5) for k in range(n)]
    elif kind==3: m=random.randrange(1,n); x=[top[k]*10**random.uniform(-4,0.3)*(1 if k>=m else 1e-5) for k in range(n)]
    else: x=[st['mid'][k]*math.exp(random.gauss(0,1.5)) for k in range(n)]
    y,ok=R.newton_gam(x,g,itmax=300)
    if not ok: continue
    R2,_=R.resid(y,g,jac=False)
    if max(abs(r) for r in R2)>1e-9*max(y): continue
    a=R.amp(y); key=f"{a:.6g}"
    found[key]=found.get(key,0)+1
print("rest states found (amp: count):", found)
