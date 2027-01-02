"""What several witnesses can know. A witness is one started other pair, with meanings u, v, c = u + v (1, 2, 3) and neither (0).
Words are signed; each meaning squares to -1 and u*v = c (quaternions, step 64). See related/Two-witnesses.md. Plain Python."""
import itertools,functools
from fractions import Fraction as F
# one witness: product of meanings with its sign
QM={(1,2):(0,3),(2,3):(0,1),(3,1):(0,2),(2,1):(1,3),(3,2):(1,1),(1,3):(1,2)}
def m1(a,b):
    if a==0: return 0,b
    if b==0: return 0,a
    if a==b: return 1,0
    return QM[a,b]
def mul(P,Q):
    s=P[0]^Q[0];w=[]
    for a,b in zip(P[1],Q[1]): t,c=m1(a,b);s^=t;w.append(c)
    return s,tuple(w)
one=lambda *w:(0,tuple(w))
def other(a,b): return mul((0,a),(0,b))[0]!=mul((0,b),(0,a))[0]
def sq(a): return mul((0,a),(0,a))[0]                    # 1 = squares to -1 = acts
# 1. acting is odd, reading is even
for n in(1,2,3,4,5):
    for w in itertools.product(range(4),repeat=n): assert sq(w)!=sum(x>0 for x in w)%2
print('1. up to 5 witnesses: a word acts exactly when it touches an odd number of witnesses, and can be read exactly when it touches an even number')
# 2. two witnesses
R=[w for w in itertools.product(range(4),repeat=2) if any(w) and not sq(w)]
assert len(R)==9 and all(a and b for a,b in R)
print('2. two witnesses: 9 readable words, each one about both witnesses; none about one alone')
tri=[t for t in itertools.combinations(R,3) if all(not other(a,b) for a,b in itertools.combinations(t,2))]
assert not any(all(not other(a,b) for a,b in itertools.combinations(t,2)) for t in itertools.combinations(R,4))
assert all(sorted(a for a,_ in t)==[1,2,3]==sorted(b for _,b in t) for t in tri)
print('   largest silent sets:',len(tri),', each one matches the three meanings of one witness to the three of the other')
def perm_sign(p): return sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2
rule={}
for t in tri:
    p=tuple(b for a,b in sorted(t));s,w=mul(mul((0,t[0]),(0,t[1])),(0,t[2]));assert w==(0,0);rule[p]=s;assert s==perm_sign(p)
print('   product of the three answers: +1 for the 3 even matchings, -1 for the 3 odd ones')
ok=[a for a in itertools.product((0,1),repeat=9) if all(sum(a[R.index((i+1,p[i]))] for i in range(3))%2==s for p,s in rule.items())]
drop=[len([a for a in itertools.product((0,1),repeat=9) if all(sum(a[R.index((i+1,p[i]))] for i in range(3))%2==s for p,s in rule.items() if p!=d)]) for d in rule]
print('   fixed answers for all nine words at once:',len(ok),'; if any one of the six rules is dropped:',set(drop))
assert not ok
full=[(p,e) for p,s in rule.items() for e in itertools.product((0,1),repeat=3) if sum(e)%2==s]
det=lambda p,e:(-1)**(perm_sign(p)+sum(e))
assert len(full)==24 and all(det(p,e)==1 for p,e in full)
print('   complete knowledge:',len(full),'cases, and each is a rotation of three directions (determinant +1), never a mirror image')
# 3. forced readings when a complete matching is kept: traces of firings whose net move leaves the kept facts alone
W=[w for w in itertools.product(range(4),repeat=2) if any(w)];A=[w for w in W if sq(w)]
def fire(a,x): return mul((0,a),x) if other(a,x[1]) else x
def net(trace): return tuple(functools.reduce(lambda x,a:fire(a,x),trace,(0,w)) for w in R)
G={net(())};todo=list(G);step={a:net((a,)) for a in A}
idx={w:i for i,w in enumerate(R)}
while todo:                                               # every net move that firings can make, on the nine readable words
    g=todo.pop()
    for a in A:
        h=tuple((s^step[a][idx[w]][0],step[a][idx[w]][1]) for s,w in g)
        if h not in G: G.add(h);todo.append(h)
print('3. net moves that the six acting words can make on the nine readable words:',len(G))
for p,e in full:
    kept=[(i+1,p[i]) for i in range(3)]
    H=[g for g in G if all(g[idx[k]]==(0,k) for k in kept)]
    flipped={w for w in R if any(g[idx[w]]==(1,w) for g in H)}
    assert flipped==set(R)-set(kept)
print('   for each of the 24 complete matchings, net moves that leave the three kept facts alone send each of the other six to its opposite: they read 0')
one_side={net(t) for a in A for t in((a,),(a,a)) }
assert not any(all(g[idx[(i+1,p[i])]]==(0,(i+1,p[i])) for i in range(3)) and g!=net(()) for g in one_side for p,e in full)
print('   no single actor, fired once or twice, leaves them alone: it takes a firing on each side')
best=max(x*y+x*Y+X*y-X*Y for x,X,y,Y in itertools.product((1,-1),repeat=4))
E=lambda a,b:F(sum(p*q for p,q in zip(a,b)))
a,A=(1,0,0),(0,0,1);b,Bb=(F(4,5),0,F(3,5)),(F(4,5),0,F(-3,5))
print('   Bell test: answers carried by each witness give at most',best,'; the forced reading with whole numbers 3, 4, 5 gives',E(a,b)+E(a,Bb)+E(A,b)-E(A,Bb))
# 4. how many facts can be held: n witnesses, k disclosures
import random
pc=lambda x:bin(x).count('1')
class World:
    def __init__(s): s.G=[0b10,0b01]
    def add(s,row):
        k=len(s.G)
        for i in range(k):
            if row>>i&1: s.G[i]|=1<<k
        s.G.append(row)
    def B(s,u,v):
        r=0
        for i,g in enumerate(s.G):
            if u>>i&1: r^=pc(g&v)&1
        return r
    def row(s,m): return sum(s.B(1<<i,m)<<i for i in range(len(s.G)))
    def q(s,u): return (pc(u)+sum(pc(g&u&((1<<i)-1)) for i,g in enumerate(s.G) if u>>i&1))&1
    def reach(s):
        st=[1<<i for i in range(len(s.G))];S=set(st);todo=list(st)
        while todo:
            a=todo.pop()
            for x in list(S):
                if a^x not in S and s.B(a,x): S.add(a^x);todo.append(a^x)
        return S
    def disclose(s,m,extra):
        assert pc(extra&m)%2==0          # W is silent to m
        s.add(s.row(m));k=len(s.G);s.add(1<<(k-1)|(extra&((1<<(k-1))-1)))
    def fresh_pair(s): s.add(0);s.add(1<<(len(s.G)-1))
rng=random.Random(3)
def most(w):
    N=2**len(w.G);read=[u for u in range(1,N) if not w.q(u)];best=0;todo=[((),{0})]
    while todo:
        S,sp=todo.pop();best=max(best,len(S))
        nx=[r for r in read if r not in sp and all(not w.B(r,s) for s in S)]
        for r in rng.sample(nx,min(3,len(nx))): todo.append((S+(r,),sp|{x^r for x in sp}))
    return best
for n in(1,2,3,4):
    for k in(0,1,2):
        if n+k>5: continue
        w=World()
        for _ in range(n-1): w.fresh_pair()
        for _ in range(k):
            m=rng.choice(sorted(w.reach()))
            while True:
                e=rng.getrandbits(len(w.G))
                if pc(e&m)%2==0: w.disclose(m,e);break
        assert most(w)==k+2*(n//2),(n,k,most(w))
print('4. facts that can be held together = disclosures + 2 x (pairs of witnesses), for 1 to 4 witnesses and up to 2 disclosures')
# 5. each witness keeps one item: are the two i's the same way round?
J=(1,0),(0,1);JJ=mul((0,J[0]),(0,J[1]));assert not sq(JJ[1]) and sq(J[0]) and sq(J[1])
act=[a for a in W if sq(a) and not other(a,J[0]) and not other(a,J[1])]
assert not any(other(a,JJ[1]) for a in act)
print('5. each witness keeps its own i: the word i1*i2 can be read as +1 or -1, and no actor that leaves both alone can change it')
print('ALL PASS')
