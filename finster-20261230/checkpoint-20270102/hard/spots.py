import subprocess,numpy as np,sys,os
r=np.random.default_rng(1); n=int(sys.argv[1]); h=float(sys.argv[2]); W=(.75,.8125)
P=[]
while len(P)<n:
    w1,w2=r.uniform(*W,2); m1,m2=.03125*r.random(2)**3; d1,d2=r.uniform(-.0625,0,2); x=[w1,m1,d1,w2,m2,d2]; s=np.sqrt((1+w1*w1)*(1+w2*w2)); S=s-.12*r.random()**2
    P.append(x+[S,h])
env=dict(os.environ,DEP='26',OMP_NUM_THREADS='1'); o=subprocess.run(['./dbg3','k.txt','N'],input='\n'.join(' '.join('%.12g'%v for v in p) for p in P),capture_output=True,text=True,env=env).stdout.strip().split('\n'); a=np.array([int(l.split()[0]) for l in o])
print('h',h,'accepted',a.sum(),'of',n)
for p,k in zip(P,a):
    if not k: print('  refused',' '.join('%.5f'%v for v in p[:7]),'Smax-S %.4f'%(np.sqrt((1+p[0]**2)*(1+p[3]**2))-p[6]))
