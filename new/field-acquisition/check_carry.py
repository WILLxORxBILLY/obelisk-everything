"""Independent verifier. Only input is the published integer schedule."""
import json, math
from pathlib import Path
P=(3,5,11,13,19,29)
A=[1,2,4,8,16,32,27,45,14,48]
def sensor(b,y):
    D=math.prod(p for i,p in enumerate(P) if y>>i&1)
    return int(D%313 not in squares if b==2 else D%8 in (3,5))
squares={i*i%313 for i in range(1,313)}
def phase(w,g):
    return ((w&((g>>6)|((g&63)<<6))).bit_count()%2)
def act(w,g):return w^(phase(w,g)*g)
def parity(x,r):return (x&r).bit_count()%2
def tag(x,rows):return tuple(parity(x,r) for r in rows)
words=[sum(parity(s,r)<<k for k,r in enumerate(A)) for s in range(64)]
decoder={w^e:s for s,w in enumerate(words) for e in [0]+[1<<i for i in range(10)]}
assert len(decoder)==704
plans=json.loads(Path('carry.json').read_text())
assert [p['sensor'] for p in plans]==[2,63]
for p in plans:
    b=p['sensor']
    path=p['masks']
    assert path[0]==path[-1]==b and sorted(path[1:-1])==sorted(set(A)-{b})
    ops=[g for u,v in p['ops'] for g in [u,u+64*v]]
    L=len(ops)
    assert L==2*len(set(A+[b])) and len(p['rows'])==4
    assert len(p['effects'])==len(p['patches'])==L+1
    bank={}
    for j,(x,y) in enumerate(p['effects'][1:]):
        i=j//2
        assert x==path[i]^path[i+1] and tag(x,p['rows'])!=(0,)*4
        key=tag(x,p['rows'])
        if key not in bank:bank[key]=(i,{})
        assert bank[key][0]==i
        bank[key][1][parity(y,path[i])]=j
    assert all(len(v)==2 for _,v in bank.values())
    # Distinct inputs become indistinguishable after a first-pair omission.
    u,v=p['ops'][0]
    s=u&-u
    assert v and act(s<<6,ops[1])==act((s^v)<<6,ops[0])
    active=wrong=0
    for s in range(64):
        for miss in range(-1,L):
            w=s<<6
            seen={}
            for j,g in enumerate(ops):
                if j%2==0:
                    if miss<0 or j<=miss:assert w%64==0
                    seen[path[j//2]]=sensor(b,w>>6)
                if j!=miss:w=act(w,g)
            raw=sum(seen[a]<<i for i,a in enumerate(A))
            wrong+=raw in decoder and decoder[raw]!=s
            location=tag(w,p['rows'])
            idx=0
            if any(location):
                active+=1
                i,choices=bank[location]
                assert 2*i<=miss
                r=path[i]
                idx=1+choices[seen[r]^parity(w>>6,r)]
                assert idx==miss+1
            x,y=p['effects'][idx]
            assert act(w,x+64*y)==s<<6
            assert raw^p['patches'][idx]==words[s]
    assert active==32*L==p['lost_return'] and wrong==p['wrong_if_read_while_dirty']
    print(b,L,'turns',active,'active skips',wrong,'unsafe decodes',64*(L+1),'restored')
