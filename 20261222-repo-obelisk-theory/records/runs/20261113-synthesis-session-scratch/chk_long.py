import sys, math
from chk_base import run
n=int(sys.argv[1]); diag=sys.argv[2]; R=int(sys.argv[3])
N,out,md=run(n,diag,R,0.05,'count',times=(10,20,30,60,120,240))
print(n,diag,R,md)
for t,tot,ct,G,Mc,F,last in out:
    print(f"t={t}: core {ct:.6g} 6t*core {6*t*ct:.5f} G {G:.6g} G/sqrt {G/math.sqrt(math.pi*t):.5f} G+.5-sqrt {G+0.5-math.sqrt(math.pi*t):.5f} 6t2F {6*t*t*F:.5f} Mc {Mc:.6f} last {last:.1e}")
