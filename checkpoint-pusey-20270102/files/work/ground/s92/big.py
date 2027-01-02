import importlib.util,sys,time
sp=importlib.util.spec_from_file_location('tc','/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/tc.py'); t=importlib.util.module_from_spec(sp); sp.loader.exec_module(t)
from collections import Counter
F={'four in a row':([(0,1),(1,2),(2,3)],4),'a star of four':([(0,1),(0,2),(0,3)],4),'a ring of four':([(0,1),(1,2),(2,3),(3,0)],4),'four, each other to all':([(i,j) for i in range(4) for j in range(i)],4),'two pairs that do not meet':([(0,1),(2,3)],4),'five in a row':([(0,1),(1,2),(2,3),(3,4)],5)}
for name in sys.argv[1:]:
    E,n=F[name]; s=time.time(); r=t.run([1<<i for i in range(n)],t.Bn(E,n),True,400)
    if r[0] is None: print(name,'not closed',r[1])
    else: S,M,_,_=r; c=Counter(M[a] for a in S); print(name,'closed:',len(S),'things,',len(c),'meanings, answers for each',sorted(set(c.values())),round(time.time()-s,1),'s',flush=True)
