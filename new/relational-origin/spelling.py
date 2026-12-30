"""Direct enumeration by partial map, not by a proposed classification."""
from occurrence import B,turn
from itertools import product
from collections import Counter, defaultdict
from pathlib import Path
import json

def vactor(a,n):
    return bytes(x^a if B(x,a) else 0 for x in range(1<<n))+bytes(256-(1<<n))

def alternative(w):
    a,b,c=w
    if a==b:return (c,turn(c,a),turn(c,a))
    if b==c:return (turn(a,c),turn(a,c),a)
    if not B(a,b):return b,a,c
    if not B(b,c):return a,c,b
    return a^b,b,b^c

def test(n,depth):
    V=range(1<<n);P=range(1,1<<n)
    ident=bytes(V)
    moves=[vactor(a,n) for a in V]
    def evaluate(w):
        t=ident
        for a in w:t=t.translate(moves[a])
        return t
    count=Counter()
    for w in product(P,repeat=3):
        if len(set(w))==1:continue
        other=alternative(w)
        assert w!=other and 0 not in other
        m=evaluate(w)
        assert m==evaluate(other)
        count[bool(any(m))]+=1
    print('rank',n,'mixed triples by feasible',dict(count))
    if not depth:return
    layers=[];D={ident:1}
    for l in range(1,depth+1):
        E=Counter()
        for t,cnt in D.items():
            for a in P:E[t.translate(moves[a])]+=cnt
        E.pop(bytes(1<<n),None)
        assert sum(c*sum(map(bool,t)) for t,c in E.items())==len(P)*(1<<(n-1))**l
        summary={}
        for r in range(1,n+1):
            counts=[c for t,c in E.items() if sum(map(bool,t))==1<<(n-r)]
            if not counts:continue
            if r==1:assert counts==[1]*len(P)
            if r>1 and l>=3:assert min(counts)>=2
            if l>=2*r+4:assert min(counts)>=2**((r-1)*(l-2*r-4))
            summary[r]=[len(counts),str(min(counts)),str(max(counts)),str(sum(counts))]
        if l==2:
            singles={t for t,c in E.items() if c==1}
            assert singles=={evaluate((a,b)) for a,b in product(P,repeat=2) if a==b or B(a,b)}
        if l in (1,2,3,4,8,16,32):
            print('length',l,'effects',len(E),'words',sum(E.values()),'singletons',sum(c==1 for c in E.values()))
        layers.append(summary);D=E
    Path(f'evidence/spellings-{n}.json').write_text(json.dumps(layers,separators=(',',':'))+'\n')

def native():
    base=Path('Return.obl').read_text().split('case oncea =')[0].splitlines()[1:]
    names=base[-1].split('[')[1].split(']')[0].split(',')
    lines=[s.replace('model Return','model Respell') for s in base]
    lines+=['read zero = other(compare(a,start),compare(a,start))']
    for k,w in enumerate([(1,1,2),(1,2,2),(1,4,6),(2,1,4),(1,2,5),(1,2,7),(1,2,3)]):
        for side,word in [('left',w),('right',alternative(w))]:
            def spell(s):
                for a in word:s=f'produce({names[a]},{s})'
                return s
            lines.append(f'case {side}{k} = ['+','.join(map(spell,names))+']')
        for p in 'abcd':
            lines.append(f'prove force(zero,0,other(compare({p},left{k}),compare({p},right{k})),0)')
    Path('Respell.obl').write_text('\n'.join(lines)+'\n')
if __name__=='__main__':
    test(2,32);test(4,32);test(6,0);native()
