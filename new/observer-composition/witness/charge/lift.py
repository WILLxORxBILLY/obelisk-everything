"""Build and check the 8+14 lift. Mask layout x4 y4 u6 v6 s1 r1."""
from functools import lru_cache
from itertools import product
from pathlib import Path
import hashlib
import json
import os
import subprocess
import tempfile

# Polynomial multiplication by convolution, then reduction.
def mul(a,b):
    u = 0
    for k in range(6):
        if b & (1<<k):
            u ^= a<<k
    while u >= 64:
        u ^= 67 << (u.bit_length()-7)
    return u

@lru_cache(None)
def trace(a):
    x = a
    for _ in range(5):
        x = mul(x,x) ^ a
    assert x in (0,1)
    return x

def quadratic(v):
    p = ((v & 15) & (v>>4)).bit_count() % 2
    u,w = (v>>8)&63, (v>>14)&63
    return p ^ trace(mul(u,w)) ^ ((v>>20)&(v>>21)&1)

def polar(u,v):
    return quadratic(u)^quadratic(v)^quadratic(u^v)

def step(a,x):
    return x ^ (a * polar(a,x))

def actor(i,a):
    y = a>>4
    w = mul(i,y)
    c = trace(mul(y,w))
    return a | (y<<8) | (w<<14) | ((3*c)<<20)

def rank(rows):
    bases = {}
    for t in rows:
        while t:
            if t.bit_length() in bases:
                t ^= bases[t.bit_length()]
            else:
                bases[t.bit_length()] = t
                break
    return len(bases)

def basis(n):
    return [1<<j for j in range(n)]

dual = [next(d for d in range(64) if
        all(trace(mul(d,b)) == (b==a) for b in basis(6))) for a in basis(6)]
# The ten released probes come first. The other twelve are diagnostics.
probes = ([u<<14 for u in dual[:4]] + [v<<8 for v in dual] +
          [1<<(j^4) for j in range(8)] + [u<<14 for u in dual[4:]] +
          [1<<21,1<<20])

def inspect(a):
    return sum(polar(p,a)<<j for j,p in enumerate(probes))

def isolated_check():
    # A nonlinear actor table is allowed here, preserving charge but
    # sacrificing the old same-site comparison law between distinct actors.
    def form(x):
        u = (x>>8)&1023
        q = ((u&31)&(u>>5)).bit_count()%2
        return quadratic(x&255)^q^((x>>18)&(x>>19)&1)
    def pairing(x,y):
        return form(x^y)^form(x)^form(y)
    def isolated(i,a):
        x = a|((a>>4)<<8)|(mul(i,a>>4)<<12)
        return x|(form(x^a)*3<<18)
    def action(a,x):
        return x^(pairing(a,x)*a)
    assert rank(sum(pairing(a,b)<<j for j,b in enumerate(basis(20))) for a in basis(20))==20
    for i,a in product(range(1,64),range(256)):
        v = isolated(i,a)
        assert form(v)==quadratic(a)
        assert v&255==a and (v>>8)&1023==(a>>4)+16*mul(i,a>>4)
    u,v = isolated(26,17),isolated(26,136)
    assert form(u)==form(v)==1 and pairing(u,v)==1 and polar(17,136)==0
    x = action(u,9)
    assert x&255==24 and action(u,x)==9
    assert action(v,x)==x and step(136,24)==144
    print("Rank 20 isolated nonlinear charge lift. Second turn 136 after 17 leaves 24, original requires 144.")

def check():
    assert all(len({mul(i,a) for a in range(64)})==64 for i in range(1,64))
    assert len({i for i in range(64) if mul(i,i)==i})==2
    assert rank(inspect(u) for u in basis(22)) == 22
    assert rank(sum(polar(u,v)<<j for j,v in enumerate(basis(22))) for u in basis(22)) == 22
    assert ((3<<20) & actor(32,17)) == 3<<20  # old construction needed a repair
    seen = set()
    for i in range(1,64):
        tab = [actor(i,a) for a in range(256)]
        for a,b in product(basis(8),repeat=2):
            assert polar(tab[a],tab[b])==polar(a,b)==polar(tab[a],b)
        for a,A in enumerate(tab):
            assert A&255 == a and quadratic(A)==quadratic(a)
            assert all(tab[a^b] == A^tab[b] for b in basis(8))
            if a%16==0:
                assert inspect(A)&1023 == (a>>4) + 16*mul(i,a>>4)
            if quadratic(a):
                seen.add((a>>4)+16*mul(i,a>>4))
    assert len(seen)==945
    # Concrete inverse and charge checks for every local actor/recipient pair.
    for a,p in product(range(256),repeat=2):
        A = actor(26,a)
        z = step(A,p)
        assert step(A,z)==p and z&255==step(a,p)
        assert not quadratic(a) or quadratic(p)==quadratic(z)
    print("22 polar axes and payload/tag decoder axes. 63 x 256 linear lifts and 65536 local actor/recipient pairs verified.")

body = """zOne = turn(aOne,pOne)
zTwo = turn(aTwo,pTwo)
released = other(zOne,zTwo)
uOne = turn(aOne,zOne)
uTwo = turn(aTwo,zTwo)
case cuts = [released,zOne,zTwo,uOne,uTwo,pOne,pTwo]
"""
body += ''.join(f'read b{k} = compare(q{k},cuts)\n' for k in range(22))
body += 'read clear = [0,0,0,0,0,0,0]\n'

def native(work,name,p,s,a,b,receipt,actual):
    names = ['pOne','pTwo','aOne','aTwo']+[f'q{k}' for k in range(22)]
    vals = [p,s,a,b]+probes
    table = [[polar(u,v) for u in vals] for v in vals]
    header = "model Lift {\n port ["+','.join(names)+"]\n compare = "+json.dumps(table,separators=(',',':'))+"\n}\n"
    u,v = step(a,p),step(b,s)
    expected = [inspect(x) for x in [u^v,u,v,p,s,p,s]]
    assert expected[0]&1023==receipt
    assert (u&255 != p&255)==actual
    query = 'force(clear,0,other(b0,'+json.dumps([z&1 for z in expected])+'),0)\n'
    for flip in (False,True):
        src = header + body + ('refute ' if flip else 'prove ') + query
        path = work/'Lift.obl'
        path.write_text(src)
        proc = subprocess.run([os.environ['B'],'run',str(path)],capture_output=True)
        assert proc.returncode == (2 if flip else 0),proc.stderr[:500]
        payload = json.loads(proc.stdout)['payload']
        assert payload['input']['source_sha256']==hashlib.sha256(src.encode()).hexdigest()
        out = payload['result']
        assert len(out['judgments'])==1 and out['all_satisfied']==(not flip)
        for k in range(22):
            assert out['values'][f'b{k}']==[(w>>k)&1 for w in expected]
        if name in ('Hit','Shadow') and not flip:
            assert Path(name+'.obl').read_text()==src
    print(f"{name:12} receipt {receipt:3} intended {p&255}->{u&255} shadow {s&255}->{v&255} exact restoration and judgment reversal passed")

if __name__=='__main__':
    check()
    isolated_check()
    A = actor(26,17)
    with tempfile.TemporaryDirectory() as d:
        for trial in [
            ('Hit',1,1,A,0,417,True),
            ('Private',3,3,A,0,417,True),
            ('Shadow',1,1,0,A,417,False),
            ('Correct27',1,1,0,actor(27,17),433,False),
            ('Stale',1,1^(A^17),0,0,417,False),
            ('Omit',1,1,0,0,0,False),
            ('OtherActor',1,1,actor(26,19),0,417,True),
        ]:
            native(Path(d),*trial)
