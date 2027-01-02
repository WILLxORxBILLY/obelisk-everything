import itertools,random
exec(open('free.py').read().split("random.seed(242)")[0])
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
print('a comparison exists:',ok,'| free choices',C-len(piv))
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
if ok:
    rs={}
    for ch in itertools.product((0,1),repeat=min(len(free),10)):
        M=sol(ch+(0,)*(len(free)-len(ch))); rs[rank(M)]=rs.get(rank(M),0)+1
        B=lambda u,v: sum(a&b&1 for a,b in zip([sum(vec(u)[i]*M[i][j] for i in range(n))%2 for j in range(n)],vec(v)))%2
    print('ranks',rs)
    best=max(rs); M=next(sol(ch+(0,)*(len(free)-len(ch))) for ch in itertools.product((0,1),repeat=min(len(free),10)) if rank(sol(ch+(0,)*(len(free)-len(ch))))==best)
    B=lambda u,v: sum(vec(u)[i]*M[i][j]*vec(v)[j] for i in range(n) for j in range(n))%2
    St=f.seats(); print('going on keeps the comparison:',all(B(f.phi(a),f.phi(b))==B(a,b) for a in St[:30] for b in St), '| at a place: x-y, y-z, x-z other:',all(B(f.X(p),f.Y(p))==1 and B(f.Y(p),f.Z(p))==1 and B(f.X(p),f.Z(p))==1 for p in f.P),'| v and -v silent:',all(B(u(p),u(p)^f.d(p))==0 for p in f.P for u in (f.X,f.Y,f.Z)))
    far=[(p,q) for p in f.P for q in f.P if p!=q]; print('x here and x there other in',sum(B(f.X(p),f.X(q)) for p,q in far),'of',len(far))
    k=1; g=f.phi; o=[f.full(u) for u in E]; c=[f.full(g(u)) for u in E]
    while c!=o: c=[f.full(g(u)) for u in c]; k+=1
    print('the going on comes round after',k)
