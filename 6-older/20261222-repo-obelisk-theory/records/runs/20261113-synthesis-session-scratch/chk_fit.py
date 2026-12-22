import math
def loc(ns,cs,lab):
    print(lab)
    for k in range(len(ns)-1):
        p=-math.log(cs[k+1]/cs[k])/math.log(ns[k+1]/ns[k])
        print("  n %d->%d local exponent %.3f  d(1/c) per doubling %.3f"%(ns[k],ns[k+1],p,1/cs[k+1]-1/cs[k]))
nl=[8,16,32,64,128,256]
loc(nl,[0.13897,0.11021,0.08858,0.072962,0.061553,0.053012],"line links b1")
loc(nl,[0.014722,0.0073604,0.0036802,0.0018401,0.00092004,0.00046002],"line links b2")
loc(nl,[0.018568,0.0094492,0.0047608,0.0023888,0.0011964,0.00059],"line places b2 (256 from report)")
loc(nl,[0.22246,0.22164,0.22051,0.21948,0.21868,0.21807],"line places b1")
nf=[4,8,16,32]
loc(nf,[0.2506,0.20265,0.16149,0.13043],"full links b1")
loc(nf,[0.044614,0.022116,0.011039,0.0055188],"full links b2")
loc(nf,[0.050689,0.026753,0.013845,0.0070527],"full places b2")
loc(nf,[0.29398,0.28875,0.28597,0.28364],"full places b1")
loc([8,16,32,64,128],[0.21844,0.17611,0.1453,0.1227,0.10574],"line links b1 T=.5")
loc([8,16,32,64,128],[0.14456,0.11717,0.095402,0.078899,0.066463],"line links b1 arith")
# fit c = A/(ln n + B) to last 3 line points, and c=A n^-p
ns=nl[-3:];cs=[0.072962,0.061553,0.053012]
# 1/c = (ln n + B)/A linear
x=[math.log(n) for n in ns];y=[1/c for c in cs]
s=(y[2]-y[0])/(x[2]-x[0]); B=y[0]/s-x[0]; print("1/c vs ln n slope",s,"A",1/s,"B",B, "pred n=128", 1/(s*(x[1]+B)), "obs",cs[1])
# extrapolate places b1 limit by geometric tail
for lab,v in [("line",[0.22164,0.22051,0.21948,0.21868,0.21807]),("full",[0.28875,0.28597,0.28364,0.2817])]:
    d=[v[k]-v[k+1] for k in range(len(v)-1)]; r=d[-1]/d[-2]; print(lab,"diffs",d,"ratio",r,"limit",v[-1]-d[-1]*r/(1-r))
