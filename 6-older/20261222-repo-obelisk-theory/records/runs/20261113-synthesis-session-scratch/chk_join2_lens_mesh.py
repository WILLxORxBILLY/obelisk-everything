import sys, time
from chk_join2_lens_model import Model
from chk_join2_lens_fold import fold
import chk_join2_lens_fold as F
def mk(n, ver, share='file', Rmax=6):
    rs = 1.0 if ver=='a' else n*n/36
    return Model(n, Rmax=Rmax, share=share, tau=36/n**2, kappa=1.0, lam=27/n**2, mu=4/n**2, alpha=6/n, rs=rs)
ver=sys.argv[1]; share=sys.argv[2]; ns=[int(x) for x in sys.argv[3].split(',')]
Rmax=float(sys.argv[4]) if len(sys.argv)>4 else 6
for n in ns:
    t=time.time()
    m=mk(n,ver,share,Rmax)
    g0 = {'a':{4:10,6:12,8:18,12:30}, 'b':{4:12,6:12,8:12,12:12}}[ver].get(n,15)
    g,c,h=fold(m,g0)
    print(ver,share,'n',n,'Rmax',Rmax,'least gain %.5f'%g,'Ucore %.4f'%c,'time',round(time.time()-t,1),flush=True)
