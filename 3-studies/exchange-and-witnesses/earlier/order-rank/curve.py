"""Every intermediate cell count. Coordinates in the packing of space.py.
Padded dual slots for compact coordinates are excluded from the active basis.
"""
from itertools import combinations,product
from space import bit,ones,xor,dot,rank,mates,perm,pair,apply

def curve(d,k):
    s=d-k
    m=bit(s)
    rem=[b for b in range(m) if b==0 or b&(b-1)]
    bits=[b | (bit(s+rem.index(b)) if b in rem else 0) for b in range(m)]
    dual=[xor(bit(s+i) for i,a in enumerate(rem) if a&b) ^ b if b not in rem
          else bit(s+rem.index(b)) for b in range(m)]
    parts=[(i,s+i) for i in range(k)]+[(i,i+1) for i in range(k,s,2)]
    parts.extend((i,i+1) for i in range(d,m,2))
    W=mates(d,[(i,i+k) for i in range(k)]+[(i,i+1) for i in range(2*k,d,2)])
    vals=[]
    for j in range(m//2+1):
        compact=parts[:len(parts)-j]
        doubled=parts[len(parts)-j:]
        J=mates(m,parts)
        hh=xor(bit(a)+bit(b) for a,b in doubled)
        cc=(bit(m)-1)^hh
        left=xor(bit(a) for a,b in doubled)
        n=2*k+2*m
        valid=list(range(2*k+m))+[2*k+m+r for r in ones(hh)]
        assert len(valid)==m+2*k+2*j
        P=list(range(n))
        for i,t in [(i,k+i) for i in range(k)]+[(a+2*k,b+2*k) for a,b in compact]+[
                (2*k+i,2*k+m+i) for i in ones(hh)]:
            P[i],P[t]=t,i
        def pi(x):
            y=x>>(2*k)
            y ^= perm(y>>m,J)&left
            return x&(bit(2*k)-1) ^ ((y&(m-1))<<k)
        lab=[a^(u<<(2*k)) for u in bits for a in range(1<<k)]
        assert all(pi(z)==x for x,z in enumerate(lab))
        rows=[xor(bit(i) for i in valid if pi(bit(i))&bit(r)) for r in range(d)]
        assert all(pair(rows[i],rows[v],P)==(W[i]==v) for i,v in product(range(d),repeat=2))
        def gate(q,x):
            r,b=divmod(q,m)
            h=dual[b]
            t=x>>(k+r)&1
            return x ^ (dot(h,x>>(2*k))<<r) ^ ((((perm(h&cc,J)) | ((h&hh)<<m))*t)<<(2*k))
        # On this basis each generator is an involution and preserves all comparisons.
        for q in range(m*k):
            r,b=divmod(q,m)
            g=[gate(q,bit(i)) for i in valid]
            for ind,(i,w) in enumerate(zip(valid,g)):
                if bit(i)==w:
                    continue
                assert gate(q,w)==bit(i)
                wp=perm(w,P)
                assert all(dot(wp,v)==(l==P[i]) for l,v in zip(valid,g))
            assert all(gate(q,h)==lab[x^((b==x>>k)<<r)] for x,h in enumerate(lab))
        for a,b in combinations(range(k),2):
            ids=[m*r+c for r in (a,b) for c in range(m)]
            p1,p2=bit(k+a),bit(k+b)
            M=[]
            for g in ids:
                row=0
                for i,h in enumerate(ids):
                    x=gate(g,gate(h,p2)) ^ gate(h,gate(g,p2))
                    y=gate(g,gate(h,gate(g,gate(h,p2)))) ^ p2
                    assert x==y
                    r=pair(p1,x,P)
                    row |= r<<i
                    assert r==((g//m!=h//m) and pair(dual[g%m]&cc,dual[h%m]&cc,J))
                M.append(row)
            assert rank(M)==2*m-4*j
        if d==4:
            print('cells',len(valid)//2,'M rows (least significant bit first)',M)
        vals.append(rank(M))
    print('d=%d k=%d    cells=%d..%d    order ranks'%(d,k,m//2+k,m+k),vals)

if __name__=='__main__':
    for d in (4,6,8):
        for k in range(2,d//2+1):
            curve(d,k)

