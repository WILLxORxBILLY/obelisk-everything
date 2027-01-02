import sys; sys.path.insert(0,'.')
from drive import *
law, es, qs = sys.argv[1], sys.argv[2], float(sys.argv[3])
ell=float(sys.argv[4]) if len(sys.argv)>4 else 0.2
kap=float(sys.argv[5]) if len(sys.argv)>5 else 1
for g in [0.5,1,1.5,2,2.5,3,3.5,4,5,6,8,10,15,20]:
    d=run(law,g,es=es,qs=qs,ell=ell,kap=kap)
    print(law,es,qs,g,d['status'],round(d['t'],1),d['outside_total'],d['inside_total'],flush=True)
