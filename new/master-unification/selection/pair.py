"""Find two different reflection words with literally equal 16 by 16 gates."""
import numpy as np,json,sys
from pathlib import Path
from itertools import combinations
from collections import Counter
assert __debug__
dst=Path(sys.argv[1])
def fixture(k):
    o=json.loads((dst/('stock'+k+'.json')).read_text())
    B=np.array(o['rows'],dtype=np.int64)
    bits=((np.arange(256)[:,None]>>np.arange(8))&1)
    B=bits@B%2
    assert np.array_equal(B.T,B)
    plan=json.loads(Path('../reference/data/plan.json').read_text())
    axes=[96,99]+[u['EU'.index(k)] for u in plan['basis'][:6]]
    J=[I]
    for j in range(8):
        x=1<<j
        a,z=[sum(B[x,axes[i+h]]<<(i//2) for i in range(0,8,2)) for h in (1,0)]
        Y=I*0
        for i in range(16):Y[i^a,i]=(-1)**((int(i&z)).bit_count())
        J+=[m@Y for m in J]
    assert all(np.array_equal(Y.T,(-1 if i in o['charged'] else 1)*Y) for i,Y in enumerate(J))
    return B,np.stack(J),o
I=np.eye(16,dtype=np.int64)
B,J,E=fixture('E')
C,K,U=fixture('U')
def gate(w,j=J):
    P=I
    for x in w:P=(I+j[x])@P
    return P
def extend(w,stock):
    if len(w)==8:
        yield w
    elif len(w)+len(stock)>=8:
        for i,x in enumerate(stock):
            if len(w)+len(stock)-i<8:break
            yield from extend(w+(x,),[y for y in stock[i+1:] if not B[x,y]])
def candidate():
    census=Counter();found=[]
    for w in extend((),E['charged']):
        census['frames']+=1
        if set(w)<=set(E['common']):census['common']+=1
        else:continue
        if C[np.ix_(w,w)].any():continue
        census['both']+=1
        n=0
        for a in combinations(w,4):
            if a[0]!=w[0]:continue
            b=tuple(x for x in w if x not in a)
            if not np.array_equal(gate(a),gate(b)):continue
            census['E']+=1
            if not np.array_equal(gate(a,K),gate(b,K)):continue
            n+=1
            found.append([a,b]);census['EU']+=1
        census['n'+str(n)]+=1
    print('Eight-frame census',dict(census))
    assert len(found)==921
    return found
if __name__=='__main__':candidate()
