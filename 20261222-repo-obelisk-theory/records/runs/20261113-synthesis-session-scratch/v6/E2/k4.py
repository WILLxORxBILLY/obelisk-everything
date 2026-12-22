import sys, time
from rest import Rest
join=int(sys.argv[1]); g=12.0
for n in [int(v) for v in sys.argv[2].split(",")]:
    t=time.time(); R=Rest(n,join); pts=R.branch(40.0 if join==1 else 120.0); st=R.at_gain(pts,g)
    x=st['mid']; u,arr,r,q,dz=R.state(x,g); L=R.L
    # band densities in core by radius band, at y = (i+.5)/n
    dens=[sum(u[t] for t in L.band[i])/sum(L.a[t] for t in L.band[i]) for i in range(n)]
    def at(prof,y): # piecewise-linear interpolation at y over band centres
        ys=[(k+.5)/n for k in range(n)]
        if y<=ys[0]: return prof[0]
        for k in range(n-1):
            if ys[k]<=y<=ys[k+1]: w=(y-ys[k])/(ys[k+1]-ys[k]); return prof[k]*(1-w)+prof[k+1]*w
        return prof[-1]
    Uc=sum(u[t] for t in L.core); near=sum(u[t] for t in L.core if L.places[t][0] < n/6)
    print(f"n={n} U={sum(u):.6g} Uc={Uc:.6g} shareNearA={near/Uc:.4f} r0={r[0]:.4f} r1={r[1]:.4f}",
          "r(y)@.125,.25,.5,.75:", " ".join(f"{at(r,y):.4f}" for y in (.125,.25,.5,.75)),
          "dens@:", " ".join(f"{at(dens,y):.5f}" for y in (.0625,.125,.25,.5,.75)), "arr0*h=", f"{arr[0]/n:.5f}", f"({time.time()-t:.0f}s)", flush=True)
