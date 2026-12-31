"""Checks of direction versus exactness. Python integers only."""
from verify import trace, effect, col
from itertools import product

def plane(word,sign=1):
    # A link is evaluated in Z[i] represented by its real and imaginary parts.
    h = [(0,0),(0,1),(0,1)]
    x = 1
    for a in word:
        assert x!=a
        x ^= a
        u,v = h[a-1]
        h = [(r-sign*v,s+sign*u) if j!=a else (r,s)
             for j,(r,s) in enumerate(h,1)]
    return tuple(h)

def partial2(w):
    ok = []
    for x in (1,2,3):
        y = x
        for a in w:
            if a==y:
                break
            y ^= a
        else:
            ok.append((x,y))
    return ok

def degree(w):
    # Evaluate the plane from c with starting h/p=(1,1,0).
    # Factor m and the common sign into the polynomial variable z.
    h = [[1],[1],[0]]
    for i in w:
        d = h[i].copy()
        for j in range(3):
            if j!=i:
                h[j] += [0]*max(0,len(d)+1-len(h[j]))
                for k,b in enumerate(d): h[j][k+1]+=b
    return h

def polycheck():
    u,v = [0],[1]
    for j in range(1,10):
        h,g = degree(u),degree(v)
        assert h!=g and u!=v
        least = min(k for a,b in zip(h,g) for k in range(max(len(a),len(b)))
                    if (a+[0]*len(b))[k]!=(b+[0]*len(a))[k])
        assert least>=j
        print('depth',j,'blocks',len(u),'first difference in h/p',least)
        u,v = u+v,v+u

def quotient(w,sign):
    # Z[t]/(t^5 + t^3), direct reduction by the monic relation
    p = (0,1,0,0,0)
    h = [(0,)*5,p,p]
    x = 1
    for a in w:
        assert x!=a
        x ^= a
        f = h[a-1]
        inc = (0,f[0],f[1],f[2]-f[4],f[3])
        h = [tuple(i+sign*j for i,j in zip(col,inc)) if k!=a else col
             for k,col in enumerate(h,1)]
    return tuple(h)

def audit():
    w,v = (2,1,1,2),(3,1,1,3)
    for sign in (1,-1):
        assert plane(w,sign)==plane(v,sign)==((0,0),(0,-1),(0,-1))
        assert plane(w*2,sign)==plane((),sign)
    assert partial2(w)==partial2(v)==[(1,1)]
    for n in range(1,4):
        keys = set()
        for path in product((1,2,3),repeat=n):
            e = partial2(path)
            if not any(x==1 for x,y in e): continue
            key = (tuple(e),plane(path),plane(path,-1))
            assert key not in keys
            keys.add(key)
        assert len(keys)==2**n
    print('Z[i] plane: no shorter same-start collision, 2112 = 3113 in both directions')
    a,b = (2,1,3)*2,(3,1,2)*2
    assert partial2(a)==partial2(b)==[(1,1)]
    assert quotient(a,1)==quotient(b,1)==((0,0,4,0,4),(0,1,2,1,3),(0,1,2,1,3))
    assert quotient(a,-1)==quotient(b,-1)==((0,0,-4,0,-4),(0,1,-2,1,-3),(0,1,-2,1,-3))
    f,g,_ = degree([0,2,1]*2)
    assert [i-j for i,j in zip(f,g+[0])]==[0,0,2,4,3,4,1]
    assert partial2(w+v)==partial2(v+w)==[(1,1)]
    assert quotient(w+v,1)!=quotient(w+v,-1)
    for sign in (1,-1):
        assert quotient(w+v,sign)==quotient(v+w,sign)
    print('Z[t]/(t^5+t^3): 21123113 = 31132112 with a visible arrow')
    for n in range(1,9):
        keys = {}
        for path in product((1,2,3),repeat=n):
            e = partial2(path)
            if not any(x==1 for x,y in e): continue
            key = (tuple(e),quotient(path,1),quotient(path,-1))
            assert key[1]!=key[2]
            keys.setdefault(key,[]).append(path)
        print('degree-five plane',n,len(keys),'distinct of',2**n)
        if n==6: print("first tied words",[z for z in keys.values() if len(z)>1])
    w,v = (1,1,4,4),(4,4,1,1)
    assert effect(w)==effect(v) and (10,10) in effect(w)
    assert trace(4,10,w,3,0)==trace(4,10,v,3,0)
    def mod(z):
        return tuple(tuple(x%4 for x in r) for r in z)
    assert mod(trace(4,10,w,3))==mod(trace(4,10,v,3))
    print('Product ring: 1144 = 4411 from 10, complete action',effect(w))
    # Verify every path from 1 through depth five in the first component.
    seen = 0
    def walk(x,h,g,n):
        nonlocal seen
        if n==0: return
        for a in range(1,16):
            if not (h[a-1]&1): continue
            from pairs import B
            r = [3*B(a,i) for i in range(1,16)]
            hn = [t+h[a-1]*k for t,k in zip(h,r)]
            gn = [t-g[a-1]*k for t,k in zip(g,r)]
            assert hn!=gn and all(t>=abs(u) for t,u in zip(hn,gn))
            assert all(t-u>=v-w for t,u,v,w in zip(hn,gn,h,g))
            assert B(a,x)
            seen += 1
            walk(x^a,hn,gn,n-1)
    c = col(trace(4,1,(),3,0))
    walk(1,c,c,5)
    print('rank-four forward asymmetry tests',seen)
if __name__=='__main__':
    audit()
    polycheck()
