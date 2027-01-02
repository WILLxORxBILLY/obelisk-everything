"""All-incidence tests. Rows are bitsets, bit zero of a full state is the public answer."""
import itertools as it, json
from functools import reduce
from operator import xor

def bits(c,h,t):
    return h*t + 2*c*t + 4*c*h + 8*(1-t)

def inc(i):
    return i&1,i>>1&1,i>>2&1

def native(i,j):
    x=list(inc(i))
    x[j]^=x[(j+1)%3]&x[(j+2)%3]
    return sum(v<<k for k,v in enumerate(x))

def rank(rows):
    pivots={}
    for r in rows:
        while r:
            bit=r.bit_length()
            if bit not in pivots:
                pivots[bit]=r
                break
            r^=pivots[bit]
    return len(pivots)

def monomials(masks,d):
    return [reduce(int.__and__,s) for j in range(1,min(d,len(masks))+1)
            for s in it.combinations(masks,j)]

def spectrum(masks,d):
    r=lambda h:rank(monomials(masks,h))
    return [1,1+r(1),1+r(1)+2*r(2)][d] if d<3 else 1+3*r(d)

def direct(masks,max_depth):
    # Discover the row span by raw truth tables on eight inputs per location.
    # One pair at each location plus a baseline gives the same rank by linearity.
    k=max(masks).bit_length()
    initial=1<<8*k
    for j in range(k):
        initial |= 15<<8*j
    rows=[initial]
    out=[1]
    perm=[[sum((b>>native(i,a)&1)<<i for i in range(8)) for b in range(256)] for a in range(3)]
    for d in range(max_depth):
        add=[]
        for m,t in it.product(masks,perm):
            for r in rows:
                delta=0
                for j in range(k):
                    if m>>j&1:
                        z=r>>(8*j)&255
                        delta |= (z^t[z])<<(8*j)
                if rank(rows+add+[delta])>len(rows)+len(add):add.append(delta)
        rows+=add
        out.append(len(rows))
    assert out==[spectrum(masks,d) for d in range(max_depth+1)]
    return out

def full(r):
    return [sum(1<<(i-1) for i in range(1,2**r) if i>>j&1) for j in range(r)]

def moore(n,masks):
    words=list(it.product(range(8),repeat=n))
    edges=[]
    for m,j in it.product(masks,range(3)):
        edges.append([sum((native(x,j) if m>>k&1 else x)*8**(n-1-k)
                          for k,x in enumerate(w)) for w in words])
    def ids(rows):
        table={}
        return [table.setdefault(x,len(table)) for x in rows]
    c=ids(sum(x<4 for x in w)%2 for w in words)
    count=[len(set(c))]
    while True:
        z=ids((c[i],*(c[e[i]] for e in edges)) for i in range(len(c)))
        if c==z:break
        c=z
        count.append(len(set(c)))
    groups=[[i for i in range(n) if tuple(m>>i&1 for m in masks)==key]
            for key in sorted(set(tuple(m>>i&1 for m in masks) for i in range(n)))]
    u=sum(len(g)==1 for g in groups)
    assert c==ids((sum(x<4 for x in w)%2,*(reduce(xor,(bits(*inc(w[j]))&7 for j in g)) for g in groups))
                  for w in words)
    assert count[-1]==2*5**u*8**(len(groups)-u)-(4**u if u==len(groups) else 0)
    return [n,masks,count]

def apply(s,a):
    return s^([6,5,11][a] if s>>a&1 else 0)

def trace(w):
    # Symbolic grade vectors on an ordered independent triple.
    table=list(range(8))
    g=[(1,2,4)]*8
    rows=[]
    for a in w:
        j='ABD'.index(a)
        if j==2:
            rows.append(sum(int(table[i]<4)<<k for k,i in enumerate([6,5,3])))
        src,dst=[(2,1),(1,2),(0,1)][j]
        for i,x in enumerate(table):
            v=list(g[i])
            if inc(x)[(2,2,0)[j]]:v[dst]^=v[src]
            g[i]=tuple(v)
        table=[native(x,j) for x in table]
        if j==2:
            # Incremental d change on a basis of product coordinates
            rows[-1]^=sum(int(table[i]<4)<<k for k,i in enumerate([6,5,3]))
    return table==list(range(8)),g==[(1,2,4)]*8,rows

def walks():
    report=[]
    for n in range(0,11,2):
        counts=[0]*4
        words=['']
        for _ in range(n):
            words=[w+a for w in words for a in 'ABD']
        for w in words:
            c,g,rows=trace(w)
            counts[0]+=1
            counts[1]+=c
            counts[2]+=c and rank(rows)==3
            counts[3]+=g and rank(rows)==3
        report.append([n,*counts])
    return report

if __name__=='__main__':
    S={bits(*inc(i)) for i in range(8)}
    assert {i^j for i in S for j in S}==set(range(16))
    for i,j in it.product(range(8),range(3)):
        assert apply(bits(*inc(i)),j)==bits(*inc(native(i,j)))
    assert trace('ADBDADBD')[:2]==(True,False)
    assert trace('DADBDDBDAD')[:2]==(True,True)
    assert all(rank(trace(w)[2][:3])==3 for w in ['ADBDADBD','DADBDDBDAD'])
    hist=walks()
    assert next(n for n,_,_,c,g in hist if c)==8
    assert next(n for n,_,_,c,g in hist if g)==10
    print(json.dumps(dict(moore=[moore(n,m) for n,m in [(1,[1]),(2,[3]),(3,[3,6]),(4,[3,12]),(4,[5,6,12])]],
        depth=[direct(full(i),max(i,3)) for i in range(1,6)],irregular=direct([19,30,44,7],5),
        # mask orbit for two restore contracts
        witnesses={w:trace(w) for w in ['ADBDADBD','DADBDDBDAD']},walks=hist),indent=2))
