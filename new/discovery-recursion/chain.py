"""Uniform F08 encoder. Bit 0 is one, remaining wires one-based, U then V."""
from history import H,Core,native,dump
import itertools
def emit(a,b,c):
    assert a>=b>=c>=1
    s=b-c
    nodes=[]
    def gate(tag,i,j):
        nodes.append((tag,i,j));return a+b+len(nodes)
    def add(x,y):return gate('other',x,y)
    def mul(x,y):return gate('change',x,y)
    def neg(x):return add(0,x)
    U=list(range(1,a+1));V=list(range(a+1,a+b+1))
    out=[add(x,y) for x,y in zip(U,V)]+U[b:]
    if not s:return nodes,out+V
    k=min(c,(s+1)//2)
    tail=s-2*k+2
    assert tail>=1 and (k==c or tail<=2)
    if k==1:
        h=U[0];j=1
        for t in U[j:1+s]:h=add(t,mul(h,neg(t)))
        out.append(h);j=1+s
    else:
        x,y,_,w=U[:4];z,r=V[2:4];j=4
        h=add(x,mul(add(y,z),neg(add(x,r))))
        out.append(h)
        S=x;T=y
        for _ in range(k-2):
            t=U[j];q,r=V[j+1:j+3]
            h=add(t,mul(add(add(h,w),q),neg(add(t,r))))
            S,T=add(T,U[j+1]),S
            out.append(h);w=U[j+2];j+=3
        # A=h+r is represented by S OR (T+r) under matching.
        # Restore Y=T+r on both sides by mirroring its raw linear form.
        Y=add(T,w)
        def mirror(i):
            if i<=a:return V[i-1]
            op,l,m=nodes[i-a-b-1];assert op=='other'
            return add(mirror(l),mirror(m))
        v=V[j];j+=1
        for u in V[j:j+tail-1]:v=add(u,mul(v,neg(u)))
        j+=tail-1
        X=add(h,add(w,r))
        Z=mul(add(X,S),add(add(Y,mirror(Y)),v))
        out.append(add(add(add(Z,S),Y),v))
    out.extend(V[j:])
    assert len(out)==a+c
    return nodes,out
def trial(a,b,c):
    g,o=emit(a,b,c)
    def side(v):
        rows=1<<b;one=(1<<rows)-1
        col=[one//((1<<(1<<j))+1)<<(1<<j) for j in range(b)]
        L=([one]+[0]*a+col if v else [one]+col+[0]*(a-b+b))
        for op,i,j in g:L.append((L[i]^L[j]) if op=='other' else L[i]&L[j])
        return [L[u] for u in o[a:]]
    X,Y=side(0),side(1);e=0
    for x,y in zip(X,Y):e|=x^y
    return e.bit_count()+1==1<<b, ((~e)&((1<<(1<<b))-1))>>1
