"""Assemble total production maps, scramble names, recover the questions
using monoid multiplication alone. Zero is the dropped target."""
from collections import deque
from random import Random
from occurrence import B
from pathlib import Path
import json

def make(n):
    V=range(1<<n)
    ident=bytes(V)
    def compose(f,g):
        return g.translate(f+bytes(256-len(f)))
    actors={x:bytes(x^y if B(x,y) else 0 for y in V) for x in V if x}
    known={ident}
    q=deque([ident])
    while q:
        f=q.popleft()
        for a in actors.values():
            g=compose(a,f)
            if g not in known:
                known.add(g);q.append(g)
    names=sorted(known)
    Random(n+15).shuffle(names)
    index={v:i for i,v in enumerate(names)}
    table=[[index[compose(f,g)] for g in names] for f in names]
    return names,actors,table

def recover(t):
    # No targets, dimensions, distinguished constants, or generators.
    I=range(len(t))
    units=[i for i in I if all(t[i][j]==t[j][i]==j for j in I)]
    zeros=[i for i in I if all(t[i][j]==t[j][i]==i for j in I)]
    one,=units
    zero,=zeros
    # A nonidempotent with a nonidentity factor outside its first two powers
    # cannot be in a maximal proper factor class. Verify the actual classes below.
    candidates={i for i in I if i!=one}
    for x in I:
        if x==one:continue
        for y,z in enumerate(t[x]):
            if y==one or z not in candidates:continue
            if x not in (z,t[z][z]) or y not in (z,t[z][z]):candidates.discard(z)
    letters=[a for a in candidates if t[a][a]!=a]
    assert set(letters)==candidates
    # Test all two-sided principal ideals using one-sided extensions.
    for a in letters:
        own={a,t[a][a]}
        assert t[t[a][a]][a]==a
        assert all(t[i][v] not in own and t[v][i] not in own for i in I if i not in own|{one} for v in I)
    generated={one}
    todo=[one]
    while todo:
        x=todo.pop()
        for a in letters:
            y=t[a][x]
            if y not in generated:
                generated.add(y);todo.append(y)
    assert len(generated)==len(t)
    hit={a:frozenset(b for b in letters if t[t[a][b]][a]==zero) for a in letters}
    rows={h:a for a,h in hit.items()}
    assert len(rows)==len(letters) and all(h for h in rows)
    plus={(a,b):rows.get(hit[a]^hit[b],zero) for a in letters for b in letters}
    def right(g):return frozenset(t[g])
    ideals={}
    for v in I:
        possible=frozenset(i for i in I if t[i][v]!=zero)
        assert ideals.setdefault(right(v),possible)==possible
    assert len(ideals)==len(set(ideals.values()))
    minimal_idem=[]
    for a in I:
        if t[a][a]!=a or a==zero:continue
        if not any(b not in (zero,a) and t[b][b]==b and t[a][b]==t[b][a]==b for b in I):
            minimal_idem.append(a)
    return zero,letters,hit,plus,len(ideals),minimal_idem

for n in (2,4):
    names,original,t=make(n)
    print('rank',n,'elements',len(names),'product entries',len(t)**2,flush=True)
    zero,letters,hit,plus,res,atoms=recover(t)
    keys={i:v for i,s in enumerate(names) for v in original if s==original[v]}
    assert set(letters)==set(keys)
    assert res=={2:8,4:242}[n]
    keys[zero]=0
    for a in letters:
        for b in letters:
            assert (b in hit[a])==B(keys[a],keys[b])
            assert keys[plus[a,b]]==keys[a]^keys[b]
    # Every recovered singleton filter acts at one original point.
    ids={a:next(i for i,x in enumerate(names[a]) if x) for a in atoms}
    assert len(ids)==len(letters) and set(ids.values())==set(original)
    for a in atoms:
        assert names[a][ids[a]]==ids[a] and sum(bool(u) for u in names[a])==1
    for v,f in enumerate(names):
        for point,x in ids.items():
            assert (t[v][point]!=zero)==bool(f[x])
            if f[x]:
                assert names[t[v][point]][x]==f[x]
                assert [ids[y] for y in atoms if t[y][t[v][point]]!=zero]==[f[x]]
    print('recovered',len(letters),'actors,',len(atoms),'singleton filters,',res,'residuals, every comparison, fusion and input-output entry')
    if n==2:Path('evidence/plane-monoid.json').write_text(json.dumps(dict(multiplication=t,zero=zero,letters=letters,atoms=atoms),separators=(',',':'))+'\n')
