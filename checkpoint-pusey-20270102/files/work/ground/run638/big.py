import sys,time; sys.path.insert(0,'.'); sys.dont_write_bytecode=True
from WallScan import cut,TOP
for n,b in ((16,2),(16,4),(16,6)):
    t=time.time(); d,_,m=cut(n,b); g=b**3*(TOP-.9354); print(n,b,'in all',round(d,2),'scar per row',round((g-d)/m,3),round(time.time()-t,1),'s',flush=True)
