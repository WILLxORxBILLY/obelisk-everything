import sys; sys.path.insert(0,'.')
from dyn import *
n=int(sys.argv[1]); mod=Model(n,6); mf='model_n%d.txt'%n; export(mod,mf)
# top state: u=gamma a everywhere, stores 1
for dm in [0.2,0.1]:
    tr=run(mf,[12*v for v in mod.a],[1.0]*n,12,30,dm,5,'top%d'%n)
    print(dm,tr)
