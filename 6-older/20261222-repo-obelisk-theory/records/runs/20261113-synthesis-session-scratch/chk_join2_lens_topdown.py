import sys
from chk_join2_lens_model import Model
alpha=float(sys.argv[1]); gs=[float(x) for x in sys.argv[2].split(',')]
for g in gs:
    m=Model(6,alpha=alpha); E=m.tau*g/m.mu
    u=[E*x for x in m.a]; sig=[1.0]*6; out=[]
    for t in range(1,41):
        u,sig=m.rk4(u,sig,g,0.05,int(100/0.05))
        out.append(sum(u[q] for q in m.core))
    print('alpha',alpha,'gamma',g,'Ucore at m=500,1000,2000,4000:',['%.5f'%out[k] for k in (4,9,19,39)],flush=True)
