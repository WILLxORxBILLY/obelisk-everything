"""One frame for both? Meanings by twos. X(p), X'(p): what an x-thing in the even, odd seat of place p means; the same for Y, Z. All that turns by fixed items do is linear: phi, the going on. Asked: phi X(p) = X(p+x), phi X'(p) = X'(p-x), same for y, z.
At a place a thing turned by another becomes the sum: X(p) + Y(p) is Z(p) or Z'(p), and so on. Free vectors, all relations, closed under phi: what is left?"""
import itertools, sys
def run(L,links=True):
    P=[(i,j) for i in range(L) for j in range(L)]; ix={}; 
    for k in 'XYd':
        for p in P: ix[(k,p)]=len(ix)
    sh=lambda p,a,b:((p[0]+a)%L,(p[1]+b)%L); v=lambda k,p,a=0,b=0: 1<<ix[(k,sh(p,a,b))]
    X=lambda p,a=0,b=0:v('X',p,a,b); Y=lambda p,a=0,b=0:v('Y',p,a,b); d=lambda p,a=0,b=0:v('d',p,a,b); Z=lambda p,a=0,b=0:X(p,a,b)^Y(p,a,b)
    # phi on the generators
    img=[0]*len(ix)
    for p in P: img[ix[('X',p)]]=X(p,1,0); img[ix[('Y',p)]]=Y(p,0,1); img[ix[('d',p)]]=X(p,1,0)^X(p,-1,0)^d(p,-1,0)
    def phi(a):
        r=0
        while a: b=a&-a; r^=img[b.bit_length()-1]; a^=b
        return r
    piv={}
    def red(a):
        while a:
            h=a.bit_length()-1
            if h not in piv: return a
            a^=piv[h]
        return 0
    todo=[]
    for p in P:
        f=phi(d(p)); todo+=[f^Y(p,0,1)^Y(p,0,-1)^d(p,0,-1), X(p,1,0)^Y(p,0,1)^Z(p,1,1), f^Z(p,1,1)^Z(p,-1,-1)^d(p,-1,-1)]
    while todo:
        a=red(todo.pop())
        if a: piv[a.bit_length()-1]=a; todo.append(phi(a))
    # canonical forms
    def full(a):
        r=0
        while a:
            h=a.bit_length()-1
            if h in piv: a^=piv[h]
            else: r|=1<<h; a^=1<<h
        return r
    m={}
    for p in P:
        for n,u in (('x',X(p)),('-x',X(p)^d(p)),('y',Y(p)),('-y',Y(p)^d(p)),('z',Z(p)),('-z',Z(p)^d(p))): m.setdefault(full(u),[]).append((n,p))
    same=[(i,j) for i in range(L) for j in range(L) if (i or j) and full(X((0,0)))==full(X((i,j)))]
    return len(ix)-len(piv),len(m),6*L*L,same[:6]
for L in (4,5,6,8,9,12,16,20): print(L,'free directions left, different meanings, seats, places alike for x:',run(L),flush=True)
