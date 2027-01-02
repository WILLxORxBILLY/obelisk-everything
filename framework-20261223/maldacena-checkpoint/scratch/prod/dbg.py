import re
src=open('<scratch>/prod/EveryFrameScan.py').read()
src=src[:src.index("for st, p in (([(1, 1)")].replace("return n, out, low","return n, out, low, k, c, r")
import sys; src=src.replace("range(300)","range(1)")
exec(src)
np.set_printoptions(linewidth=200,suppress=False,precision=3)
n,o,low,k,c,r=runs([(1,200),(2,200),(3,200),(5,1),(8,1)],2,40,1)
print(c); v=k/k.sum(1,keepdims=True)*n
for i in range(40):
    if v[i].min()<.9: print(i,k[i])
i=int(v.min(1).argmin()); print("chances",r[i]/r[i].sum())
