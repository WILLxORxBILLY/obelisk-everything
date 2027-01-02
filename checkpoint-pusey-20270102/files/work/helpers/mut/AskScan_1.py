"""A change is a question and its answer. See related/Question-and-answer.md. Plain Python.
n witnesses; a word is 2 bits for each witness, packed in one number: 00 neither, 01 u, 10 v, 11 c = u*v. Signs are quaternion signs."""
import itertools,random
from collections import Counter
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
rng=random.Random(11)
for n in(2,3,4,5):
    B,size=setup(n);F=full_sets(n);read=[a for a in range(1,4**n) if size(a)%2==0];acts=[a for a in range(1,4**n) if size(a)%2]
    N=Counter();s0=len(F[0]).bit_length()-1
    for _ in range({2:200,3:200,4:60,5:12}[n]):
        sp=rng.choice(F);g=[];s={0}
        for x in sp:
            if x not in s: g.append((rng.getrandbits(1),x));s|={x^y for y in s}
        S=fill(g,n);assert set(S)==set(sp)
        for q in (read if n<4 else rng.sample(read,20)):
            if q in S:                           # a question whose answer is held changes nothing
                assert ask(S,q,S[q],B,n)==S;N['already held']+=1;continue
            gone=[x for x in S if B(x,q)];assert len(gone)==len(S)//2      # one independent fact goes
            new=[ask(S,q,e,B,n) for e in(0,1)]
            assert all(len(T)==len(S) and all(T[x]==S[x] for x in S if not B(x,q)) for T in new)
            f=gone[0]                            # any held fact that goes
            first=mul((0,q),(S[f],f),n);second=mul((S[f],f),(0,q),n)
            assert first!=(second[0]^1,second[1]) and size(first[1])%2   # the same acting word, opposite signs
            assert turn(first,S,B,n)==new[0] and turn(second,S,B,n)==new[1]
            back={ask(new[0],f,e,B,n)[f] for e in(0,1)};assert back=={0,1};N['trades one fact']+=1
        # acts that change no held fact, and what they do to questions
        still=[a for a in acts if not any(B(a,x) for x in S)]
        assert len(still)==(3*len(S) if n%2 else 0)
        if n%2:
            for q in rng.sample([r for r in read if r not in S],3):
                same=[r for r in read if r not in S and all(B(r,x)==B(q,x) for x in S)]
                K=[x for x in S if not B(x,q)];cls=lambda r:min(r^k for k in K)
                orbit={cls(q)};todo=[q]
                while todo:
                    r=todo.pop()
                    for a in still:
                        t=r^a if B(a,r) else r
                        assert [B(t,x) for x in S]==[B(r,x) for x in S]
                        if cls(t) not in orbit: orbit.add(cls(t));todo.append(t)
                assert orbit=={cls(r) for r in same} and len(orbit)==4
    # learning from nothing: free until full
    S={0:0};k=0
    while True:
        free=[r for r in read if r not in S and not any(B(r,x) for x in S)]
        if not free: break
        S=fill([(S[x],x) for x in S]+[(rng.getrandbits(1),rng.choice(free))],n);k+=1
    assert k==s0
    print(f'{n} witnesses: {dict(N)}; the two orders of old fact and question give the two answers; acts that change no held fact: '+('one witness worth, and they carry the question to each of the four that let the same fact go' if n%2 else 'none')+f'; from nothing, {k} answers are free, then each new one costs one')
print('ALL PASS')
