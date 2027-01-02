import sys; sys.dont_write_bytecode=True
import LineScan as Q, BehindScan as H, numpy as np
nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[0]); P,ln=H.depths(start,T); print('things of one depth, share of x, y, x+y times 3:',[np.round(p*3,3).tolist() for p in P[:12]])
ns=(4,6,8,10,12,16,20,24,32,40,48,64,80,96,128,160,192,256,320,384,512,640,800,950); _,o=H.mean_past(Q.STARTS[0],ns); print([(n,a,b) for n,_,a,b in o])
