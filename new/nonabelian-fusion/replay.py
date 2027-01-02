"""Six Fibonacci strands. Exact Z[zeta_5] throughout. Words written left to right."""
from itertools import product
from random import Random

Z = (0,0,0,0)
I = (1,0,0,0)
z = (0,1,0,0)
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def mul(x,y):
    a,b,c,d=x
    w,u,v,t=y
    r=b*t+c*v+d*u
    return (a*w+c*t+d*v-r, a*u+b*w+d*t-r, a*v+b*u+c*w-r, a*t+b*v+c*u+d*w-r)
def bar(x):
    a,b,c,d=x
    return a-b,-b,d-b,c-b
def sq(x): return mul(x,bar(x))
a=add(z,bar(z))
q=sub(Z,bar(z))
phi=add(a,I)
def real(x):
    # A+B*phi. a=z+1/z=-1-z^2-z^3
    assert x[1]==0 and x[2]==x[3]
    return x[0],-x[2]
def positive(x):
    A,B=real(x)
    u=2*A+B
    if u>=0 and B>=0: return bool(u or B)
    if u<=0 and B<=0: return False
    return (u>0)==(u*u>5*B*B)
def norm(x):
    A,B=real(x)
    return A*A+A*B-B*B
def val(x):
    assert x!=Z
    n=0
    while sum(x)%5==0:
        # solve (z-1)y=x
        w,u,v,t=x
        d=-(w+u+v+t)//5
        y=(-w-d,-w-u-2*d,-w-u-v-3*d,d)
        assert mul(y,sub(z,I))==x
        x=y
        n+=1
    return n
def M(k):
    x,y=Z,phi
    for _ in range(k):
        y2=add(y,y)
        x,y=y,add(sub(add(y2,mul(phi,add(y2,y2))),x),add(phi,phi))
    return x

# Matrices stored as tuples of columns. A path records x_0 through x_6.
paths=[(0,1,*p,1,0) for p in [(1,0,1),(0,1,0),(0,1,1),(1,1,0),(1,1,1)]]
assert set(paths)=={(0,*p,0) for p in product([0,1],repeat=5)
                    if all(l or r for l,r in zip((0,*p),(*p,0)))}
idx=range(5)
E=tuple(tuple(I if j==i else Z for j in idx) for i in idx)
def gen(i):
    m=[]
    j=abs(i)
    for col,path in zip(E,paths):
        out=list(col)
        if path[j-1]==path[j+1]:
            if path[j-1]==0:
                targets=[paths.index(path)]
                scale=I
            else:
                targets=[r for r,p in enumerate(paths) if p[:j]+p[j+1:]==path[:j]+path[j+1:]]
                assert len(targets)==2
                scale=a if path[j] else mul(a,a)
            for r in targets:
                out[r]=add(out[r],mul(scale,sub(q if i>0 else bar(q),I)))
        m.append(tuple(out))
    return tuple(m)
G={s*i:gen(s*i) for i in range(1,6) for s in (1,-1)}
def act(B,x):
    out=[Z]*5
    for c,u in zip(B,x):
        if u!=Z:
            out=[add(y,mul(v,u)) if v!=Z else y for y,v in zip(out,c)]
    return tuple(out)
def mm(B,A): return tuple(act(B,c) for c in A)
def mat(w):
    B=E
    for i in w: B=mm(B,G[i])
    return B
def inv(w): return tuple(-i for i in reversed(w))
def perm(w):
    p=list(range(6))
    for i in reversed(w):
        j=abs(i)
        p[j-1],p[j]=p[j],p[j-1]
    return tuple(p)
def matched(p): return all((p[j]<3)!=(p[j+1]<3) for j in (0,2,4))
def split(p): return len({x//3 for x in p[:3]})==1

def labels(c):
    # Column probabilities for input e, after undoing D_0 scaling.
    x,u,v,w,y=c
    return (mul(a,sq(u)),sq(v),sq(w),sq(add(mul(a,x),y)),mul(a,sq(sub(x,y))))
def verify(w,B,reflect=False):
    c=B[0]
    weights=labels(c)
    total=Z
    for r in weights:
        assert r==Z or positive(r)
        total=add(total,r)
    assert total==I
    p=weights[-1]
    L=sub(I,sq(c[0]))
    leakage=mul(a,sq(B[4][0]))
    assert (L==Z)==(leakage==Z)==(all(x==Z for x in c[1:]))
    assert L==leakage or positive(sub(L,leakage))
    k=sum(2<=abs(i)<=4 for i in w)
    for x,r,j in [(sub(c[0],c[4]),p,k+1),(B[4][0],leakage,k)]:
        if x==Z:
            assert r==leakage and p!=Z
            continue
        d=val(x)
        assert norm(r)<0 and norm(r)%5**d==0 and norm(r)%5**(d+1)!=0
        margin=sub(mul(r,M(j)),(5**d,0,0,0))
        assert margin==Z or positive(margin)
    assert norm(sub(I,p))>=1
    if matched(perm(w)):
        assert all(r!=Z for r in weights) and val(sub(c[0],c[4]))>=1
    if reflect:
        D=mat(inv(w)+(1,3,5)*5+tuple(w))
        assert sub(I,sq(D[0][0]))==mul((4,0,0,0),mul(p,sub(I,p)))
    return real(p),real(leakage),real(L)

def check():
    for i in G:
        assert mat((i,-i))==mat((i,)*10)==E
        for j in G:
            if abs(abs(i)-abs(j))>1: assert mat([i,j])==mat([j,i])
            if abs(i-j)==1: assert mat([i,j,i])==mat([j,i,j])
    # BFS gives every permutation lift once. Congruence is the only reason this suffices mod 5.
    seen={perm(()):()}
    queue=[()]
    for w in queue:
        for i in range(1,6):
            t=w+(i,)
            if perm(t) not in seen:
                queue.append(t)
                seen[perm(t)]=t
    assert len(seen)==720
    counts=[0,0]
    for p,w in seen.items():
        B=mat(w)
        weights=labels(B[0])
        if matched(p):
            counts[0]+=1
            assert all(sum(r)%5 for r in weights[:-1]) and sum(weights[-1])%5==0
        if split(p): counts[1]+=1
        assert (sum(B[4][0])%5==0)==split(p)
    assert counts==[288,72]
    print('S6: 720 lifts, 288 matched, 72 split. Residues and relations pass.')
    samples=[(),(3,),(4,2,3),(3,2,1,1,2,3),(3,)*5,(4,2,3)*3]
    for w in samples: print(w,'p, probe, worst (1,phi):',verify(w,mat(w),True))
    rng=Random(8233)
    for n in range(1,81):
        w=tuple(rng.choices(list(G),k=n))
        verify(w,mat(w),True)
    print('80 seeded signed words through length 80. Exact reflection and norm checks pass.')
    # Every distinct image of length <=5, no quotient by phases.
    seen={E:()}
    front=seen.copy()
    for n in range(1,6):
        nxt={}
        for B,w in front.items():
            for i,g in G.items():
                T=mm(B,g)
                if T not in seen: nxt[T]=w+(i,)
        front=nxt
        seen.update(nxt)
    for B,w in seen.items(): verify(w,B)
    print('All words through length 5:',len(seen),'normalized matrices.')
if __name__=='__main__': check()
