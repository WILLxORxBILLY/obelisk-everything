# midnight48.py -- own check of mid/CLAIMS.md. The runtime's model as four independent questions, each side a word in {None,0,1}^4. Coded apart.
from itertools import product, combinations
P=list(product((None,0,1),repeat=4)); R=range(4)
agree=lambda a,b:all(x is None or y is None or x==y for x,y in zip(a,b))
put=lambda a,q,v:a[:q]+(v,)+a[q+1:]
# 1. the local play, also where the two do not agree: a refused question is done with. Every order.
def play(a,b,done,k,ends):
    m=[(d,q) for d,s in ((1,a),(0,b)) for q in R if s[q] is not None and q not in done]
    if not m: ends.add((a,b,k)); return
    for d,q in m:
        v=(a if d else b)[q]; r=b if d else a
        if r[q] is not None and r[q]!=v: play(a,b,done|{q},k+1,ends)             # refused
        elif d: play(a,put(b,q,v),done|{q},k+1,ends)
        else: play(put(a,q,v),b,done|{q},k+1,ends)
for name,pairs in (('agree',[(a,b) for a in P for b in P if agree(a,b)]),('do not agree',[(a,b) for a in P for b in P if not agree(a,b)])):
    w=0; one=0
    for a,b in pairs:
        e=set(); play(a,b,frozenset(),0,e); w=max(w,max(k for *_,k in e)); one+=len({x[:2] for x in e})==1
    print(f'1. pairs that {name}: {len(pairs)} | one end in every order: {one} | most sends {w}')
# 2. the known rule: in which link records can A be sure? what B has sent so far
V={}
def go(a0,a,b,seq):
    V.setdefault((a0,seq),set()).add((a,b)); cr={q for _,q,_ in seq}
    for d,s in ((1,a),(0,b)):
        m=[q for q in R if s[q] is not None and q not in cr]
        if m: q=m[0]; go(a0,*((a,put(b,q,s[q])) if d else (put(a,q,s[q]),b)),seq+((d,q,s[q]),))
for a in P:
    for b in P:
        if agree(a,b): go(a,a,b,())
c={}; sure=0; tot=0
for (a0,seq),S in V.items():
    a=next(iter(S))[0]; cr={q for _,q,_ in seq}; fromB=sum(1 for d,_,_ in seq if not d)
    for q in R:
        if a[q] is not None and q not in cr:
            tot+=1; s=all(b[q] is None for _,b in S); sure+=s; x=c.setdefault(min(fromB,2),[0,0]); x[0]+=1; x[1]+=s
print('2. rule known: cases',tot,'| A is sure:',sure,'| by how many sends of B it has seen (0, 1, 2 or more): cases, sure',dict(sorted(c.items())))
# 3. the obligation of section 5: how many questions are open at the forced end?
h={}
for a in P:
    for b in P:
        if agree(a,b): k=sum(x is None and y is None for x,y in zip(a,b)); h[k]=h.get(k,0)+1
print('3. agreeing pairs by the number of questions still open at the forced end:',dict(sorted(h.items())))
