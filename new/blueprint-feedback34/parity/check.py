"""Independent unnormalized-game challenge and deterministic native replay."""
from reader import *
from pathlib import Path
from itertools import product
import subprocess as sp,sys,os
here=Path(__file__).resolve().parent

# Enumerate all pivot positions, incl. no fresh pivot. No low-first normalization.
def split(c,p):
    s=1<<p
    u,v=divmod(c,2*s)
    return u*s+min(s,v),u*s+max(0,v-s)

@lru_cache(None)
def game(c,spent,q):
    if (q+1)*c+sum(spent)>1<<q:return False
    if q==0 or max((c,)+spent)<=1:return True
    for p in range(max((c,)+spent).bit_length()+1):
        a,b=split(c,p)
        choices=[set((s,s[::-1])) for s in [split(w,p) for w in spent]]
        for widths in product(*choices):
            left=tuple(sorted(z for z in [b]+[u for u,v in widths] if z))
            right=tuple(sorted(z for z in [a]+[v for u,v in widths] if z))
            if game(a,left,q-1) and game(b,right,q-1):return True
    return False

def main():
    for m in range(11):
        for n in range(1,(1<<m)//(m+1)+3):
            assert game(n,(),m)==fits(n,m)==(plan(n,m)!=None)
    print('Independent all-pivot, all-orientation challenge through m=10',game.cache_info())
    for n in range(1,73):
        m=minimum(n)
        for x,e in product(range(n),range(m+1)):
            w=encode(n,m,x,e)
            assert decode(n,m,w)==(x,e)
    for m in range(65):
        v=capacity(m)
        assert plan(v,m)!=None and plan(v+1,m)==None
        if 21<=m<=25:print('m, fixed affine cap, adaptive affine cap, packing cap',m,1<<(m-(m).bit_length()),v,(1<<m)//(m+1))
    assert capacity(24)==655360
    print('cut 24 at positive and negative control',minimum(655360),minimum(655361))
    n=1848;gap=[]
    for t in range(1,4097):
        m=minimum(n)
        if m!=width(n):gap.append(t)
        if t in (1,2,3,4,10,100,1000,4096):print('round, affine adaptive, fixed affine on same source',t,m,width(n,True))
        n*=m+1
    print('ordinary-rank misses of packing bound through 4096',gap);assert gap==[]
    for n in (620928,655360):
        for x,e in product([0,1,2**19-1,2**19,n-1],range(25)):
            w=encode(n,24,x,e)
            assert decode(n,24,w)==(x,e)
    # deterministic negative control: replay with frozen clean masks
    n=620928;m=24
    a=encode(n,m,0,0)
    pair=next((j,decode(n,m,a^(1<<j))) for j in range(m) if encode(n,m,0,j+1)!=a^(1<<j)
              and safe(n,m,a^(1<<j)))
    print('freeze masks on rank 0, bad position and decoded',pair)
    for cmd,log in [(['lean','Split.lean'],'lean.log'),([sys.executable,'-B','native.py'],'native.log')]:
        output=sp.check_output(cmd,cwd=here)
        assert output==(here/log).read_bytes()
        print('Verified',log)
def safe(n,m,w):
    try:return decode(n,m,w)[0]!=0
    except ValueError:return False
if __name__=='__main__':main()
