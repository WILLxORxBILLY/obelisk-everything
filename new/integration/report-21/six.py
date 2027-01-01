"""Six involutive charts yield all fifteen pair-membership columns."""
from experiment import *
def run():
    H=[36,67,96,99,100];h=lambda x,y:gram(B[8],x,y)
    W=sorted(set(H)|{x^y for x,y in it.combinations(H,2)})
    assert len(W)==15 and Xor(H)==0 and all(h(x,y)for x,y in it.combinations(H,2))
    charts=[H]+[[i]+[j^i for j in H if j!=i]for i in H]
    assert all(all(h(i,j)for i,j in it.combinations(C,2))for C in charts)
    def Q(t):return sum(dot(v,t&((1<<i)-1))for i,v in enumerate(B[8])if t>>i&1)%2
    rows=[]
    for C in charts:
        Z=[z for z in range(256)if all(Q(t)==dot(z,t)for t in C)]
        R={tuple(Q(t)^dot(z,t)for t in W)for z in Z}
        assert len(Z)==16 and len(R)==1
        row=R.pop();assert {t for t,v in zip(W,row)if not v}==set(C)
        rows.append(row)
    tests={tuple(j for j,r in enumerate(rows) if not r[i]):t for i,t in enumerate(W)}
    assert sorted(tests)==list(it.combinations(range(6),2))
    def best(w):
        A=Counter(tuple(r[i] for i in w)for r in rows)
        return max(A.values())
    fixed=[]
    for k in range(5):
        d,t=min((best(w),w)for w in it.combinations(range(15),k))
        assert d==[6,4,2,2,1][k]
        fixed.append(dict(d=d,grades=[W[j]for j in t],effect=7*d+6,order=7*d+12))
    def depth(items,k):
        if not k or len(items)==1:return len(items)
        return min(max(depth(items&set(t),k-1),depth(items-set(t),k-1)) for t in tests if items&set(t) and items-set(t))
    adaptive=[depth(set(range(6)),k)for k in range(5)]
    assert adaptive==[6,4,2,1,1]
    # Fixed paid block gated only by success. The actual fibre index is used at load.
    for row in fixed:
        slots=Counter()
        L=[tuple(r[W.index(g)]for g in row['grades'])for r in rows]
        table={}
        for x,l in enumerate(L):
            i=slots[l];slots[l]+=1;table[l,i]=x
        assert len(table)==6 and max(slots.values())==row['d']
    save('six',dict(charts=charts,W=W,rows=rows,tests=[[t,*p] for p,t in sorted(tests.items())],fixed=fixed,adaptive=adaptive))
    print('PASS · K6 signature',fixed,adaptive)
if __name__=='__main__':run()
