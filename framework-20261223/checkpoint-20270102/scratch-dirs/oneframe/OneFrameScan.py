"""One comparison for both, what a thing is and where it is? (CHAIN step 242). Agent-written, Dec 31, 2026.
Meanings by odd and even, all in one frame. X, Y: an x-thing and a y-thing in the even seat of a place; d: what the odd seat has more. The going on is linear, for it is made of turns by fixed items. Asked: x, y, z go on, -x, -y, -z go back, and what x and y make at a place is the z-thing there, in one of the two seats. In which one may be named for each place by itself (eps).
Free vectors for all places, all these relations, closed under the going on: how many meanings are left?
1. Named alike at every place. 2. Named by place: all patterns of period 2 x 2 and 3 x 3, and by chance. 3. The largest nets with all seats told apart, and a comparison there. (2 and 3 asked by the framework session)"""
import itertools,random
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
for L in ((4,4),(5,5),(6,6),(8,8),(9,9),(12,12),(16,16),(24,24),(24,36),(36,36)):
    r=[]
    for v in (0,1): f=Frame(L[0],0,L[1],{(i,j):v for i in range(L[0]) for j in range(L[1])}); r.append((f.free,)+f.told())
    print('1. ring net %d x %d, %d seats |'%(*L,6*L[0]*L[1]),' | '.join('x + y in the %s seat of z: %d free items, %d meanings, %d places told apart by where x is'%(n,*a) for n,a in zip(('even','odd'),r)))
random.seed(242)
for k in (2,3):
    c={}
    for w in itertools.product((0,1),repeat=k*k):
        if 0<sum(w)<k*k: f=Frame(12,0,12,{(i,j):w[(i%k)*k+j%k] for i in range(12) for j in range(12)}); a=(f.free,)+f.told(); c[a]=c.get(a,0)+1
    print('2. ring net 12 x 12, all %d patterns of period %d x %d that are not alike everywhere: (free items, meanings, places by x): how many'%(2**(k*k)-2,k,k),dict(sorted(c.items(),reverse=True)))
for L,n in ((4,400),(8,200),(12,60),(24,10)):
    c={}
    for _ in range(n): f=Frame(L,0,L,{(i,j):random.randrange(2) for i in range(L) for j in range(L)}); a=(f.free,)+f.told(); c[a]=c.get(a,0)+1
    print('2. ring net %d x %d, named by chance, %d times:'%(L,L,n),dict(sorted(c.items(),reverse=True)))
r=[]
for n in range(1,49):
    for a in range(1,n+1):
        if n%a==0:
            for b in range(n//a):
                f=Frame(a,b,n//a,{(i,j):0 for i in range(a) for j in range(n//a)})
                if f.told()[0]==6*n: r.append((n,(a,b),(0,n//a)))
print('3. all nets of up to 48 places that close in rings, named alike: all seats told apart on',r,'(places, and the two steps that lead back)')
f=Frame(4,0,4,{(i,j):0 for i in range(4) for j in range(4)})
# basis: the free bits
bits=[h for h in range(len(f.ix)) if h not in f.piv]; pos={h:i for i,h in enumerate(bits)}; n=len(bits)
vec=lambda u: [ (f.full(u)>>h)&1 for h in bits]
pairs=[(i,j) for i in range(n) for j in range(i)]; pi={}
for k,(i,j) in enumerate(pairs): pi[(i,j)]=pi[(j,i)]=k
def row(u,v):      # B(u,v) as a linear form in the unknown entries
    r=0; a,b=vec(u),vec(v)
    for i in range(n):
        for j in range(n):
            if i!=j and a[i]&b[j]: r^=1<<pi[(i,j)]
    return r
C=len(pairs); eq=[]
for p in f.P:
    eq.append(row(f.X(p),f.Y(p))|(1<<C)); eq.append(row(f.X(p),f.d(p))); eq.append(row(f.Y(p),f.d(p)))
E=[1<<h for h in bits]
for i in range(n):
    for j in range(i): eq.append(row(E[i],E[j])^row(f.phi(E[i]),f.phi(E[j])))
piv={}
ok=True
for e in eq:
    while e:
        h=(e&((1<<C)-1)).bit_length()-1
        if h<0: ok=False; break
        if h not in piv: piv[h]=e; break
        e^=piv[h]

free=[k for k in range(C) if k not in piv]
def sol(ch):
    x=dict(zip(free,ch))
    for h in sorted(piv):
        e=piv[h]; v=(e>>C)&1
        for k in range(h):
            if (e>>k)&1: v^=x[k]
        x[h]=v
    return [[0 if i==j else x[pi[(i,j)]] for j in range(n)] for i in range(n)]
def rank(M):
    M=[int(''.join(map(str,r)),2) for r in M]; r=0
    for b in range(n-1,-1,-1):
        q=next((i for i in range(r,len(M)) if (M[i]>>b)&1),None)
        if q is None: continue
        M[r],M[q]=M[q],M[r]
        for i in range(len(M)):
            if i!=r and (M[i]>>b)&1: M[i]^=M[r]
        r+=1
    return r
rs={}
if ok:
    for ch in itertools.product((0,1),repeat=min(len(free),10)):
        M=sol(ch+(0,)*(len(free)-len(ch))); rs[rank(M)]=rs.get(rank(M),0)+1
        B=lambda u,v: sum(a&b&1 for a,b in zip([sum(vec(u)[i]*M[i][j] for i in range(n))%2 for j in range(n)],vec(v)))%2
    best=max(rs); M=next(sol(ch+(0,)*(len(free)-len(ch))) for ch in itertools.product((0,1),repeat=min(len(free),10)) if rank(sol(ch+(0,)*(len(free)-len(ch))))==best)
    B=lambda u,v: sum(vec(u)[i]*M[i][j]*vec(v)[j] for i in range(n) for j in range(n))%2
    St=f.seats(); yes=lambda b:'yes' if b else 'no'
    print('3. ring net 4 x 4, one frame of %d free items: a comparison in which x, y and the third thing are other to each other at each place, v and -v are silent, and which the going on keeps: %s; checked on all seats: %s; its rank %d; but of the %d pairs of seats at two different places %d are other to each other'%(n,yes(ok),yes(all(B(f.phi(a),f.phi(b))==B(a,b) for a in St for b in St) and all(B(f.X(p),f.Y(p))==B(f.Y(p),f.Z(p))==B(f.X(p),f.Z(p))==1 and all(B(u(p),u(p)^f.d(p))==0 for u in (f.X,f.Y,f.Z)) for p in f.P)),best,96*90//2,sum(B(St[i],St[j]) for i in range(96) for j in range(i) if i//6!=j//6)))