import sys
from chk_base import run
n=int(sys.argv[1]); R=int(sys.argv[2]); dt=float(sys.argv[3])
N,out,md=run(n,'file',R,dt,'count',times=(0.25,1))
for t,tot,ct,G,Mc,F,last in out: print(n,R,dt,t,f"core {ct:.6f} crossed {1-ct:.6f} G {G:.6f} Mc {Mc:.6f} F {F:.6f}")
