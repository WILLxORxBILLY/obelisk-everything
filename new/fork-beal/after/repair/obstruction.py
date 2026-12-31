"""Exact small tests for Report 12. A trace is a partial assignment of bits."""
from itertools import combinations,product
from pathlib import Path
from collections import Counter
import json,sys
here=Path(__file__).resolve().parent
def traces(pos):
    return [(1<<i,1<<i) for i in pos]
def disag(tr,y):
    return {(v^y)&mask for mask,v in tr}
def pack(T):
    if 0 in T:return None
    seen={0:0}
    for t in T:
        for s,c in list(seen.items()):
            if not s&t:
                seen[t|s]=max(seen.get(t|s,0),c+1)
    return max(seen.values())
def blocker(T,n):
    if 0 in T:return None
    return min((x.bit_count(),x) for x in range(1<<n) if all(x&t for t in T))
def menu(T,U,y,n,W):
    seen=[disag(V,y) for V in [T,U]]
    p=[pack(s) for s in seen]
    c=[blocker(s,n) for s in seen]
    allowed=[i for i in range(2) if p[i] is None or
             (c[1-i] is not None and c[1-i][0]<=W*p[i])]
    return dict(y=y,p=p,C=[None if j is None else j[0] for j in c],allowed=allowed)
def failure():
    T=traces([3])
    U=[(s,s) for s in [3,6,5]]
    rows=[menu(T,U,i,4,16) for i in range(16)]
    assert rows[0]['p']==[1,1] and rows[4]['p']==[1,2]
    assert (3&4)==0 and all(0 in rows[i]['allowed'] for i in range(16) if not (i&3))
    return rows

def chain(W,d):
    N=(1+W)**d
    rows=[]
    records=[]
    for j in range(d):
        a=(1+W)**j
        b=a*(1+W)
        rows.append([a,b-a,b])
    for x in range(1<<N):
        # Fixed y-values. A child can predict zero exactly under its tested menu.
        answers=[]
        for a,t,b in rows:
            T=traces(range(a))
            U=traces(range(a,b))
            A=menu(T,U,x,N,W)
            z=any(x&(1<<i) for i in range(a))
            o=any(x&(1<<i) for i in range(a,b))
            assert (0 in A['allowed'])==(z or not o)
            answers.append(A['allowed'])
        valid=x%2==0 and all(0 in m for m in answers)
        assert valid==(x==0)
        records.append(dict(table=format(x,'0%db'%N)[::-1],answers=answers,match=valid))
    return dict(W=W,h=d,N=N,rows=rows,records=records)
def allBlank(W=16):
    # All subsets of the three singletons and three positive pairs.
    n=3
    atoms=[(i,i) for i in range(1,7)]
    groups=[[a for i,a in enumerate(atoms) if x>>i&1] for x in range(64)]
    tally=Counter()
    for t,u in product(groups,repeat=2):
        for y in range(1<<n):
            a=menu(t,u,y,n,W)
            allowed=a['allowed']
            assert allowed
            actual=[i for i,p in enumerate(a['p']) if p is None]
            if actual:assert actual==allowed
            tally[len(actual),len(allowed)]+=1
    return [[i,j,c] for (i,j),c in sorted(tally.items())]
def checks():
    # Literal maximum-packing policy: known 2 sites prove one more, and so on.
    seen=Counter()
    for x in range(256):
        for i in range(3):
            for z in (0,1):
                sites=[(i+j)%8 for j in range(8)]
                if any((x>>s)&1!=z for s in sites[:2]):continue
                size=2
                while size<8:
                    t=min(size-1,8-size)
                    A=menu(traces(sites[:size]),traces(sites[size:size+t]),x^(255*z),8,16)
                    assert A['p'][0]==size
                    if A['p'][1] is None:break
                    assert A['p'][1]==t and t<size
                    size+=t
                assert (size==8)==(x==255*z)
                seen[size]+=1
    return sorted(seen.items())
def main():
    d=dict(flaw=failure(),chains=[chain(1,3),chain(2,2),chain(3,1)],menus=allBlank(),strict=checks())
    print('3-bit tables: live bits, permitted replies, count',d['menus'])
    print('Previously blocked but changed packing',d['flaw'][0],d['flaw'][4])
    for c in d['chains']:
        print('W h N tables matches',c['W'],c['h'],c['N'],len(c['records']),sum(r['match'] for r in c['records']))
    print('Strict menu homogeneous region tests, final length histogram',d['strict'])
    scale=[]
    for h in [4,8,12,16,24,32,48,64]:
        n=1<<h
        w=n**2
        k=1<<(h//2)
        D=1+w+w**4
        base=8*w*(w+2*w*(w+1)**2+w*w+1)
        # Compute largest H with base*D^H < 2^k without constructing 2^(2^32).
        # Bracket by integral powers of two on both sides.
        lo=max(-1,(k-base.bit_length())//D.bit_length())
        hi=max(-1,(k-base.bit_length())//(D.bit_length()-1))
        if k<=65536:
            assert (lo<0 or base*D**lo<1<<k) and base*D**(hi+1)>=1<<k
        scale.append(dict(logn=h,k=k,lo=lo,hi=hi))
    d['scale']=scale
    raw=json.dumps(d,separators=(',',':'))+'\n'
    p=here/'obstruction.json'
    if '--write' in sys.argv:p.write_text(raw)
    assert p.read_text()==raw
    print('PASS',len(raw),'bytes')
if __name__=='__main__':main()
