"""Independent integer histories, exact optima on finite windows and hysteresis controls."""
from pathlib import Path
import sys,math,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
sys.path.insert(0,str(root/'08'))
from signals import step,profile
assert __debug__
def series(n):
    # Full unsorted square evolution, read by sorting both coordinates.
    G=[store(n,w)for w in worlds]
    assert len({(tuple(map(sum,M)),tuple(map(sum,zip(*M))))for M in G})==1
    R=[list(zip(*map(profile,G)))]
    T=2*n*n+n*n//8+2
    for t in range(1,T+1):
        G=[step(M)for M in G]
        vals=list(zip(*map(profile,G)))
        for a,b,c,d in vals:
            if t%2:assert a==c and b==d
            else:assert a==b and c==d
        R.append(vals)
    assert all(sum(map(sum,M))==6*4**T for M in G)
    if n==6:assert [[list(v)for v in Y]for Y in R[:14]]==numerators(n,13)
    frames=[]
    for num in [1,2,4,6,8,12,16,24,32]:
        A=max(1,n*n*num//16)
        L=A+n*n//8+1
        out=[]
        for p in range(2):
            choices=[]
            for k in range(n//2):
                peaks=[]
                for t in range(A,L+1):
                    if t%2!=p:continue
                    a,b=R[t][k][0],R[t][k][2-p]
                    peaks.append((abs(a-b)*4**(L-t),-t))
                g,t=max(peaks)
                t=-t
                den=6*4**t
                a,b=R[t][k][0],R[t][k][2-p]
                gap=g/(6*4**L)
                h=lambda a,b:(gap/(math.sqrt(a/den)+math.sqrt(b/den)))**2
                H=h(a,b)+h(den-a,den-b)if gap else 0
                bits=None if not g else (12*4**L//g).bit_length()
                if g:assert (2**bits)*g>12*4**L>=(2**(bits-1))*g
                choices.append([t,bits,gap,H])
            out.append(choices)
        frames.append(dict(A=A,L=L,curves=out))
    return frames
if __name__=='__main__':
    print(json.dumps({n:series(n) for n in (6,10,11,16,17,24,25)},separators=(',',':')))
