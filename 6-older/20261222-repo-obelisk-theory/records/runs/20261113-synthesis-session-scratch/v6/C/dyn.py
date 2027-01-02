import sys, json, subprocess, math
sys.path.insert(0,'.')
from j1 import Model
def export(mod, fn):
    with open(fn,'w') as f:
        f.write('%d %d %d %d %.17g %.17g %.17g %.17g\n'%(mod.N,mod.n,len(mod.core),len(mod.links),mod.tau,mod.kappa,mod.lam,mod.mu))
        f.write(' '.join('%.17g'%v for v in mod.a)+'\n')
        for k in range(mod.n): f.write('%.17g %.17g\n'%(mod.omega[k],mod.reach[k]))
        for x in mod.core:
            l=mod.land[x]
            if len(l)==1: l=l+[(l[0][0],0.0)]
            f.write('%d %d %.17g %d %.17g\n'%(x,l[0][0],l[0][1],l[1][0],l[1][1]))
        for (x,y,r1,r2) in mod.links: f.write('%d %d %.17g %.17g\n'%(x,y,r1,r2))
def run(mfile, u, sg, gam, T, dm=0.2, every=1.0, tag='x'):
    fn='init_%s.txt'%tag
    with open(fn,'w') as f: f.write(' '.join('%.17g'%v for v in u)+'\n'+' '.join('%.17g'%v for v in sg)+'\n')
    out=subprocess.run(['./run',mfile,fn,str(dm),str(T),str(every),str(gam)],capture_output=True,text=True).stdout
    return [list(map(float,l.split())) for l in out.strip().split('\n')]
