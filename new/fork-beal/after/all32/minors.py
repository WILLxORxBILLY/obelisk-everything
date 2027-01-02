"""Stress the dimension argument on saturated and nonsaturated matrix spaces."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from mixing import *
from math import comb
def co(t):return comb(t,2)
def measure(k,M):
    A=[pack(i for i,x in enumerate(M)if x>>j&1)for j in range(k*k)]
    q=rank(A)
    b=rank(x&y for i,x in enumerate(A) for y in A[i:])
    loss=co(q+1)-co(k)-(k-2)*(q-k)
    assert k<=q and b<=loss
    assert co(q-1)-loss+(q-1)==co(k-1)-1+(k-3)*(q-k)
    return q,b,loss
def test(k,g):
    t=k-1
    while co(t)-co(k-1)<g-1:t+=1
    sets=[list(range(k-1))]+[list(p) for p in combinations(range(t),2)if p[1]>=k-1][:g-1]+[[0],[]]
    r=len(sets)
    U=[1<<i for i in range(r)]+[pack(i for i,S in enumerate(sets)if x in S)for x in range(t)]
    for i,S in enumerate(sets):
        masks=[1<<i]+[(1<<(r+x))|(U[r+x]^(1<<i))for x in S]
        assert all(lin(U,a)==1<<i for a in masks)and sum(masks)==reduce(int.__or__,masks)
    K=[len(S)+1 for S in sets]
    # The two copies of a spoke end at the central and the leaf fold.
    path=lib.route([(0,i+1)for i,n in enumerate(K)for _ in range(n)])
    m,ops,cuts=lib.parse(path)
    rows=lib.exchange(path,[1<<i for i in range(m)],xor)
    C=[pack(j for j,v in enumerate(rows)if v>>i&1) for i in range(m)]
    assert rank(C)==r and len(set(C))==r and [(v>>1)&((1<<r)-1)for v in C]==[1<<i for i,n in enumerate(K)for _ in range(n)]
    return [k,g,r,m,len(path),len(ops),t,co(t)-co(k-1)+1]
def main():
    data=json.loads(Path('witness.json').read_text())
    results=[measure(3,[mat(*g)for g in r['pairs']])for r in data['rows']]
    assert results==[(3,3,3)]*15+[(5,10,10)]
    print('k=3 seed (q, product rank, bound)',results[0],results[-1])
    def matrices(k):
        return [sum(b<<(i*k) for i in bits(a))for a,b in product(range(1,1<<k),repeat=2)]
    full=[]
    for k in range(3,7):
        M=matrices(k)
        full.append(measure(k,M))
        for d in range(0,k*k-k+1):
            idx=[1<<(i*k+i) for i in range(k)]
            extra=[x for x in M if x.bit_count()==1 and x not in idx][:d]
            measure(k,idx+extra)
    print('all nonzero rank-one matrices, k=3..6',full)
    # The same minor-count would fail if applied to arbitrary, non-product matrices.
    diag=[1<<(i*5)for i in range(4)]
    false=diag+[x^y for x,y in combinations(diag,2)]
    try:measure(4,false)
    except AssertionError:print('rank-two reversal detected')
    else:raise AssertionError
    table=[test(k,g)for k in range(3,14)for g in range(1,23)]
    save('sizes.json',table)
    print('star routes with doubles and singles',len(table),'t range',min(x[6]for x in table),max(x[6]for x in table))
if __name__=='__main__':main()
