"""Writes the two fixtures of the whole run with signed words: Shared.obl (E, 22 actions, target 32, the axis 99 is its child) and Apart.obl (U, 24 actions, target 128, child 164). Text only; obelisk-lang decides. Agent-written, Jan 1, 2027."""
from functools import reduce
from pathlib import Path
J=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1
B=lambda x,y: par(reduce(lambda a,i:a^(J[i] if x>>i&1 else 0),range(8),0)&y)
BANK={'E':(1,2,4,8,16,32,64,128),'U':(14,13,11,7,16,32,64,128)}; H=(36,67,96,99,100)
def letters(tag):
    """eight letters for each grade: squares -1 for each resident, products by enact"""
    R=BANK[tag]; row=[sum((B(R[i],R[j]) if i>j else 1 if i==j else 0)<<j for j in range(8)) for i in range(8)]; out={}
    for m in range(256):
        g=h=0
        for i in range(8):
            if m>>i&1: g^=R[i]; h^=row[i]
        out[g]=''.join({(0,0):'I',(1,0):'X',(0,1):'Z',(1,1):'J'}[m>>i&1,h>>i&1] for i in range(8))
    return out
def write(name,tag,path,T,ax,child,turn,title):
    W=letters(tag); L=[]; w=L.append; k=0; bank=list(BANK[tag]); grades=set(bank); v=list(bank)
    for t,i,j in path:
        z=v[i]^v[j]
        if t=='b': v.append(z)
        else: v[j]=z
        grades.add(z)
    X=v[T]; A=[v[i] for i in ax]; g=X; run1=(0,1,2,3,None,3,0,1,2); run2=(0,1,2,3,None,3,2,1,0)
    for r in (run1,run2):
        g=X
        for i in r:
            if i is not None: g^=A[i]; grades.add(g)
        assert g==X
    six=(A[0],A[1],A[2])*2; g=X
    for a in six: assert B(a,g); g^=a; grades.add(g)
    assert g==X; grades.add(X^turn); names=sorted(grades|{1<<i for i in range(8)})
    w(f'# {title} Written by gen.py. Table: Origin 2b239121e, resident/route.py.'); w('model Run {\n  port ['+', '.join(f'p{n}' for n in names)+']\n  compare = ['+', '.join('['+', '.join(str(B(x,y)) for y in names)+']' for x in names)+']\n}')
    for n in names: w(f'word w{n} = word("{W[n]}")')
    w(f'word m{X} = word("-{W[X]}")'); w('case all = ['+', '.join(f'p{1<<i}' for i in range(8))+']'); w(f'zero = other(p{X}, p{X})'); w('read none = compare(zero, all)'); w('read nil = [0]')
    def zero(x,why,flag='prove'):
        nonlocal k; k+=1; w(f'# {why}'); w(f'read r{k} = compare({x}, all)'); w(f'{flag} force(none, 0, r{k}, 0)')
    def bit(x,val,why):
        nonlocal k; k+=1; w(f'# {why}'); w(f'read b{k} = [{x}]'); w(f'prove force(nil, 0, b{k}, {val})')
    w('# 1. the opening from the original eight'); v=list(bank); c=0
    for t,i,j in path:
        a,b=v[i],v[j]; z=a^b; c+=1
        if t=='s': w(f'c{c} = turn(p{a}, p{b})'); zero(f'other(c{c}, p{b})',f'{a} is silent to {b}: a turn leaves it'); zero(f'other(other(p{a}, p{b}), p{z})',f'the silent write is asked for: it gives {z}'); v[j]=z
        else:
            w(f'c{c} = turn(p{a}, p{b})'); zero(f'other(c{c}, p{z})',(f'{a} and {b} are other: their child {z}, both kept' if t=='b' else f'{a} hits {b}: {z}'))
            if t=='b': v.append(z)
            else: v[j]=z
    zero('other(other(other('+f'p{H[0]}, p{H[1]}), other(p{H[2]}, p{H[3]})), p{H[4]})','the five axes add up to nothing'); ps=child[1]; zero(f'other(other(p{ps[0]}, p{ps[1]}), p{child[0]})',f'the child {child[0]} and its makers add up to nothing')
    w('# 2. both routes: eight hits, the fifth axis refused, back at the start')
    def go(nm,r):
        t=f'p{X}'; g=X
        for q,i in enumerate(r):
            if i is None: w(f'{nm}e = turn(p{A[4]}, {t})'); zero(f'other({nm}e, {t})',f'{A[4]} is silent: refused'); continue
            w(f'{nm}{q} = turn(p{A[i]}, {t})'); g^=A[i]; t=f'{nm}{q}'; zero(f'other({t}, p{g})',f'{A[i]} hits: {g}')
    go('n',run1); go('q',run2)
    P=lambda l: reduce(lambda x,y:f'enact({x}, {y})',l); ww=lambda *a:[x if isinstance(x,str) else f'w{x}' for x in a]; other=ps[0] if ps[1]==X else ps[1]
    word=lambda s,r:[s]+[A[i] for i in r if i is not None]
    def read(target): k_=P(ww(child[0],*target,other)); return f'enact({k_}, "sign")'
    w('# 3. the one reading at the end: the child, the target of that moment and the other maker, multiplied. s0 is the same reading right after the birth')
    w(f's0 = {read([X])}'); w(f's1 = {read(word(X,run1))}'); w(f's2 = {read(word(X,run2))}'); bit('other(s0, s1)',1,'first route: a minus'); bit('other(s0, s2)',0,'second route: none')
    for q in (1,4,8): r=word(X,run2); mid=r[:q+1]; g=reduce(lambda a,b:a^b,mid); w(f'word n{g}_{q} = word("-{W[g]}")'); w(f'word i{g}_{q} = word("{W[g]}")'); w(f'f{q} = {read(r[:q+1]+[f"n{g}_{q}",f"i{g}_{q}"]+r[q+1:])}'); w(f'e{q} = {read(r[:q+1]+[f"i{g}_{q}",f"i{g}_{q}"]+r[q+1:])}'); bit(f'other(f{q}, e{q})',1,f'a sign put in by stealth after hit {q}: seen')
    w(f'sm = {read(["m"+str(X)])}'); w('# a stranger, or the thing as it was at the start, in the place of the target'); bit('other(s0, sm)',1,'a stranger of the other sign: seen'); bit('other(s0, s0)',0,'the thing as it was: reads none. On the first route that is not what the word foretells; on the second it is')
    w('# if target, child and all had the other sign from before the birth, nothing would be seen: that sign is a name'); w(f'word c{child[0]} = word("-{W[child[0]]}")'); w(f't1 = enact({P(ww("c"+str(child[0]),*word("m"+str(X),run1),other))}, "sign")'); bit('other(s1, t1)',0,'a sign put in before the fork: not seen')
    w('# 4. turning the minus back'); sq=lambda l:f'enact({P(ww(*l,X))}, "sign")'; w(f'a0 = {sq([X])}'); w(f'a1 = {sq(word(X,run1))}'); w(f'a2 = {sq(word(X,run1)+[turn,turn])}'); w(f'a6 = {sq(word(X,run1)+list(six))}'); bit('other(a0, a1)',1,'after the first route the target has the other sign'); bit('other(a0, a2)',0,f'two hits by {turn}, which is held, turn it back'); w(f'h1 = turn(p{turn}, p{X})'); zero(f'other(h1, p{X^turn})','the first is a hit'); w(f'h2 = turn(p{turn}, h1)'); zero(f'other(h2, p{X})','and the second'); bit('other(a0, a6)',0,'six hits by axes do it too')
    w('# 5. what comparing tells at the end: nothing of the route. The one reading does'); end=sorted(set(v))
    for i in range(8): w(f'read g{i} = [{B(1<<i,X)}, {B(1<<i,X)}]')
    w('read one = [s1, s2]'); w('read which = [0, 1]'); gs=', '.join(f'g{i}' for i in range(8)); w(f'refute covers([{gs}], which)'); w(f'prove covers([{gs}, one], which)')
    Path(__file__).with_name(name).write_text('\n'.join(L)+'\n')
write('Shared.obl','E',[('b',0,1),('s',6,8),('b',8,5),('h',0,1),('h',9,1),('h',1,2),('h',2,6)],5,(8,1,9,6,2),(99,(67,32)),16,'The whole run in 22 actions. Roster E. The axis 99 is the child of 67 and the target 32, and it is the witness.')
write('Apart.obl','U',[('b',0,1),('s',6,8),('h',8,5),('h',5,3),('h',3,6),('h',0,1),('h',5,1),('b',7,6)],7,(6,1,8,5,3),(164,(128,36)),14,'The whole run in 24 actions. Roster U. Target 128, the witness 164 is its child with the axis 36.')
