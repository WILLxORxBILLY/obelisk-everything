"""Dual-coordinate construction and exact verification of the 17 groups."""
from field import mul,trace,OMEGA,E,F
from pathlib import Path
import json,sys
if not __debug__: raise RuntimeError('assertions required')
def combine(x,base):
    z=0
    for k,b in enumerate(base):
        if x>>(2*k)&1:z^=b
    return z
def pack(x):return combine(x,E),combine(x>>1,F)
def B(x,y):
    return sum((x>>i&1)*(y>>(i^1)&1) for i in range(8))&1
def J(x):return ((x&51)<<2)^((x&204)>>2)^(x&204)
def mul_pair(s,t):return mul(s,t[0]),mul(s,t[1])
def det(t,u):return mul(t[0],u[1])^mul(t[1],u[0])
def check():
    q=range(16)
    X=range(256)
    assert E==[1,6,2,12] and F==[9,3,7,1]
    assert all({mul(x,y) for y in q}==set(q) for x in range(1,16))
    assert mul(OMEGA,OMEGA)==OMEGA^1
    assert all(trace(mul(E[i],F[j]))==int(i==j) for i in range(4) for j in range(4))
    assert all(trace(mul(9,a))==(a&1) for a in q)
    nine_inv=next(b for b in q if mul(9,b)==1)
    print('Absolute trace dual',F,'constant coefficient dual',[mul(nine_inv,f) for f in F])
    inverse={pack(x):x for x in X}
    assert len(inverse)==256
    assert all(pack(J(x))==mul_pair(OMEGA,pack(x)) for x in X)
    coords=[pack(x) for x in X]
    assert all(trace(det(coords[x],coords[y]))==B(x,y) for x in X for y in X)
    groups=[];bases=[];full=[]
    for s in range(17):
        def coord(a):return (a,mul(a,s)) if s<16 else (0,a)
        line=sorted(inverse[coord(x)] for x in q)
        base=[inverse[coord(a)] for a in E]
        assert base[1]==J(base[0]) and base[3]==J(base[2])
        span={0}
        for e in base: span |= {x^e for x in span}
        assert span==set(line)
        assert all(B(x,y)==0 and det(coords[x],coords[y])==0 for x in line for y in line)
        assert {y for y in X if all(B(x,y)==0 for x in line)}==set(line)
        triples=sorted({tuple(sorted([x,J(x),J(J(x))])) for x in line if x})
        assert len(triples)==5
        assert all(x^y==z and B(x,y)==0 for x,y,z in triples)
        assert sorted(x for t in triples for x in t)==line[1:]
        groups.append([list(t) for t in triples])
        bases.append(base);full.append(line[1:])
    assert sorted(x for g in groups for t in g for x in t)==list(range(1,256))
    S=sorted(t for g in groups for t in g)
    assert S==[sorted([x,J(x),J(J(x))]) for x in range(1,256) if x==min(x,J(x),J(J(x)))]
    if len(sys.argv)>1:
        p=Path(sys.argv[1])
        assert S==sorted(json.loads((p/'V.json').read_text())['0'])
        assert S==sorted(json.loads((p/'linear.json').read_text())['0']['triples'])
        print('PASS sibling certificate agreement')
    for name,table in [('groups',groups),('bases',bases),('lines',full)]:
        with open(name+'.json','w')as f:
            f.write('[\n'+',\n'.join('  '+json.dumps(row) for row in table)+'\n]\n')
    print('PASS 65536 alternating pairings, 256 operator images, 17 self-orthogonal lines, 85 triples')
if __name__=='__main__':check()
