import subprocess,numpy as np,sys
def P(rows): return np.array(subprocess.run(['./bulk5','k.txt','P'],input='\n'.join(' '.join('%.17g'%x for x in v) for v in rows),capture_output=True,text=True).stdout.split(),float)
x=[0.8918,1e-5,0.11725,0.8919,1e-5,0.11725]; h=float(sys.argv[2]); EB=int(sys.argv[1]); x=[float(v) for v in sys.argv[3].split(',')] if len(sys.argv)>3 else x
for S in (1.695,1.7002,1.705):
    for a,b in ((.0441,.0444),(.0447,.0450)):
        best=(-9,0,0); M=np.r_[0,np.geomspace(.3,60,40)]; Q=np.linspace(0,2.2,45)
        for it in range(3):
            g=[(m,q) for m in M for q in Q]; f=np.full(len(g),9.)
            for tau in (.998,1.):
                for km in ((0,1) if tau<1 else (0,)):
                    o=P([x+[S,h,tau,m,0.,a,b,km,q,EB] for m,q in g]); f=np.minimum(f,np.where(o>700,9,np.where(o<-700,-9,o)))
            k=int(f.argmax()); 
            if f[k]>best[0]: best=(f[k],)+g[k]
            m0,q0=g[k]; dm=.25/4**it; M=np.linspace(max(0,m0*(1-dm)),m0*(1+dm)+1e-3,21); dq=.06/4**it; Q=np.linspace(max(0,q0-dq),q0+dq,21)
        print('S %.4f slice %.4f-%.4f trace .998-1 : best over multipliers %.6f at mu %.3f mq %.4f'%(S,a,b,*best))
