import itertools,random,time
class Frame:
    """net Z^2 modulo the lattice spanned by (a, b), (0, e): a e places. eps[p]: x + y at p is the third thing in its even seat (0) or its odd one (1)"""
    def __init__(s,a,b,e,eps):
        s.red2=lambda i,j:(i%a,(j-(i//a)*b)%e); s.P=P=[(i,j) for i in range(a) for j in range(e)]; s.ix=ix={(k,p):n for n,(k,p) in enumerate((k,p) for k in 'XYd' for p in P)}; s.eps=eps
        q=lambda p,x,y:s.red2(p[0]+x,p[1]+y); v=lambda k,p,x=0,y=0:1<<ix[(k,q(p,x,y))]; s.X=X=lambda p,x=0,y=0:v('X',p,x,y); s.Y=Y=lambda p,x=0,y=0:v('Y',p,x,y); s.d=d=lambda p,x=0,y=0:v('d',p,x,y)
        s.Z=Z=lambda p,x=0,y=0:X(p,x,y)^Y(p,x,y)^(d(p,x,y) if eps[q(p,x,y)] else 0)
        s.img=img=[0]*len(ix)
        for p in P: img[ix[('X',p)]]=X(p,1,0); img[ix[('Y',p)]]=Y(p,0,1); img[ix[('d',p)]]=X(p,1,0)^X(p,-1,0)^d(p,-1,0)
        s.piv=piv={}; todo=[]
        for p in P: todo+=[s.phi(d(p))^Y(p,0,1)^Y(p,0,-1)^d(p,0,-1), s.phi(Z(p))^Z(p,1,1), s.phi(Z(p)^d(p))^Z(p,-1,-1)^d(p,-1,-1)]
        while todo:
            u=s.red(todo.pop())
            if u: piv[u.bit_length()-1]=u; todo.append(s.phi(u))
        s.free=len(ix)-len(piv)
    def phi(s,a):
        r=0
        while a: b=a&-a; r^=s.img[b.bit_length()-1]; a^=b
        return r
    def red(s,a):
        while a:
            h=a.bit_length()-1
            if h not in s.piv: return a
            a^=s.piv[h]
        return 0
    def full(s,a):
        r=0
        while a:
            h=a.bit_length()-1
            if h in s.piv: a^=s.piv[h]
            else: r|=1<<h; a^=1<<h
        return r
    def seats(s): return [u for p in s.P for u in (s.X(p),s.X(p)^s.d(p),s.Y(p),s.Y(p)^s.d(p),s.Z(p),s.Z(p)^s.d(p))]
    def told(s): return len({s.full(u) for u in s.seats()}),len({s.full(s.X(p)) for p in s.P})
random.seed(242); t=time.time()
print('names by chance at each place:')
for L in (4,6,8,12,16,24):
    r=[]
    for _ in range(6): f=Frame(L,0,L,{(i,j):random.randrange(2) for i in range(L) for j in range(L)}); r.append((f.free,)+f.told())
    print(L,r,'%.0fs'%(time.time()-t),flush=True)
print('few places named the other way:')
for L in (12,24):
    for n in (1,2,L):
        e={(i,j):0 for i in range(L) for j in range(L)}
        for p in random.sample(sorted(e),n): e[p]=1
        f=Frame(L,0,L,e); print(L,n,f.free,f.told())
print('all nets of up to 48 places, alike: those where all seats are told apart')
best=[]
for n in range(1,49):
    for a in range(1,n+1):
        if n%a==0:
            e=n//a
            for b in range(e):
                for v in (0,1):
                    f=Frame(a,b,e,{(i,j):v for i in range(a) for j in range(e)}); m,x=f.told()
                    if m==6*n: best.append((n,a,b,e,v,f.free))
print(len(best),best[-12:],'%.0fs'%(time.time()-t))
