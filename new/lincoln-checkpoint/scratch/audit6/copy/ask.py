# What does a trace ask? s_h(y) = "is y other to what the trace h made of it?"
import itertools, random
def mk(r):
    N=4**r
    B=[[sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2 for v in range(N)] for u in range(N)]
    T=[tuple(y^(a if B[a][y] else 0) for y in range(N)) for a in range(N)]
    return N,B,T
def anf(f,n):                                    # f: values on assignments of n readings -> set of monomials
    c=list(f)
    for i in range(n):
        for x in range(2**n):
            if x>>i&1: c[x]^=c[x^(1<<i)]
    return [x for x in range(2**n) if c[x]]
def say(m,nm): return '+'.join('*'.join(nm[i] for i in range(len(nm)) if x>>i&1) for x in m) or '0'
# one pair: words of a and b
N,B,T=mk(1); a,b=1,2
def run(w,y):
    for x in w: y=T[x][y]
    return y
read=lambda y,items:sum(B[i][y]<<k for k,i in enumerate(items))
print('one pair, a and b other. What each trace asks (sum of products of the readings of a and b):')
seen={}
for L in range(0,5):
    for w in itertools.product((a,b),repeat=L):
        f=[0]*4
        for y in range(4): f[read(y,(a,b))]=B[y][run(w,y)]
        k=tuple(f)
        if k not in seen: seen[k]=w; print('  ',''.join('ab'[x-1] for x in w) or '(nothing)','->',say(anf(f,2),'ab'))
print('   of the 8 questions that are 0 on nothing, asked by some trace:',len(seen))
# two pairs: every trace at all
N,B,T=mk(2); idt=tuple(range(N)); G={idt:()}; fr=[idt]
gens=[1,2,4,8,5]                                 # a,b,c,d and a+c, enough for every turn
while fr:
    nx=[]
    for g in fr:
        for x in gens:
            h=tuple(T[x][v] for v in g)
            if h not in G: G[h]=G[g]+(x,); nx.append(h)
    fr=nx
sig={}
for g,w in G.items():
    s=tuple(B[y][g[y]] for y in range(N))
    if s not in sig or len(w)<len(sig[s]): sig[s]=w
items=(1,2,4,8); idx=[read(y,items) for y in range(N)]
def deg(s):
    f=[0]*16
    for y in range(N): f[idx[y]]=s[y]
    m=anf(f,4); return max((bin(x).count('1') for x in m),default=0),m
D={}
for s in sig: d,m=deg(s); D[d]=D.get(d,0)+1
print(f'two pairs: {len(G)} different traces, {len(sig)} different questions; by degree {D}; quadratic questions that exist with 4 readings: {2**10}')
prod=lambda u,v:tuple(B[u][y]*B[v][y] for y in range(N))
orr=lambda u,v:tuple(B[u][y]|B[v][y] for y in range(N))
for nm,f in (('a*b, a and b other',prod(1,2)),('a*c, a and c silent',prod(1,4)),('a or b, other',orr(1,2)),('a or c, silent',orr(1,4)),('a*b + c',tuple(x^B[4][y] for y,x in enumerate(prod(1,2)))),('a*c + b',tuple(x^B[2][y] for y,x in enumerate(prod(1,4))))):
    print(f'   {nm}:','asked' if f in sig else 'never asked', sig.get(f,''))
# who acts? M = the start items that act. Which linear questions can their traces ask?
def closure(M,T,N):
    idt=tuple(range(N)); G={idt}; fr=[idt]
    while fr:
        nx=[]
        for g in fr:
            for x in M:
                h=tuple(T[x][v] for v in g)
                if h not in G: G.add(h); nx.append(h)
        fr=nx
    return G
bad=tot=0
for start in ((1,2,4,8),(1,2,5,8),(1,2,3,4),(1,6,8,3),(1,2,4,8,5)):
    for k in range(len(start)+1):
        for M in itertools.combinations(start,k):
            G2=closure(M,T,N); S2={tuple(B[y][g[y]] for y in range(N)) for g in G2}; span={0}
            for m in M: span|={v^m for v in span}
            asked={w for w in range(N) if tuple(B[w][y] for y in range(N)) in S2}; tot+=1; bad+=asked!=span
print(f'who acts: {tot} choices of acting items; the linear questions asked = exactly the sums of the acting items, except in {bad}')
