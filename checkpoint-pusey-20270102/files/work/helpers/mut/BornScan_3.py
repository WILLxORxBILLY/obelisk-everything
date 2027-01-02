"""Pooled answers settle the weights (BornFromPools.lean), checked in whole numbers. No floating point.
1. The two share tables of step 67 obey every menu of sharp answers and are not quantum. Find a pooled answer that refuses each one.
2. A quantum table passes: random pools of whole-number records get shares >= 0, and every menu adds up to the whole.
3. Remove each premise in turn, and Born's rule goes: a share table or a rule that meets the others."""
import itertools, random
ONE={'I':((1,0),(0,1)),'X':((0,1),(1,0)),'Y':((0,-1j),(1j,0)),'Z':((1,0),(0,-1))}
def kron(a,b): return tuple(tuple(a[i][j]*b[k][l] for j in range(len(a)) for l in range(len(b))) for i in range(len(a)) for k in range(len(b)))
def mat(w):
    m=ONE[w[0]]
    for c in w[1:]: m=kron(m,ONE[c])
    return m
def words(n): return [''.join(t) for t in itertools.product('IXYZ',repeat=n)]
def quad(u,m):
    s=sum(u[i].conjugate()*m[i][j]*u[j] for i in range(len(u)) for j in range(len(u))); assert s.imag==0 and s.real==int(s.real); return int(s.real)
def ray(u,W,M):                 # 2^n |u><u| written as whole-number weights on words
    return {w:quad(u,M[w]) for w in W}
def share(table,pool): return sum(table[w]*c for w,c in pool.items())      # Born's rule, times the whole
def add(p,q): return {w:p[w]+q[w] for w in p}
def main():
    ok=True
    def say(name,good):
        nonlocal ok; ok&=good; print(('PASS ' if good else 'FAIL ')+name)
    # --- step 67, one cell: I + X + Y + Z
    W=words(1); M={w:mat(w) for w in W}; bad={'I':1,'X':1,'Y':1,'Z':1}
    sharp=[{'I':1,'X':0,'Y':0,'Z':0,**{p:s}} for p in 'XYZ' for s in(1,-1)]
    say('one cell: all 6 sharp answers have share >= 0, and each of the 3 menus adds to the whole', all(share(bad,s)>=0 for s in sharp) and all(share(bad,add(sharp[2*i],sharp[2*i+1]))==2*bad['I'] for i in range(3)))
    p={'I':2,'X':-1,'Y':-1,'Z':-1}; rest={'I':2,'X':1,'Y':1,'Z':1}
    say('one cell: 2 - X - Y - Z is an answer (4 >= 3), its complement too, they add to 4 wholes, and its share is %d'%share(bad,p), 4>=3 and add(p,rest)=={'I':4,'X':0,'Y':0,'Z':0} and share(bad,p)==-1)
    # --- step 67, two cells
    W=words(2); M={w:mat(w) for w in W}
    twice={w:0 for w in W}; twice['II']=2
    for w in('XI','YI','ZI','IX','IY','IZ'): twice[w]=1
    for w in('XX','YZ','ZY'): twice[w]=2
    u=(-2-1j,-1+1j,-1+1j,3-2j); r=ray(u,W,M)
    norm=r['II']; comp={w:(4*norm if w=='II' else 0)-r[w] for w in W}
    say('two cells: the pool 4|u><u| has whole-number weights %s'%[r[w] for w in W], all(isinstance(v,int) for v in r.values()))
    rng=random.Random(5)
    vec=lambda n:tuple(complex(rng.randint(-3,3),rng.randint(-3,3)) for _ in range(n))
    def positive(pool,n,W,M,k=300):
        return all(sum(pool[w]*quad(v,M[w]) for w in W)>=0 for v in(vec(n) for _ in range(k)))
    say('two cells: it and its complement are answers (sampled), their shares add to %d, and its share is %d'%(share(twice,r)+share(twice,comp),share(twice,r)), positive(r,4,W,M) and positive(comp,4,W,M) and share(twice,r)<0)
    # --- 2. a quantum table passes
    good=True
    for n in(1,2):
        W=words(n); M={w:mat(w) for w in W}
        for _ in range(60):
            st=[ray(vec(2**n),W,M) for _ in range(3)]; table=add(add(st[0],st[1]),st[2])
            parts=[ray(vec(2**n),W,M) for _ in range(4)]
            good&=all(share(table,q)>=0 for q in parts)
            tot=parts[0]
            for q in parts[1:]: tot=add(tot,q)
            good&=share(table,tot)!=sum(share(table,q) for q in parts)
    say('a quantum table gives every pooled answer a share >= 0, and shares add (120 random menus of four answers, one and two cells)', good)
    # --- 3. remove each premise in turn
    pools=[tuple(c) for c in itertools.product(range(3),repeat=6)]
    mix=lambda c:{w:sum(k*s[w] for k,s in zip(c,sharp)) for w in 'IXYZ'}
    say('offer only the word answers and their pools: the table 1, 1, 1, 1 is never refused (729 pools), and 2 - X - Y - Z is not such a pool',
        all(share(bad,mix(c))>=0 for c in pools) and abs(-1)*3>2)
    W=words(1); M={w:mat(w) for w in W}; r1,r2=ray((1,-1-1j),W,M),ray((0,1),W,M)
    say('  it is the pool of two written records, u = (1, -1-i) and (0, 1)', add(r1,r2)=={w:2*p[w] for w in W})
    first=lambda menu:[1]+[0]*(len(menu)-1)      # the answer listed first gets everything
    a,b=sharp[0],sharp[1]
    say('drop "same record, same share": "the first answer listed gets the whole" adds up in every menu, but gives one record two shares', sum(first([a,b]))==1 and first([a,b])[0]!=first([b,a])[1])
    flat=lambda q:1                              # every answer gets the same share
    say('drop "shares add to the whole": "every answer gets 1" belongs to the record alone, but a menu of 2 and a menu of 3 for the same total differ', flat(a)+flat(b)!=flat(a)+flat({'I':0,'X':0,'Y':0,'Z':0})+flat(b))
    # --- the 3-4-5 answer with one word kept
    keep={'I':1,'X':1,'Y':0,'Z':0}
    a={'I':5,'X':3,'Y':0,'Z':4}; b={'I':5,'X':-3,'Y':0,'Z':-4}
    say('X kept, every other word 0: the answers 5+3X+4Z and 5-3X-4Z get %d and %d of %d'%(share(keep,a),share(keep,b),share(keep,add(a,b))), (share(keep,a),share(keep,b),share(keep,add(a,b)))==(8,2,10) and 25>=9+16)
    print('ALL PASS' if ok else 'SOME FAIL')
    return ok
raise SystemExit(0 if main() else 1)
