# Agent-written, 2026-12-28. Checks for "The full state is F22's state" (DERIVATION step 31; checks/Futures.lean). Own code.
# Charges on n wires as two bit masks: x (swap) and z (mark). Obl's `left` is the sign of putting u left of v: parity(u.z & v.x).
# `other` is left both ways; the own change is left of u with itself. A word acts on a table of 2^n whole-number amounts:
# on each wire, the mark first, then the swap.
import random
from math import gcd
pc=lambda a:bin(a).count('1')
left=lambda u,v:pc(u[1]&v[0])&1
B=lambda u,v:left(u,v)^left(v,u)
own=lambda u:left(u,u)
add=lambda u,v:(u[0]^v[0],u[1]^v[1])
def word(u,f):
    g=[0]*len(f)
    for k,a in enumerate(f):
        if a: g[k^u[0]]+=-a if pc(k&u[1])&1 else a
    return g
def clean(f):
    d=0
    for a in f: d=gcd(d,a)
    f=[a//d for a in f]; s=next(a for a in f if a); return tuple(a if s>0 else -a for a in f)
dot=lambda f,g:sum(a*b for a,b in zip(f,g))
def law(st,c,r):  # step 31's law with the reply r (Futures.next)
    F=dict(st); G={}
    for v,s in F.items():
        if not B(v,c): G[v]=s; G[add(v,c)]=s^r^left(v,c)
    return frozenset(G.items())
def start(n): return frozenset((((0,z),0) for z in range(1<<n)))
def questions(n): return [(x,z) for x in range(1<<n) for z in range(1<<n) if (x,z)!=(0,0) and own((x,z))==0]
# 1. along random histories, the state with replies and the real table agree, every step
random.seed(3); ok=okfree=True; steps=0
for n in (1,2,3,4):
    Q=questions(n)
    for _ in range(25):
        st=start(n); f=[0]*(1<<n); f[0]=1
        for _ in range(15):
            c=random.choice(Q); F=dict(st)
            r=F[c] if c in F else random.randint(0,1)
            okfree&=(c in F) or dot(f,word(c,f))==0
            g=word(c,f); f=clean([a+(-b if r else b) for a,b in zip(f,g)]); st=law(st,c,r); steps+=1
            F=dict(st)
            ok&=len(F)==1<<n and all(word(v,f)==([-a for a in f] if s else list(f)) for v,s in F.items())
print(steps,'steps on 1 to 4 wires: every forced charge forced in the table with its reply, every free one exactly balanced:',ok and okfree)
# 2. the state is F22's: reach every state from the start, both replies when free. Same state, same table; different
#    states, different tables. J is a turn, not a question, so these are the real states: 2^n (1+1)(2+1)(4+1)...(2^(n-1)+1)
for n in (1,2,3):
    Q=questions(n); s0=start(n); f0=[0]*(1<<n); f0[0]=1; seen={s0:clean(f0)}; todo=[s0]
    while todo:
        st=todo.pop(); f=seen[st]; F=dict(st)
        for c in Q:
            for r in ([F[c]] if c in F else [0,1]):
                g=word(c,f); h=clean([a+(-b if r else b) for a,b in zip(f,g)]); t=law(st,c,r)
                if t in seen: assert seen[t]==h,'same state, different table'
                else: seen[t]=h; todo.append(t)
    want=2**n
    for k in range(1,n+1): want*=2**(k-1)+1
    S=list(seen); pairs=[(a,b) for a in S for b in S if a!=b] if n<3 else [tuple(random.sample(S,2)) for _ in range(3000)]
    apart=lambda a,b:any((c in a)!=(c in b) or a[c]!=b[c] for c in Q if c in a or c in b)
    print(f'{n} wires: {len(seen)} states reached (expected {want}); different states give different tables:',
          len(set(seen.values()))==len(seen),f'| told apart by one question, {len(pairs)} pairs:',
          all(apart(dict(a),dict(b)) for a,b in pairs))
