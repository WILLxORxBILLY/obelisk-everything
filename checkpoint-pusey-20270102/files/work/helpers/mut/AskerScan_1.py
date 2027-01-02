"""Can what is known pick the next question? And what if the one who asks is counted in? See related/Who-asks.md. Plain Python.
n witnesses; a word is 2 bits for each witness, packed in one number: 00 neither, 01 u, 10 v, 11 c = u*v. Signs are quaternion signs."""
import itertools,random
from fractions import Fraction as Fr
pc=lambda x:bin(x).count('1')
def setup(n):
    lo=sum(1<<(2*i) for i in range(n))
    B=lambda a,b:pc((a&lo)&((b>>1)&lo))+pc(((a>>1)&lo)&(b&lo))&1
    size=lambda a:pc((a|a>>1)&lo)
    return B,size
def full_sets(n):               # every set of facts that cannot be enlarged, as a span; each is made once
    B,size=setup(n);R=[a for a in range(1,4**n) if size(a)%2==0];out=[]
    def rec(sp,c,last):
        s=set(sp);nxt=[r for r in c if r not in s]
        if not nxt: out.append(tuple(sp));return
        for v in nxt:
            if v>last:
                new=[x^v for x in sp]
                if min(new)==v: rec(sp+new,[r for r in nxt if not B(r,v)],v)
    rec([0],R,0);return out
def left(n,sp):                 # words silent to every fact, with the facts divided out
    B,size=setup(n);g=[x for x in sp if x];cl={}
    for a in range(4**n):
        if not any(B(a,x) for x in g):
            m=min(a^x for x in sp);cl.setdefault(m,[]).append(a)
    cl.pop(0);return cl
QS={(1,1):1,(2,2):1,(3,3):1,(1,2):0,(2,3):0,(3,1):0,(2,1):1,(3,2):1,(1,3):1}
def mul(P,Q,n): return P[0]^Q[0]^(sum(QS.get(((P[1]>>2*i)&3,(Q[1]>>2*i)&3),0) for i in range(n))&1),P[1]^Q[1]
def fill(gens,n):                               # all signed facts that follow from some signed facts
    S={0:0}
    for s,x in gens:
        if x not in S:
            for y in list(S): t,z=mul((s,x),(S[y],y),n);S[z]=t
    return S
def ask(S,g,sign,B,n):                          # hold g with this answer; keep every held fact that is silent to g
    K=[(S[x],x) for x in S if not B(x,g)];return fill(K+[(sign,g)],n)
def turn(a,S,B,n): return dict((lambda r:(r[1],r[0]))(mul(a,(S[x],x),n) if B(a[1],x) else (S[x],x)) for x in S)
def signed(sp,n,rng):
    g=[];s={0}
    for x in sp:
        if x not in s: g.append((rng.getrandbits(1),x));s|={x^y for y in s}
    return fill(g,n)
def halves(sp):                    # what stays under each kind of question: all but one independent fact
    g=[];s={0}
    for x in sp:
        if x not in s: g.append(x);s|={x^y for y in s}
    out=[]
    for mask in range(1,2**len(g)):
        K=[]
        for c in range(2**len(g)):
            if pc(c&mask)%3==0:
                v=0
                for i in range(len(g)):
                    if c>>i&1: v^=g[i]
                K.append(v)
        out.append(frozenset(K))
    return out
rng=random.Random(5)
# 1. to the facts held, every question looks alike
for n in(2,3,4):
    B,size=setup(n);sp=tuple(sorted(full_sets(n)[0]));S0=signed(sp,n,rng);acts=[1<<2*i for i in range(n)]+[2<<2*i for i in range(n)]
    acts+=[(1|1<<2|1<<4)<<2*i for i in range(n-2)]             # own acts of each witness, and one joint act for three in a row
    start=(tuple(sorted(S0.items())),halves(sp)[0]);seen={start};todo=[start]
    while todo:
        S,K=todo.pop();d=dict(S)
        for a in acts:
            t=tuple(sorted(turn((0,a),d,B,n).items()));k=frozenset(x^a if B(a,x) else x for x in K);z=(t,k)
            if z not in seen: seen.add(z);todo.append(z)
    same=[k for t,k in seen if t==start[0]]
    assert set(same)==set(halves(sp))
    print(f'1. {n} witnesses: moves that bring the held facts back, answers included, carry any one of the {len(same)} kinds of question to any other')
# 2. with no priority among questions, how long does a fact last?
for n in(2,3,4,5):
    s=len(full_sets(n)[0]).bit_length()-1;H=halves(tuple(sorted(full_sets(n)[0])));f=max(x for x in full_sets(n)[0])
    p=Fr(sum(f in K for K in H),len(H));assert p==Fr(2**(s-1)-1,2**s-1)<Fr(1,2)
    print(f'2. {n} witnesses, {s} facts held: a given fact survives one question with chance {p}')
# 3. count the one who asks in: one act, no chance, nothing lost
def joint(n,m,trials):
    N=n+m;B,size=setup(N);Fa,Fb=full_sets(n),full_sets(m);sh=2*n;done=0
    ra=[a for a in range(1,4**n) if size(a)%2==0];rb=[a<<sh for a in range(1,4**m) if size(a)%2==0]
    for _ in range(trials):
        S=signed([x^(y<<sh) for x in rng.choice(Fa) for y in rng.choice(Fb)],N,rng) if False else None
        A=rng.choice(Fa);C=[y<<sh for y in rng.choice(Fb)];S=signed(sorted({x^y for x in A for y in C}),N,rng)
        g=rng.choice([r for r in ra if r not in A]);al=rng.choice([r for r in rb if r not in C])
        f=next(x for x in A if B(x,g));be=next(y for y in C if B(y,al));a=f^g^al
        assert size(a)%2
        for s in(0,1):
            T=turn((s,a),S,B,N);assert len(T)==len(S)
            assert g not in T and al not in T and f not in T and g^al in T and f^be in T and T[f^be]==S[f^be]
            back=T
            for _ in range(3): back=turn((s,a),back,B,N)
            assert back==S
            # now ask the asker: whatever it answers, the question about the system has the matching answer
            for e in(0,1):
                U=ask(T,al,e,B,N);assert g in U and (0,0)==mul(mul((U[g],g),(U[al],al),N),(T[g^al],g^al),N)
        done+=1
    return done
print('3. a question put by an asker who is counted in is one act: the answer is held as a tie with the asker, the old fact as another tie; three more firings bring everything back. Tried:',joint(2,2,300)+joint(3,2,60))
print('ALL PASS')
