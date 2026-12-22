import sys; sys.path.insert(0,'.')
from dyn import *
n=int(sys.argv[1]); dm=float(sys.argv[2]); T=float(sys.argv[3]); mod=Model(n,float(sys.argv[4]) if len(sys.argv)>4 else 6); mf='model_n%d_%s.txt'%(n,sys.argv[2]); export(mod,mf)
def outcome(E0):
    tr=run(mf,[E0*mod.a[x] if mod.places[x][0]<n else 0.0 for x in range(mod.N)],[0.0]*n,12,T,dm,T/10,'b%d_%s'%(n,sys.argv[2]))
    Uc=tr[-1][2]
    return 1 if Uc>1.0 else 0 if Uc<1e-5 else None, Uc
lo,hi=0.1,0.3
while hi/lo>1.0005:
    m=(lo*hi)**.5; o,Uc=outcome(m)
    if o is None: print('undecided',m,Uc); break
    if o: hi=m
    else: lo=m
print('n',n,'dm',dm,'T',T,'least start in',lo,hi, 'U0core', sum(mod.a[x] for x in mod.core)*hi)
