# attack on two joints of closure/midnight/MIDNIGHT-FOUNDATION.md (parts 9 and section 5). Own code: nothing is imported from that folder.
from itertools import combinations, product
# the runtime's model: 16 functions, 4 questions, 81 supports that are products
X=range(16); Q=range(4); ask=lambda q,x:x>>q&1
P=[frozenset(x for x in X if all(v is None or ask(q,x)==v for q,v in enumerate(p))) for p in product((None,0,1),repeat=4)]
K=lambda U:frozenset(q for q in Q if len({ask(q,x) for x in U})==1); val=lambda U,q:ask(q,min(U)); cut=lambda R,q,v:frozenset(x for x in R if ask(q,x)==v)
AG=[(a,b) for a in P for b in P if a&b]
def end(a,b):                                                 # the forced end: send until nothing is productive
    while True:
        m=[(1,q) for q in K(a)-K(b)]+[(0,q) for q in K(b)-K(a)]
        if not m: return a,b
        d,q=m[0]; a,b=(a,cut(b,q,val(a,q))) if d else (cut(a,q,val(b,q)),b)
# 1. completion from the own past, with NO reply bit and NO test of productivity: a side sends a question it forces that has not yet crossed the link. Every order.
worst=0; n=0
def play(a,b,crossed,k,goal):
    global worst,n
    m=[(1,q) for q in K(a)-crossed]+[(0,q) for q in K(b)-crossed]
    if not m: assert (a,b)==goal; worst=max(worst,k); n+=1; return
    for d,q in m: play(*((a,cut(b,q,val(a,q))) if d else (cut(a,q,val(b,q)),b)),crossed|{q},k+1,goal)
for a,b in AG: play(a,b,frozenset(),0,end(a,b))
print(f'1. agreeing pairs {len(AG)} | each side sends what it forces and what has not crossed yet, in every order ({n} runs): all reach the forced end | most sends {worst} | reply bits used 0')
# 2. part 9 again: no rule on who sends what. Then the same with a rule that is known: whoever sends, sends the least question it forces that has not crossed (D7: "a fixed, specified tie-break")
def views(rule):
    V={}
    def go(a0,a,b,seq):
        V.setdefault((a0,seq),set()).add((a,b)); cr={q for _,q,_ in seq}
        for d,U in ((1,a),(0,b)):
            m=sorted(K(U)-cr)
            for q in (m[:1] if rule else m): go(a0,*((a,cut(b,q,val(a,q))) if d else (cut(a,q,val(b,q)),b)),seq+((d,q,val(U,q)),))
    for a,b in AG: go(a,a,b,())
    c={'Is':0,'Isnt':0,'Both':0}; some=0
    for (a0,seq),S in V.items():
        cr={q for _,q,_ in seq}; a=next(iter(S))[0]; assert all(s[0]==a for s in S); hit=False
        for q in K(a)-cr:
            w={q not in K(b) for _,b in S}; f='Both' if len(w)==2 else 'Is' if True in w else 'Isnt'; c[f]+=1; hit|=f=='Is'
        some+=hit
    return len(V),c,some
for rule in (0,1):
    v,c,s=views(rule); print('2.','least question first, and A knows it' if rule else 'no rule on who sends what         ',f'| states of A with its link record {v} | Force on "sending q is productive", q forced and not yet crossed: {c} | states in which A can certify one: {s}')
# 3. other questions: three bits, all seven parities, all 255 supports. Is the number of labels (forced, not yet exchanged) + 1?
X3=range(8); Q3=range(1,8); par=lambda q,x:bin(q&x).count('1')&1
U3=[frozenset(x for x in X3 if s>>x&1) for s in range(1,256)]; K3={U:frozenset(q for q in Q3 if len({par(q,x) for x in U})==1) for U in U3}
def span(S):
    r={0}
    for q in S: r|={q^t for t in r}
    return r
def rank(S): return len(bin(len(span(S))))-3
chk=bad=never=crossbad=0; first=None; seen=set()
for A in U3:
    ka=sorted(K3[A]); x0=min(A)
    for r in range(len(ka)+1):
        for H in combinations(ka,r):
            fam=[B for B in U3 if B&A and all(q in K3[B] for q in H)]; D=[q for q in ka if q not in H]; chk+=1
            for q in D:
                w={q not in K3[B] for B in fam}; never+=w=={True}; crossbad+=(w=={False})!=(q in span(H))
            fs={frozenset(q for q in D if q in K3[B]) for B in fam}        # what of D a partner has already
            k=next(k for k in range(len(D)+2) if any(all(any(q not in f for q in T) for f in fs if len(f)<len(D)) for T in combinations(D,k)))+1
            want=rank(ka)-rank(H)+1
            assert k==want
            if k!=len(D)+1: bad+=1; first=first or (sorted(A),H,len(D)+1,k)
print(f'3. three bits, seven parities, 255 supports: {chk} states | never "Is": {never==0} | "Isnt" just for what follows from what has crossed: {crossbad==0} | least number of labels = (rank of what A forces) - (rank of what has crossed) + 1 in all; this is not (forced, not yet exchanged) + 1 in {bad} | first: support {first[0]}, crossed {first[1]}: {first[2]} said, {first[3]} needed')
# 4. "a one-bit addition works exactly when it is the open question itself": how many questions are still open at the forced end, where not all four are forced?
c={}
for a,b in AG:
    e=end(a,b); o=4-len(K(e[0])); assert K(e[0])==K(e[1]) and e[0]==e[1]; c[o]=c.get(o,0)+1
print('4. agreeing pairs by the number of questions still open at the forced end:',dict(sorted(c.items())),'| unmet',sum(v for k,v in c.items() if k),'| of these with more than one open question',sum(v for k,v in c.items() if k>1))
# 5. before B has sent anything, can A be sure, with the rule known?
V={}
def first(a0,a,b,seq):
    V.setdefault((a0,seq),set()).add((a,b)); cr={q for _,q,_ in seq}
    for d,U in ((1,a),(0,b)):
        for q in sorted(K(U)-cr)[:1]: first(a0,*((a,cut(b,q,val(a,q))) if d else (cut(a,q,val(b,q)),b)),seq+((d,q,val(U,q)),))
for a,b in AG: first(a,a,b,())
n=i=0
for (a0,seq),S in V.items():
    if all(d for d,_,_ in seq):
        cr={q for _,q,_ in seq}
        for q in K(next(iter(S))[0])-cr: n+=1; i+={q not in K(b) for _,b in S}=={True}
print(f'5. least question first, known, and B has sent nothing yet: A is sure in {i} of {n} cases')
