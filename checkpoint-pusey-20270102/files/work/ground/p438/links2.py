# two places of five things each two other, joined by links; a link joins the first things (or given ones) of each. Complete? a thing with three sides? do the two i's compare alike with everything / with every link?
import itertools
def world(links):
    n=10+len(links); A=[0]*n
    def e(a,b): A[a]|=1<<b; A[b]|=1<<a
    for o in (0,5):
        for a,b in itertools.combinations(range(o,o+5),2): e(a,b)
    for k,(l,r) in enumerate(links):
        for a in l: e(10+k,a)
        for b in r: e(10+k,5+b)
    def im(x):
        r=0
        while x: b=x&-x; r^=A[b.bit_length()-1]; x^=b
        return r
    cls={}                                   # made things up to what comparing tells: answers -> one of them
    for i in range(n): cls.setdefault(A[i],1<<i)
    todo=list(cls)
    while todo:
        v=todo.pop(); x=cls[v]
        for i in range(n):
            if v>>i&1:
                w=v^A[i]
                if w not in cls: cls[w]=x^1<<i; todo.append(w)
    # rank
    piv=[]; 
    for a in A:
        for p in piv: a=min(a,a^p)
        if a: piv.append(a)
    K=list(cls); om=lambda u,v: bin(u&cls[v]).count('1')&1
    c=K[0]; N=[k for k in K if om(k,c)]; three=False      # all made things are alike by acts, so one c is enough
    for i,a in enumerate(N):
        S=[b for b in N[i+1:] if not om(a,b)]
        for j,b in enumerate(S):
            if any(d!=a^b and not om(d,b) for d in S[j+1:]): three=True; break
        if three: break
    i1=im(0b11111); i2=im(0b11111<<5)
    return len(cls),2**len(piv)-1,three,[('even' if not i1>>10+k&1 else 'odd',('even' if not i2>>10+k&1 else 'odd')) for k in range(len(links))],i1==i2
f=lambda m:tuple(range(m))
for name,L in [('(%d,%d)'%(a,b),[(f(a),f(b))]) for a,b in ((1,1),(2,2),(3,3),(4,4),(5,5),(1,2),(1,3))]+[('two links (1,1), at other things',[((0,),(0,)),((1,),(1,))]),('two links (1,1) from one thing',[((0,),(0,)),((0,),(1,))]),('three links (1,1)',[((0,),(0,)),((1,),(1,)),((2,),(2,))]),('five links (1,1)',[((i,),(i,)) for i in range(5)])]:
    m,q,t,par,same=world(L); print(name,': carried',m,'of',q,'; complete',m==q,'; three sides',t,'; links with the i of each',par,'; the i\'s compare alike with all',same,flush=True)
