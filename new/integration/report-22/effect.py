"""Lift the moving-grade map, independently of any sign implementation."""
from gate import *
def test():
    rows=[]
    for h in W:
        pair=[]
        for e in (0,1):
            w=h['w'];a=w[:4]+'E'*e+w[4:]
            g=h['effects'][e];t=g['permutation']
            i,j=ord(t[0])-65,t.index('*')-1
            assert (i<0)==(j<0)
            maps=set()
            for z in Z0:
                columns=[]
                for y in [1<<b for b in range(8)]+[64]:
                    v=y
                    for b in numbers(a):v=T(H[b]^z,v)
                    d=B(y,z)
                    assert v==effect(a,y)^((H[j]*d)^((B(y,H[i])^d)*z) if i>=0 else 0)
                    if y==64:assert B(64,v)==h['p']^e
                    columns.append(v)
                maps.add(tuple(columns))
            assert len(maps)==(8 if i>=0 else 1)
            pair.append(i>=0)
        assert not pair[0] or pair[1]
        rows.append(pair)
    out=[]
    for n in (2,16,44):
        I=[i for i,h in enumerate(W) if h['w'] in ['ABCDDABC','ABCDDCBA']] if n==2 else range(n)
        r=[sum(rows[i][e]for i in I)for e in (0,1)]
        costs=[4*n+12*a+1 for a in r]
        out.append(dict(n=n,movers=r,receipt=costs))
        print(n,'moving hub, exact terminal labels',r,costs)
    for a,z in it.product(L,Z0):
        v=layout(a,z);u,t,b,c=read(v,z)
        tag=u^B(96^z,v[1])^1
        assert tag==(a['tag']=='E')
        R=[u,t,b if tag else c]
        # Invert using tag, reconstruct z, then remove tag by a separating query.
        alts=[l for l in L if l['tag']==a['tag']]
        def source(z):
            s=read(layout(alts[0],z),z)
            return list(s[:2])+[s[2 if tag else 3]]
        assert [h for h in Z0 if source(h)==R]==[z]
        x=next(x for x in H if B(x^z,2)^B(x^z,13))
        assert tag==(B(x^z,v[1])^B(x^z,13))
    save('effect',dict(movers=rows,costs=out))
if __name__=='__main__':test()
