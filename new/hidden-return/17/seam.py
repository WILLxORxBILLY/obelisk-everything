"""What must cross the receiver cut? Independently derive the full scalar menu."""
from pathlib import Path
import json, itertools, collections
from fractions import Fraction as F
def parity(d):return d.bit_count()%2
trips=list(itertools.combinations(range(5),3))
def mask(i,j,k):
    # 2^3 distinct sums iff the three restrictions are independent.
    w=0
    for t,S in enumerate(trips):
        m=sum(1<<x for x in S)
        w|=(len({u&m for u in (0,i,j,k,i^j,i^k,j^k,i^j^k)})==8)<<t
    return w
forms=json.load(open('data/reuse.json'))
good=forms['valid']
bad=[x for x,_ in forms['false']]
menu={}
for q in itertools.combinations(range(1,32),3):
    z=mask(*q)
    if z:menu.setdefault(z,q)
assert len(menu)==155
counts=collections.Counter((parity(q),sum(parity(q&x) for x in bad)) for q in menu)
assert counts=={(1,10):80,(0,8):60,(0,0):15}
P=[75,149,294,568]
assert all(x in menu for x in P+[1,62]) and 63 not in menu
assert all(not parity(a&x) for a in P for x in bad)
def case(join):
    wires={}
    for d in good+bad:
        word='';schedule=[]
        def ask(q):
            nonlocal word
            assert q in menu or (join and q==63)
            y=parity(q&d)
            if q==63:assert y==parity(1&d)^parity(62&d)
            schedule.append([q,y]);word+=str(y)
            return y
        for q in P:ask(q)
        if word!='0000':ask(1)
        elif join:
            if ask(63)==0:ask(1)
        else:ask(1);ask(62)
        for j,(q,y) in enumerate(schedule):
            node=wires.setdefault(word[:j],dict(ask=q,rows=[]))
            assert node['ask']==q
            node['rows'].append(d)
        label=d if d in good else 'reject'
        leaf=wires.setdefault(word,dict(stop=label,rows=[]))
        assert leaf['stop']==label
        leaf['rows'].append(d)
    leaves=[n for n in wires.values() if 'stop' in n]
    assert len(wires)==2*len(leaves)-1==(65 if join else 67)
    assert all(w[:-1] in wires for w in wires if w)
    assert all('stop' in n or all(w+b in wires for b in '01') for w,n in wires.items())
    # Record complete permutation gates and validate autonomous undo.
    names=sorted(wires,key=lambda s:(len(s),s));gates=[]
    for b in '01':
        D={names.index(w):names.index(w+b) for w in names if w+b in wires}
        for x in set(D)-set(D.values()):
            y=x
            while y in D:y=D[y]
            D[y]=x
        gate=[D.get(i,i) for i in range(len(names))]
        assert sorted(gate)==list(range(len(names)))
        gates.append(gate)
    for d in good+bad:
        v=0
        while 'ask' in (n:=wires[names[v]]):
            v=gates[parity(n['ask']&d)][v]
        assert d in n['rows']
        while v:
            w=names[v];v=gates[int(w[-1])].index(v)
            assert names[v]==w[:-1]
    score=F(sum(len(v['rows'])**2 for v in leaves),52**2)
    assert score==F(432 if join else 232,52**2)
    print('joined' if join else 'separate',len(names),'points, leaf collision',score)
    return dict(nodes=wires,gates=gates,order=names,score=str(score))
data={'panels':[case(False),case(True)],'menu':menu,'false':bad,'valid':good}
Path('data/seam.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
print('155 normalized questions verified. False-row one counts by parity',sorted(counts.items()))
