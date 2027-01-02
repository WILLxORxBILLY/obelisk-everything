"""Separate matrix-free replay on the original compare rows. No compiler imports."""
import json,collections,itertools
from pathlib import Path
def raw(actor,v):
    rows=(22,41,73,134,97,146,148,104)
    p=0
    while actor:
        b=actor&-actor
        p^=rows[b.bit_length()-1]
        actor-=b
    return (v&p).bit_count()%2
def machine(data,st):
    states=[1<<b for b in st]
    excursion=0
    for i in reversed(range(len(states))):
        for c in data['state_words'][i]:
            a=states[int(c)] if c.isdigit() else 1<<'abcdefgh'.index(c)
            states[i]^=a*raw(a,states[i])
            excursion+=states[i] not in (1,2)
        assert states[i] in [1,2]
    return sum((a-1)<<i for i,a in enumerate(states)),excursion
def lengths(n,seq):
    size=2**n
    return [max(collections.Counter(tuple(seq[(j+k)%size] for k in range(q)) for j in range(size)).values())
            for q in range(1,1+size//2)]
def period(p):
    v=0;t=0
    while True:
        v=p[v];t+=1
        if not v:return t
        assert t<=len(p)
def run():
    spec=json.load(open('cycle.json'))
    costs=[];trace=[]
    for v in range(16):
        z,c=machine(spec,[(v>>i)&1 for i in range(4)])
        assert z==(v+1)%16
        costs.append(c);trace.append(z)
    # All 2^(1+2+4+8) triangular binary laws, as truth-table blocks.
    counts=collections.Counter()
    for tables in itertools.product(*[range(1<<(1<<k)) for k in range(4)]):
        perm=[x^sum(((a>>(x%2**i))&1)<<i for i,a in enumerate(tables)) for x in range(16)]
        assert len(set(perm))==16
        p=period(perm)
        counts[p]+=1
        assert (p==16)==all(a.bit_count()%2 for a in tables)
    assert counts[16]==2048
    for n in range(1,9):
        h=1<<(n-1)
        assert lengths(n,[0]*h+[1]*h)==list(range(h,0,-1))
    top=[(s>>3)&1 for s in range(16)]
    # A missed interaction and a shifted interaction have different evidence.
    masked=[(v+1)%4+4*(v//4) for v in range(16)]
    shifted=[(v+1)%4+4*((v//4+(v%4==2))%4) for v in range(16)]
    assert period(masked)==4 and period(shifted)==16 and shifted[2]!=trace[2]
    # High-first versus low-first from seed zero
    reverse=[]
    for v in range(16):
        x=v
        for i in range(4):
            if x%(1<<i)==(1<<i)-1:x^=1<<i
        reverse.append(x)
    assert reverse==[(v-1)%16 for v in range(16)]
    return dict(next=trace,period_counts=dict(sorted(counts.items())),off_binary_steps=costs,
        largest_observer_fiber=lengths(4,top),lost_coupling=masked,wrong_phase=shifted,reverse=reverse)
if __name__=='__main__':print(json.dumps(run(),indent=1))
