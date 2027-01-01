# Own code. Words with x x = p, y y = q (p, q = +1 or -1), x y = - y x. Which records have no minus? Which laws by meaning?
from itertools import product
def words(p,q):
    def mul(a,b):                       # a = (sign, i, j): sign x^i y^j
        s=a[0]*b[0]; i,j,k,l=a[1],a[2],b[1],b[2]
        if j and k: s=-s
        if i and k: s*=p
        if j and l: s*=q
        return (s,i^k,j^l)
    return mul
def things(acts,mul):
    W={'x':(1,1,0),'y':(1,0,1)}
    def w(t): return W[t] if isinstance(t,str) else mul(w(t[0]),w(t[1]))
    return [w(t) for t in ['x','y']+list(acts)]
K=lambda t:(1,0) if t=='x' else (0,1) if t=='y' else tuple(a^b for a,b in zip(K(t[0]),K(t[1])))
oth=lambda a,b:(a[0]&b[1])^(a[1]&b[0])
N={(1,0):'x',(0,1):'y',(1,1):'z'}
def clean(ws):
    s={}
    return all(s.setdefault(w[1:],w[0])==w[0] for w in ws)
def records(n):
    lay={frozenset()}; out=[frozenset()]
    for _ in range(n):
        new=set()
        for h in lay:
            T=['x','y']+list(h)
            for a in T:
                for b in T:
                    if (a,b) not in h and oth(K(a),K(b)): new.add(h|{(a,b)})
        lay=new; out+=list(new)
    return out
R=records(5); print('sets of up to five acts:',len(R))
lead={}
for p,q in product((1,-1),repeat=2):
    m=words(p,q); e={'x':(1,1,0),'y':(1,0,1),'z':(1,1,1)}
    first={(a,b) for a in 'xyz' for b in 'xyz' if a!=b and m(e[a],e[b])[0]==1}; lead[p,q]=first
    rev={(b,a) for a,b in first}; n=0
    for h in R:
        c=clean(things(h,m)); D={(N[K(a)],N[K(b)]) for a,b in h}
        assert c==(D<=first or D<=rev); n+=c
    print('x x = %+d, y y = %+d | no minus: %d | just when all acts go by'%(p,q,n),sorted(a+b for a,b in first),'or all the other way round')
P=[(a,b) for a in 'xyz' for b in 'xyz' if a!=b]; sw={'x':'y','y':'x','z':'z'}; rot={'x':'y','y':'z','z':'x'}
for p,q in ((1,1),(-1,-1)):
    m=words(p,q); tot=dict(done=0,swap=0,swap_minus=0,none=0,none_all=0,rot=0)
    for bits in product((0,1),repeat=6):
        M={c for c,b in zip(P,bits) if b}; T=['x','y']
        for _ in range(3): T=['x','y']+[(a,b) for a in T for b in T if (N[K(a)],N[K(b)]) in M]
        if len(T)==2: continue
        c=clean(things(T[2:],m)); s={(sw[a],sw[b]) for a,b in M}==M; r={(rot[a],rot[b]) for a,b in M}==M
        tot['done']+=1; tot['swap']+=s; tot['swap_minus']+=s and not c; tot['none']+=c; tot['none_all']+=c and len(M)==3; tot['rot']+=c and r
    print('laws by meaning, x x = y y = %+d:'%p,tot)
# the rule "each two once, in step" up to nine acts: how many sets have no minus, for each squares
def once(n):
    lay={frozenset()}
    for _ in range(n):
        new=set()
        for h in lay:
            T=['x','y']+list(h); d={t:dep(t) for t in T}
            free=[(a,b) for a in T for b in T if oth(K(a),K(b)) and (a,b) not in h and (b,a) not in h]
            if not free: continue
            m=min(max(d[a],d[b]) for a,b in free)
            for a,b in free:
                if max(d[a],d[b])==m: new.add(h|{(a,b)})
        lay=new
    return lay
from functools import lru_cache
@lru_cache(None)
def dep(t): return 0 if isinstance(t,str) else 1+max(dep(t[0]),dep(t[1]))
K=lru_cache(None)(K)
O=once(9); print('each two once, in step, nine acts:',len(O),{(p,q):sum(clean(things(h,words(p,q))) for h in O) for p in (1,-1) for q in (1,-1)},'have no minus')
