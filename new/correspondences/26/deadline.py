import sys,pathlib,itertools
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from ranks25 import aff,columns
def candidates(n):
    D=columns(n)
    for W,free in aff(n):
        s=free
        while True:
            v=0
            for w in W:v^=D[s^w]
            if not v:yield tuple(s^w for w in W)
            if not s:break
            s=(s-1)&free
def passes(n,W,r):
    for i in range(2):
        for j in range(2):
            odds=set()
            for w in W:
                for path in range(1<<(n-1)):
                    a=(path<<1)+i+(j<<n)
                    mon=sum(1<<(4*((a>>k&3)+4*(w>>k&1)+8*(r>>k&1)))for k in range(n))
                    if mon in odds:odds.remove(mon)
                    else:odds.add(mon)
            if odds:return False
    return True
if __name__=='__main__':
    for n in [6,7]:
        C=list(candidates(n))
        print(n,len(C))
        valid=set()
        for r in range(2**(n-1)):
            P=[k for k,W in enumerate(C)if passes(n,W,r)]
            if P:valid.add(r);print(format(r,'0%db'%n),P)
        assert valid==({0} if n==6 else {0,1,8,63})
