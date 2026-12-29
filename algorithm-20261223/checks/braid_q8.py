"""The braid word (DICTIONARY.md row 13) on the record's own example (Dec 29, mine). Read-only; prints only.
The example 1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl
has ports a, b with compare = [[0, 1], [1, 0]], c = other(a, b), register [a, a, b] and steps [0, 1, 1, 0, 1, 1].
B and the turn are built from other (XOR) and change (AND) only. Checks: (1) the passage is unique, T_y T_a = T_a T_x
only for y = T_a(x), on the two-port space and on four ports; (2) the example's P^2 maps [a, a, b] to [c, c, b];
(3) the group the two braid moves generate on 3 places, and the group P and one conjugate generate."""
import itertools
from collections import Counter
def other(u,v): return tuple(x^y for x,y in zip(u,v))
def change(u,v): return tuple(x&y for x,y in zip(u,v))
def space(m):
    M=[[0]*m for _ in range(m)]
    for i in range(0,m,2): M[i][i+1]=M[i+1][i]=1
    V=list(itertools.product((0,1),repeat=m))
    def B(u,v):
        s=0
        for i in range(m):
            for j in range(m): s^=change((u[i],),(change((M[i][j],),(v[j],))[0],))[0]
        return s
    def T(a,x): return other(x,a) if B(a,x) else x
    return V,B,T
for m in (2,4):
    V,B,T=space(m); bad=0
    for a in V:
        for x in V:
            ys=[y for y in V if all(T(y,T(a,v))==T(a,T(x,v)) for v in V)]
            if ys!=[T(a,x)]: bad+=1
    print(f"{m} ports: pairs (a, x) where y = T_a(x) is not the only y with T_y T_a = T_a T_x: {bad} of {len(V)**2}")
V,B,T=space(2)
a,b=(1,0),(0,1); c=other(a,b)
def s(i,r):
    r=list(r); r[i],r[i+1]=T(r[i],r[i+1]),r[i]; return tuple(r)
def run(steps,r):
    for i in steps: r=s(i,r)
    return r
start=(a,a,b)
print("braid([a, a, b], [0, 1, 1, 0, 1, 1]) == [c, c, b]:",run([0,1,1,0,1,1],start)==(c,c,b))
orb={start}; st=[start]
while st:
    e=st.pop()
    for i in (0,1):
        f=s(i,e)
        if f not in orb: orb.add(f); st.append(f)
ol=sorted(orb); oi={d:i for i,d in enumerate(ol)}; e=tuple(range(len(ol)))
def perm(steps): return tuple(oi[run(steps,d)] for d in ol)
def mul(p,q): return tuple(p[q[i]] for i in range(len(q)))
def inv(p):
    r=[0]*len(p)
    for i,j in enumerate(p): r[j]=i
    return tuple(r)
def gen(gs):
    H={e}; fr=[e]
    while fr:
        nf=[]
        for p in fr:
            for g in gs:
                h=mul(g,p)
                if h not in H: H.add(h); nf.append(h)
        fr=nf
    return H
def order(p):
    q=p; k=1
    while q!=e: q=mul(p,q); k+=1
    return k
G=gen([perm([0]),perm([1])])
print("registers reachable from [a, a, b]:",len(ol),"| group of the two braid moves: order",len(G),
      "| element orders",dict(sorted(Counter(order(p) for p in G).items())))
P=perm([0,1,1]); s0=perm([0])
Q=gen([P,mul(mul(s0,P),inv(s0))])
print("P = steps [0, 1, 1]: order",order(P),"| P^2 commutes with the whole group:",all(mul(mul(P,P),g)==mul(g,mul(P,P)) for g in G))
print("P and sigma0 P sigma0^-1 generate: order",len(Q),"| element orders",dict(sorted(Counter(order(p) for p in Q).items())),
      "| normal in the move group:",all(mul(mul(g,q),inv(g)) in Q for g in G for q in Q))
