from probe import Bf, closure
import itertools
for m in (2,3,4):
    B=Bf(m); a=[1<<(2*i) for i in range(m)]; b=[1<<(2*i+1) for i in range(m)]; P=[v for i in range(m) for v in (a[i],b[i])]
    full=(1<<(2*m))-1
    W0=closure(P,B); Wc=closure(P+[a[i]^a[i+1] for i in range(m-1)],B)
    fewer=min((k for k in range(m) for cs in itertools.combinations([a[i]^a[j] for i in range(m) for j in range(i+1,m)],k) if len(closure(P+list(cs),B))==full),default=None)
    print(f"m={m}: pairs alone make {len(W0)} things (3m = {3*m}); with the {m-1} links a_i + a_(i+1): {len(Wc)} things of {full}; least number of links a_i + a_j that make all: {fewer}")
