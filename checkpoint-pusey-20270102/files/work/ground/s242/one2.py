import itertools,time
def run(L1,L2,eps=0):
    """eps 0: x + y at a place is z in the even seat; eps 1: in the odd seat"""
    P=[(i,j) for i in range(L1) for j in range(L2)]; ix={(k,p):n for n,(k,p) in enumerate((k,p) for k in 'XYd' for p in P)}
    sh=lambda p,a,b:((p[0]+a)%L1,(p[1]+b)%L2); v=lambda k,p,a=0,b=0: 1<<ix[(k,sh(p,a,b))]
    X=lambda p,a=0,b=0:v('X',p,a,b); Y=lambda p,a=0,b=0:v('Y',p,a,b); d=lambda p,a=0,b=0:v('d',p,a,b); Z=lambda p,a=0,b=0:X(p,a,b)^Y(p,a,b)^(d(p,a,b) if eps else 0)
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
    for p in P: todo+=[phi(d(p))^Y(p,0,1)^Y(p,0,-1)^d(p,0,-1), phi(Z(p))^Z(p,1,1), phi(Z(p)^d(p))^Z(p,-1,-1)^d(p,-1,-1)]
    while todo:
        a=red(todo.pop())
        if a: piv[a.bit_length()-1]=a; todo.append(phi(a))
    def full(a):
        r=0
        while a:
            h=a.bit_length()-1
            if h in piv: a^=piv[h]
            else: r|=1<<h; a^=1<<h
        return r
    o=(0,0); m={full(u) for p in P for u in (X(p),X(p)^d(p),Y(p),Y(p)^d(p),Z(p),Z(p)^d(p))}; f=full(X(o)); same=[(i,j) for i in range(L1) for j in range(L2) if (i or j) and full(X((i,j)))==f]
    return len(ix)-len(piv),len(m),same[:4]
t=time.time()
for L in ((12,12),(24,24),(32,32),(36,36),(48,48),(24,60)): print(L,[run(*L,e) for e in (0,1)],'%.0fs'%(time.time()-t),flush=True)
