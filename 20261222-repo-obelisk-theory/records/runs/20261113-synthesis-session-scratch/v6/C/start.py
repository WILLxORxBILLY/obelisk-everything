import sys; sys.path.insert(0,'.')
from dyn import *
n=int(sys.argv[1]); dm=float(sys.argv[2]); T=float(sys.argv[3]); mod=Model(n,6); mf='model_n%d.txt'%n; export(mod,mf)
litUc=2.775
def outcome(E0):
    tr=run(mf,[E0*mod.a[x] if mod.places[x][0]<n else 0.0 for x in range(mod.N)],[0.0]*n,12,T,dm,T/10,'st%d'%n)
    Uc=tr[-1][2]
    return ('lit' if Uc>0.5*litUc else 'silent' if Uc<1e-6 else 'undecided'), Uc, tr
for E0 in [0.1,0.3,1,3,10,30]:
    o,Uc,tr=outcome(E0); print(E0,o,Uc)
