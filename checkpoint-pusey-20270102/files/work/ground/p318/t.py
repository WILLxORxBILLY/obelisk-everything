import sys; sys.dont_write_bytecode=True
import LineScan as Q, BehindScan as H
for a in Q.STARTS[1:]: print(*H.mean_past(a,(5,10,20,50,100,200)))
print(*H.mean_past(Q.STARTS[0],(4,8,16,32,64,96,100,104,128,192,200,256,320,384,400,500)))
o=H.mean_past(Q.STARTS[0],tuple(range(60,2000,3)),False)[1]; print(min(x[1] for x in o),max(x[2] for x in o),[x for x in o if x[2]>1.1][:12],[x for x in o if x[2]>1.1][-6:])
