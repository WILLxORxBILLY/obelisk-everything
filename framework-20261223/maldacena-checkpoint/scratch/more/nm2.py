from nm import world
import time
for q,ns in ((4,(3,4,5,6,7)),(5,(3,4,5,6,7))):
    for n in ns: t=time.time(); m=world(n,q,need=(1,),start=False,uneven=True); print(q-1,"ways allowed, no start pair,",n,"things, somewhere not the same both ways:", "none" if m is None else m,round(time.time()-t,1),flush=True)
