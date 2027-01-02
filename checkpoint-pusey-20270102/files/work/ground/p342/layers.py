import sys, math; sys.dont_write_bytecode=True; G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'; sys.path.insert(0,G+'p342'); sys.path.insert(0,G+'p330')
import numpy as np, LineScan as Q, BehindScan as H
src=open(G+'p330/law.py').read(); a="        out.append((n,tot/math.log(10),m[1]))\n"; assert src.count(a)==1
exec(src[:src.index("if __name__")].replace(a,"        ys=sorted((y for y,_ in N),reverse=True); out.append((n,tot/math.log(10),m[1],math.exp(ys[1]-tot) if len(ys)>1 else 0.))\n"))
for s in Q.STARTS[1:]:
    nm,o=rings(s,range(12,201)); big=[(n,round(x,3),round(10**t,1)) for n,t,_,x in o if x>.01]; print(nm,'; depths 12 to 200 where a second layer gives more than 1 in 100 of the rings:',len(big),'of',len(o),big)
