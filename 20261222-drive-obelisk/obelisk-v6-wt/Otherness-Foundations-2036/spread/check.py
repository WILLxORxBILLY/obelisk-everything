"""Independent witness checker. Standard library, no search, no input except JSON."""
from pathlib import Path
import json

def load(filename):
    return json.loads(Path(__file__).with_name(filename).read_text())

def bit(u,i):
    return (u>>i)&1

def alternating(x,y):
    return sum(bit(x,i)*bit(y,i^1) for i in range(8))%2

def check(lines,m,expected):
    if sorted(a for row in lines for a in row)!=list(range(1,4**m)):
        raise ValueError('invalid point partition')
    count=0
    for x,y,z in lines:
        if x^y^z:
            raise ValueError('invalid triple')
        count+=alternating(x,y)
    if count!=expected:
        raise ValueError('activity mismatch')
    return count

def check_suite():
    sets={}
    for m,f in ((3,'W.json'),(4,'V.json')):
        entries=load(f)
        if sorted(int(k) for k in entries)!=list(range(0,(4**m-1)//3,2)):
            raise ValueError('missing even count')
        for k,rows in entries.items():
            check(rows,m,int(k))
        sets[m]=entries
        print('PASS',f,len(entries),'spreads')
    # A single six-dimensional inactive seed also yields two by transposition.
    seed=sets[3]['0']
    columns=list(map(list,zip(*seed[:3])))
    check(columns+seed[3:],3,2)
    print('PASS seed switch')
    linear=load('linear.json')
    for h,N in enumerate([0,64,32,48,40]):
        cert=linear[str(h)]
        cols=cert['basis_images']
        def J(x):
            ret=0
            for i,a in enumerate(cols):
                if bit(x,i):ret^=a
            return ret
        if len(cols)!=8 or any(J(J(x))^J(x)^x for x in range(256)):
            raise ValueError('bad J')
        if cert['active']!=N or any(set(t)!={J(x) for x in t} for t in cert['triples']):
            raise ValueError('bad orbit')
        check(cert['triples'],4,N)
        q=[alternating(x,J(x)) for x in range(256)]
        radical=[x for x in range(256) if not any(q[x]^q[y]^q[x^y] for y in range(256))]
        if len(radical)!=4**(4-h) or any(q[x] for x in radical) or cert['polar_rank']!=2*h:
            raise ValueError('bad rank')
    print('PASS linear.json, h=0..4')
    print('PASS all 59 spreads, all 4311 triples')

if __name__=='__main__':
    check_suite()
