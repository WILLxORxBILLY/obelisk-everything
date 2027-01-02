"""Exact checks for the source command and route filter, including all histories."""
from collections import Counter
from fractions import Fraction as Fr
from itertools import product
import sys
from bank import actors, eta, B, here, V
from occurrence import rpc
assert __debug__

def generate():
    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    src+='case mask = ['+', '.join(f'g{x}' for x in V)+']\n'
    src+=''.join(f'read m{x} = compare(g{x}, mask)\n' for x in V)
    src+='case raw = [g0, g0]\ncase body = [g2, g4]\n'
    src+='read endpoint = compare(g1, raw)\nread stage = compare(g32, body)\n'
    src+='refute covers(endpoint, stage)\nprove covers([endpoint, stage], stage)\n'
    return src

def check(exe):
    path=here/'balanced.obl'
    assert path.read_text()==generate()
    v=rpc(exe,path)['values']
    assert v['endpoint']==[0,0] and v['stage']==[1,0]
    M=[v[f'm{x}'] for x in V]
    d=[sum(bit<<i for i,bit in enumerate(row)) for row in M]
    assert len(set(d))==256 and d[0]==0
    assert all(sum(M[x])==128*bool(x) and all(M[x][y]==B(x,y) for y in V) for x in V)
    triples=[(a,b,a^b) for a in actors for b in actors if M[a][b]]
    N=len(triples)
    assert N==len(set(triples))==6720
    assert all(Counter(t[i] for t in triples)==dict.fromkeys(actors,56) for i in range(3))
    assert all(len({(t[i],t[(i+1)%3]) for t in triples})==N for i in range(3))
    def sign(t):
        x=s=0
        for a in t:
            s^=eta(a,x)
            x^=a
        assert x==0
        return s
    codes=set()
    for a,b,c in triples:
        assert c in actors and sign((a,b,c))^sign((a,c,b))==1
        # Functional equality for all 2^48 independent masks.
        assert (d[a],d[a],d[b],d[c],d[c],d[b])==(d[a],d[a],d[b],d[a]^d[b],d[a]^d[b],d[b])
        codes.add((d[a],d[b]))
    assert len(codes)==N
    print('native characters',len(d),'orthogonal schedules',len(codes),'endpoint collision',v['endpoint'],v['stage'])
    common=3*(56-1)
    assert (1+Fr(common,16)+Fr(N-1-common,64))/N==Fr(1213,71680)
    print('blind score doubles',Fr(1,N),'individual cap',Fr(1213,71680))
    def twirl(delta):
        return (sum((1,0,-1,0)[m*delta%4] for m in range(4)),
                sum((0,1,0,-1)[m*delta%4] for m in range(4)))
    for n in (3,6):
        keep=signonly=0
        for p in product(range(4),repeat=n):
            delta=[(k>>1)-(k&1) for k in p]+[1]
            shifts=[x-y for x,y in zip(delta,delta[1:])]
            survive=all(twirl(k)!=(0,0) for k in shifts)
            assert survive==(p==(2,)*n)
            keep+=survive
            signonly+=all(k%2==0 for k in shifts)
        assert keep==1 and signonly==2**n
        print(n,'slots',4**n,'path pairs, survivors',keep,'with signs alone',signonly)
    print('classical, entanglement-assisted transmitted bits/qubits',(N-1).bit_length(),((N-1).bit_length()+1)//2)

if __name__=='__main__':check(sys.argv[1])
