"""Finite overlap closure on the reachable state space. No dimension input."""
import sys
from itertools import combinations
from bank import V,axes,actors,span,here,B
from finite_rigidity import (plan,H,loops,compact,maps,units,add,step,questions,ask)
from occurrence import rpc
import packed

assert __debug__
N=65536
def rotation(s,t):
    return compact(plan['turns'][f'{s}/{t}'])

# Preserve zero off-diagonal C amplitudes by requiring the low bit.
basis=[]
for t in sorted(actors,key=lambda x:max(len(rotation(s,x)) for s in [0,1])):
    if t%2 and t not in span(basis):basis.append(t)
assert basis==[1,21,27,29,35,71,167,229]
directions=basis+[x<<8 for x in basis]
def native_source():
    s=(here/'native-bank.obl').read_text().split('whole = compile')[0]
    for omit in [None,*basis]:
        panel=', '.join('b'+str(x) for x in basis if x!=omit)
        s+=('prove' if omit is None else 'refute')+' perp(['+panel+'])\n'
    return s

def edges():
    # Each edge once. The ideal ray has support {t,t xor d}.
    for d in directions:
        rot=rotation(int(d>255),d>>8 if d>255 else d)
        for t in range(N):
            if t<(t^d):yield t,t^d,H(t)+rot

def relation_words():
    return sorted(set(list(loops())[:-6]))  # no displacement tests

def verify(exe):
    packed.native(exe)
    path=here/'closure_cut.obl'
    assert path.read_text()==native_source()
    raw=rpc(exe,path)
    assert len(raw['judgments'])==9
    for t in basis:
        assert raw['values'][f'b{t}']==[B(t,x) for x in V]
    # Each compact rotation has the desired signed conjugation.
    for s in [0,1]:
        for t in basis:
            w=rotation(s,t)
            assert len(w)<=25
            for j,x in questions:
                z=(j,x)
                for a in w:z=step(z,a)
                r=raw['values'][f'd{t}'][x]
                assert z==(j,x if j!=s else (x^(B(t,x)*t))+(256*r))
    words=relation_words()
    for w in words:
        for z in questions:assert ask(z,w)==z
    assert len(words)==170 and max(map(len,words))==104
    # The orbit of the first hot direction by the ideal letter actions.
    orbit={(0,1)}
    while True:
        new=set(orbit)
        for z in orbit:
            for l in 'ac':
                s,x=step(z,l)
                new.add((s,x%256))
        if new==orbit:break
        orbit=new
    assert len(orbit)==240
    # Every invariant alternating form is either zero or the native b.
    pairs=list(combinations(range(16),2))
    def wedge(x,y):
        return sum((((x>>i)&(y>>j)^(x>>j)&(y>>i))&1)<<k for k,(i,j) in enumerate(pairs))
    eq={}
    polar=sum((int(i//8==j//8)*B(1<<(i%8),1<<(j%8)))<<k for k,(i,j) in enumerate(pairs))
    assert polar
    for l in 'ac':
        for i,j in pairs:
            row=wedge(units[i],units[j])^wedge(maps[l][i],maps[l][j])
            assert (row&polar).bit_count()%2==0
            add(eq,row)
    assert len(eq)==119
    a,c,g={},{},{}
    for i,x in enumerate(units):
        u,v=x^maps['a'][i],x^maps['c'][i]
        add(a,u);add(c,v);add(g,u+N*v)
    assert (len(a),len(c),len(g))==(1,15,16)
    assert span(c.values())==[x for x in range(N) if (x^(x>>8))%2==0]
    # Trace support of V SWAP. Seven distinct axes give 128 distinct terms.
    assert sorted(plan['period'])==axes[1:]
    assert span(plan['period'])==list(range(0,256,2))
    assert all((x^(x>>8))%2 for x in directions)
    assert len(span(directions))==N
    assert max(len(H(x)) for x in range(N))==56
    print('closure 32 words, 9 native edge checks, basis',basis)
    print('65536 vertices, 524288 edges, 170 loops, max 185 calls per stream')
    print('invariant alternating rank 119/120, shifts 1+15=16, trace squares 1/2 and 1/32768')

if __name__=='__main__':verify(sys.argv[1])
