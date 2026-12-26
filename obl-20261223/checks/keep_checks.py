# Agent-written, 2026-12-26. What a state must keep, for questions that other alone can make. Own code, no libraries, a few seconds.
# A state is the set of questions it has answers to, closed under other. Two states are one when no answers that can still
# come tell them apart (F22; Interface.lean in v6). What comes is taken to be true. Partition refinement finds the classes.
import itertools
def subspaces(n):
    S={frozenset({0})}; todo=[frozenset({0})]
    while todo:
        v=todo.pop()
        for l in range(1,2**n):
            if l not in v:
                w=frozenset(v|{x^l for x in v})
                if w not in S: S.add(w); todo.append(w)
    return S
add=lambda v,l:v if l in v else frozenset(v|{x^l for x in v})
def span(ls):
    v=frozenset({0})
    for l in ls: v=add(v,l)
    return v
def classes(S,L,q):
    S=list(S); c={s:q in s for s in S}
    while True:
        new={s:(c[s],tuple(c[add(s,l)] for l in L)) for s in S}; m={}; new={s:m.setdefault(x,len(m)) for s,x in new.items()}
        if len(set(new.values()))==len(set(c.values())): return new
        c=new
for n in (1,2,3,4):
    S=subspaces(n); q=1; op=[s for s in S if q not in s]; c=classes(S,range(1,2**n),q)
    print('outputs',n,'states',len(S),'open',len(op),'classes',len(set(c.values())),'(open + 1)',len(op)+1==len(set(c.values())))

def keep(v,q,L):
    if q in v: return 'has it'
    if q not in span(list(v)+list(L)): return 'can not be had'
    return v&span([q]+list(L))
def test(n,Ls):
    S=subspaces(n); safe=exact=tot=0
    for L in Ls:
        for q in range(1,2**n):
            c=classes(S,L,q)
            for a,b in itertools.combinations(S,2):
                k=keep(a,q,L)==keep(b,q,L); same=c[a]==c[b]; tot+=1; safe+=k and not same; exact+=same and not k
    return tot,safe,exact
for n in (2,3): print('any set of answers can come: outputs',n,'pairs, not safe, kept too much',test(n,[L for r in range(0,2**n) for L in itertools.combinations(range(1,2**n),r)]))
for n in (2,3,4): print('closed under other:         outputs',n,'pairs, not safe, kept too much',test(n,[tuple(x for x in u if x) for u in subspaces(n)] if n<4 else [tuple(x for x in u if x) for u in list(subspaces(n))[::4]]))
