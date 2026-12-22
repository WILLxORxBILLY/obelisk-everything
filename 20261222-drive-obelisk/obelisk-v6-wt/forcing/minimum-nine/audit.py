"""Exhaust all regular comparison graphs with one normalized live triple, up to nine."""
from itertools import combinations,product

def edge(r,i,j):
    r[i]|=1<<j
    r[j]|=1<<i

def live(r,i,j):
    return (r[i]>>j)&1

def witnesses(r):
    return [xyz for xyz in combinations(range(len(r)),3)
            for i,j,k in [xyz] if live(r,i,j) and r[i]^r[j]==r[k]]

def connected(r):
    s=1
    for _ in r:
        for i,x in enumerate(r):
            if s>>i&1:s|=x
    return s==(1<<len(r))-1

def tests(r):
    return (connected(r), len(set(r))==len(r),len({bin(i).count('1') for i in r})==1,
            len(set().union(*witnesses(r)))==len(r))

def complement_walk(r):
    cur,prev=0,None
    path=[]
    while cur not in path:
        path.append(cur)
        options=[j for j in range(len(r)) if j!=cur and not live(r,cur,j)]
        assert len(options)==2
        prev,cur=cur,next(j for j in options if j!=prev)
    assert cur==0 and len(path)==len(r)
    return path

def normalized(n,d):
    # Every column restricted to the first triple has even parity.
    # Each of 011,101,110 occurs d/2 times including its original.
    r=[0]*n
    for i,j in combinations(range(3),2):edge(r,i,j)
    for k in range(3*(d//2-1)):
        for j in range(3):
            if k%3!=j:edge(r,3+k,j)
    pairs=list(combinations(range(3,n),2))
    for mask in range(1<<len(pairs)):
        s=r.copy()
        for bit,(i,j) in enumerate(pairs):
            if mask>>bit&1:edge(s,i,j)
        yield s

def minimum():
    print("n d completions regular connected separated covered")
    total=0
    for n in range(4,10):
        for d in range(2,2*n//3+1,2):
            counts=[0]*5
            for r in normalized(n,d):
                total+=1
                counts[0]+=1
                if any(bin(i).count('1')!=d for i in r):continue
                counts[1]+=1
                if not connected(r):continue
                counts[2]+=1
                if len(set(r))!=n:continue
                counts[3]+=1
                if not tests(r)[3]:continue
                counts[4]+=1
                assert (n,d)==(9,6)
                path=complement_walk(r)
                profiles={0}
                for row in r:
                    profiles |= {x^row for x in profiles}
                assert len(profiles)==64
                assert len(set(r))==len(r)
                for x in profiles-{0}:
                    bits=tuple((x>>i)&1 for i in path)
                    assert all(bits[m:]+bits[:m]!=bits for m in range(1,9))
                    # Ordered along the cycle, rows A,B,C are every third entry.
                    a,b,c,d0,e,f,g,h,i=bits
                    assert (g,h,i)==(a^d0,b^e,c^f)
                    # Traverse the cycle as A0 B0 C0 A2 B2 C2 A1 B1 C1.
                    u,v,w,x0,y,z=a,b,c,g,h,i
                    rotated=bits[-1:]+bits[:-1]
                    assert rotated[:3]+rotated[6:]==(z,u,v,w^z,x0,y)
                assert {frozenset(t) for t in witnesses(r)}=={frozenset(path[i::3]) for i in range(3)}
            print(n,d,*counts)
            assert counts[-1]==(8 if (n,d)==(9,6) else 0)
    print('Normalized completions checked',total)

def graph(n,links):
    r=[0]*n
    for a,b in links:edge(r,a,b)
    return r

def examples():
    tri=list(combinations(range(3),2))
    dis=tri+[(x+3,y+3) for x,y in tri]
    same=graph(6,[(i,j) for i,j in combinations(range(6),2) if i%3!=j%3])
    missing=graph(8,tri+[(i,j) for i in range(3) for j in range(3,6) if i!=j-3]
                  +[(i,j) for i in (6,7) for j in range(3,6)]+[(6,7)])
    for i,r in enumerate([graph(6,dis),same,graph(6,dis+list(product((1,2),(3,4)))),missing]):
        assert tests(r)==tuple(k!=i for k in range(4)),tests(r)
    larger=graph(12,[(i,j) for i,j in combinations(range(12),2)
                     if i%3!=j%3 and (i//3-j//3)%4!=2])
    assert all(tests(larger))
    print('Four deletion examples and order 12 passed.')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    examples()
    minimum()
