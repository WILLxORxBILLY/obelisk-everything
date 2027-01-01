"""Install the exact quartet by conjugating both prior mount scripts."""
from itertools import product
from functools import reduce
from operator import xor
import json
from pathlib import Path
B=(22,41,73,134,97,146,148,104)
def bit(x,y):return (x&y).bit_count()%2
def lin(A,u):return reduce(xor,(a for i,a in enumerate(A) if u>>i&1),0)
def dot(x,y):return bit(lin(B,x),y)
D=[lin(B,x)for x in range(256)]
def b(x,y):return bit(D[x],y)
def q(x):return ((x.bit_count()+sum(bit(B[i]&((1<<i)-1),x) for i in range(8) if x>>i&1))%2)
def span(xs):
    s={0}
    for x in xs:s|={x^i for i in s}
    return s
rosters={'E':[1,2,4,8,16,32,64,128],'U':[14,13,11,7,16,32,64,128]}
M=[63,94,97,104,134,176,185,209,216,238]
edges=[(x,y)for x in M for y in M if x<y and b(x,y)]
def name(k,x,y):return f'{k}-{x}-{y}'
def dump(f,o):Path('data',f+'.json').write_text(json.dumps(o,separators=(',',':'))+'\n')
def turn(x,y):return y^(x*b(x,y))
def lift(v):
    # Spell transvections by conjugating basis turns.
    d={x:[i]for i,x in enumerate(v)}
    L=list(d)
    for x in L:
        for i,y in enumerate(v):
            z=turn(y,x)
            if z not in d:
                d[z]=[i]+d[x]+[i]
                L.append(z)
    assert len(L)==120
    return d
def actions():
    start=(63,94);L=[start];out={start:[]}
    for pair in L:
        for r in M:
            z=tuple(turn(r,k)for k in pair)
            if z not in out:L.append(z);out[z]=out[pair]+[r]
    assert len(out)==60
    return out
def mounts():
    out={}
    for k,v in rosters.items():
        d=lift(v)
        h=json.load(open('../21/data/install.json'))[k]
        for (x,y),shifts in actions().items():
            if x>y:continue
            word=sum([d[r] for r in shifts],[])
            grades=v.copy();moves=[]
            for i in reversed(word):
                for j in range(8):
                    if b(grades[i],grades[j]):
                        moves.append([i,j])
                        grades[j]^=grades[i]
            for i,j in h['steps']:
                assert b(grades[i],grades[j])
                moves.append([i,j])
                grades[j]^=grades[i]
            order=h['order'][:4]
            assert [grades[t]for t in order]==[36^x,100^x,100^y,7]
            assert len(span(grades))==256
            out[name(k,x,y)]=dict(initial=v,steps=moves,installed=grades,order=order,shifts=shifts)
    return out
if __name__=='__main__':
    out=mounts()
    assert len(out)==60
    dump('mount',out)
    print('Two verified mounts for each of the 30 incident pairs, maximum',max(len(v['steps']) for v in out.values()))
