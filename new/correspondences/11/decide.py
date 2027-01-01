"""All-rank decision algorithm. Inputs are binary masks, an alternating form in
column masks and the five distinguished axes. No ambient closure enumeration."""
from itertools import combinations
def xor(v):
    a=0
    for x in v:a^=x
    return a
def decide(columns,H,seeds):
    n=len(columns)
    def support(a):
        while a:
            i=a&-a;yield i.bit_length()-1;a^=i
    def dot(x,y):return (x&y).bit_count()&1
    def B(x,y):return dot(xor(columns[i] for i in support(x)),y)
    assert all(0<=x<1<<n for x in list(H)+list(seeds)+list(columns))
    assert all(not dot(c,1<<i) and all(dot(c,1<<j)==dot(d,1<<i) for j,d in enumerate(columns)) for i,c in enumerate(columns))
    assert len(H)==5 and xor(H)==0 and all(B(x,y) for x,y in combinations(H,2))
    H=set(H);S={a^b for a,b in combinations(H,2)}
    used=set(S);pending=set(seeds)-S;todo=list(S)
    while todo:
        x=todo.pop()
        for a in sorted(pending):
            if B(x,a):
                pending.remove(a);todo.append(a);used.add(a)
    def proj(x):return xor(a for a in H if B(x,a))
    # On the odd five-axis block, hits give the unique even representative.
    pool={x for x in used if proj(x)}
    pure=used-pool
    while pure:
        z,x=next((z,x) for z in sorted(pure) for x in sorted(pool) if B(z,x))
        pure.remove(z);pool.add(x^z)
    def q0(z):return sum(B(1<<i,1<<j) for i,j in combinations(support(z),2))%2
    rows=[(x^proj(x),int(proj(x) in H)) for x in sorted(pool)]
    piv={}
    for i,(z,p) in enumerate(rows):
        a=z;s=p^q0(a);r=1<<i
        while a and a.bit_length() in piv:
            u,b,v=piv[a.bit_length()];a^=u;s^=b;r^=v
        if a:piv[a.bit_length()]=(a,s,r)
        elif s:break
    else:return 'quadratic'
    C=[rows[i] for i in support(r)]
    while len(C)>1:
        pair=next(((i,j) for i,j in combinations(range(len(C)),2)
                   if not (C[i][1] and C[j][1] and B(C[i][0],C[j][0]))),None)
        if pair is None:break
        i,j=pair;y,t=C.pop(j);x,s=C.pop(i)
        C.append((x^y,s^t^B(x,y)))
    if len(C)==1:
        assert C==[(0,1)]
        return 'open'
    assert len(C)%4==1 and xor(x for x,s in C)==0
    L=[x for x,s in C]
    edges={x^y for x,y in combinations(sorted(H)+L,2)}
    shifts=[]
    for x in sorted(used):
        a=proj(x)^xor(y for y in L if B(y,x))
        if a and a not in edges:return 'open'
        if not a:return 'open' # nonzero pure in connected component
        shifts.append(x^a)
    if any(B(x,y) for x,y in combinations(shifts,2)):return 'open'
    return 'exception'
if __name__=='__main__':
    for m in range(10,79,4):
        # Independent vertices of each odd simplex. Last two coordinates form
        # a spectator plane. A shifted edge is harmless until its shift is hit.
        rank=m-2
        A=[1<<i for i in range(4)];D=[1<<i for i in range(4,rank)]
        H=A+[xor(A)];L=D+[xor(D)]
        cols=[x^xor(A) for x in A]+[x^xor(D) for x in D]+[2<<rank,1<<rank]
        I=[H[0]^x for x in L]
        assert decide(cols,H,I[:-1])=='quadratic'
        assert decide(cols,H,I)=='exception'
        J=I+[H[0]^H[1]^(1<<rank)]
        assert decide(cols,H,J)=='exception'
        assert decide(cols,H,J+[2<<rank])=='open'
        assert decide(cols,H,I+[xor(L[:4])])=='open'
    print('PASS decision families m=10..78, including pure hits and isotropic residuals')
