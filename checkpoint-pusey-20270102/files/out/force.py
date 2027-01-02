import itertools
sq=[['ZI','IZ','ZZ'],['IX','XI','XX'],['ZX','XZ','YY']]  # rows: A1 A2 A1A2 / B2 B1 .. / A1B2 B1A2 ..
w=[x for r in sq for x in r]
cons=[(r,0) for r in sq]+[([sq[i][j] for i in range(3)],0 if j<2 else 1) for j in range(3)]
def worlds(cs):
    out=[]
    for b in itertools.product((0,1),repeat=9):
        d=dict(zip(w,b))
        if all(sum(d[x] for x in c)%2==s for c,s in cs): out.append(d)
    return out
def force(ws,q):
    s={d[q] for d in ws}
    return {frozenset():'neither (no world)',frozenset({1}):'forced -1',frozenset({0}):'forced +1',frozenset({0,1}):'free'}[frozenset(s)]
print('signed: worlds =',len(worlds(cons)),'| Force on any word:',{force(worlds(cons),q) for q in w})
print('drop any one of the six lines: worlds =',[len(worlds([c for j,c in enumerate(cons) if j!=i])) for i in range(6)])
un=[(c,0) for c,_ in cons]; print('unsigned (toy) products: worlds =',len(worlds(un)),'| Force:',{force(worlds(un),q) for q in w})
# PBR: a state shared by is/both on each side fixes the first two rows' free words to +1
known={q:0 for q in('ZI','IZ','XI','IX')}
ws=[d for d in worlds([cons[0],cons[1],cons[3],cons[4]]) if all(d[q]==v for q,v in known.items())]
print('shared record is&both on both cells:',{q:force(ws,q) for q in('ZZ','XX','ZX','XZ')})
for i,n in((2,'ZX*XZ line'),(5,'ZZ*XX line')):
    k=[d for d in ws if all(sum(d[x] for x in c)%2==s for c,s in[cons[i]])]; print('  through the',n,': YY',force(k,'YY'))
# where the sign gets in: same four distinctions, same two swaps, on four hidden points
D={'is':{1,2},'isnot':{3,4},'both':{1,3},'neither':{2,4}}
S1={1:3,3:1,2:4,4:2}; S2={1:2,2:1,3:4,4:3}
act=lambda S,s:next(n for n,v in D.items() if v=={S[i] for i in s})
print('S1:',{n:act(S1,v) for n,v in D.items()});print('S2:',{n:act(S2,v) for n,v in D.items()})
print('S1,S2 commute on the hidden points (no sign):',all(S1[S2[i]]==S2[S1[i]] for i in D['is']|D['isnot']))
