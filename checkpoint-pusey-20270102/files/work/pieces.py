import itertools
pc=lambda x:bin(x).count('1')
n=2;V=list(range(1,16));B=lambda v,w:(pc((v&3)&(w>>2))+pc((v>>2)&(w&3)))%2
T=lambda a,x:x^a if B(x,a) else x
E=[1<<i for i in range(4)];pairs=list(itertools.combinations(range(4),2))
keep=[]
for bits in itertools.product((0,1),repeat=6):
    M=[p for p,b in zip(pairs,bits) if b]
    w=lambda x,y:sum((x>>i&1)*(y>>j&1)+(x>>j&1)*(y>>i&1) for i,j in M)%2
    keep.append(sum(1<<i for i,a in enumerate(V) if all(w(T(a,x),T(a,y))==w(x,y) for x,y in itertools.combinations(E,2))))
def rank(S):
    b=[]
    for s in S:
        for x in b: s=min(s,s^x)
        if s: b.append(s)
    return len(b)
def pieces(S):
    S=set(S);c=0
    while S:
        c+=1;st=[S.pop()]
        while st:
            a=st.pop();N={b for b in S if B(a,b)};S-=N;st+=N
    return c
tot=ok=0;h={}
for m in range(1,2**15):
    S=[V[i] for i in range(15) if m>>i&1]
    if rank(S)<4 or any(all(not B(a,b) for b in S) for a in S): continue
    tot+=1;p=pieces(S);c=sum((m&k)==m for k in keep);ok+=c==2**p;h[p]=h.get(p,0)+1
print('spanning two-cell menus',tot,'| number of possible order-traces = 2^pieces on',ok,'| menus by pieces',h)
# the toy world: named turns as permutations of 16 hidden points: exact name law, order 2, braid law
val=lambda l,p:pc(l&p)%2
per={a:tuple(sum(val(T(a,1<<i),p)<<i for i in range(4)) for p in range(16)) for a in V}
comp=lambda f,g:tuple(f[g[p]] for p in range(16)); idn=tuple(range(16))
print('toy: twice = nothing',all(comp(per[a],per[a])==idn for a in V),'| exact name law',all(comp(comp(per[a],per[b]),per[a])==per[T(a,b)] for a in V for b in V))
