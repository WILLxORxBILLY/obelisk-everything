"""Finite certificates for the original-letter carrier and the intrinsic refusal cut."""
from verify import *
from functools import cache
from itertools import product
from math import comb
hit=[[B(i,j) for j in range(256)] for i in range(256)]
q=[cross(i,i) for i in range(256)]
def turn(a,x):return x^a if hit[a][x] else x
def bit(x,j):return x>>j&1
def row(x):return sum(hit[a][x]<<i for i,a in enumerate(H))
def mask(r):return r^5^(31 if r.bit_count()==4 else 0)
def cost(r):return int(r in (20,30))
def prove():
    assert all(hit[x][y]==cross(x,y)^cross(y,x)==q[x]^q[y]^q[x^y] for x in range(256) for y in range(256))
    assert not any(q[h] for h in H) and rank(H)==4 and not reduce(xor,H)
    shifts=[j for j in range(256) if q[j] and not any(hit[j][a] for a in [16,128]+H)]
    assert shifts==[63,134,185]
    print('All 65536 polars checked. Eligible common shifts',shifts)
    for t in 'EU':
        r=initial(t)
        assert all(q[x] for x in r)
        turns=ENC[t]
        for z in shifts:
            goal={16,128}|{h^z for h in H}
            @cache
            def reachable(bank,d):
                missing=goal-set(bank)
                if not missing:return True
                if len(missing)>d:return False
                for a,x in product(bank,repeat=2):
                    if not hit[a][x]:continue
                    if len(missing)==d and (x in goal or a^x not in missing):continue
                    nxt=(set(bank)-{x})|{a^x}
                    assert len(nxt)==8
                    if reachable(tuple(sorted(nxt)),d-1):return True
                return False
            assert not reachable(tuple(sorted(r)),len(turns)-1)
            print(t,z,'no preparation through',len(turns)-1,'writes.',reachable.cache_info().misses,'subproblems')
        v=r[:]
        for i,j in turns:
            assert hit[v[i]][v[j]]
            v[j]^=v[i]
        z=reduce(xor,[v[i] for i in IMAGE[t]])
        d=reduce(xor,[v[i] for i in ([0,2] if t=='E' else [1,4,5])])
        assert z==63 and [v[j]^z for j in IMAGE[t]]==H and v[4:8:3]==[16,128]
        assert hit[d][z] and not hit[d][128] and all(hit[d][h^z] for h in H)
        def unpack(y):
            f=turn(d,y)
            return y^turn(z,f)^f
        ys={128}
        for h in H:ys|={y^h^z for y in ys}
        assert len(ys)==32
        for y,l in product(ys,range(5)):
            x=unpack(y)
            a=H[l]^z
            assert x==y^z*hit[d][y] and hit[y][a]==hit[x][H[l]]
            assert unpack(turn(a,y))==turn(H[l],x)
        print(t,len(turns),'writes attain',v,'dual',d,'complete 32 x 5 checks')
    # No hidden parity register is needed on the active component.
    masks=set()
    for x in range(256):
        r=row(x)
        if not r:continue
        for l,a in enumerate(H):
            y=turn(a,x);s=row(y);p=mask(r);h=hit[x][a]
            assert mask(s)==p^(h<<l)
            tap=0 if l<2 else hit[x][H[0]^H[{2:3,3:4,4:2}[l]]]
            assert (tap & h)^cost(r)^cost(s)==(h & ((p>>(l+1)).bit_count()&1))
            masks.add((r,l))
    assert len(masks)==75
    print('All 75 active chart transitions match the signed order section.')
    # All refusal states, not just ABCD. E misses after 4 accepted actions.
    for distinct in (True,False):
        counts=Counter()
        for w in histories():
            if distinct and len(set(w[:4]))!=4:continue
            x=128
            for l in w[:4]:x=turn(H[ord(l)-65],x)
            assert not hit[x][100]
            counts[x]+=1
        print('Refusal grades',sum(counts.values()),dict(sorted(counts.items())))
    # Minimal extra event bit in the fixed announced transaction, on top of the signed bare state.
    print('Four demands above the same nine-role checkpoint')
    for u,c in product(range(2),repeat=2):
        x=128;s=u
        for i,l in enumerate('ABCDDABC'):
            a=H[ord(l)-65]
            if i==4:assert (x,s)==freeze and not hit[100][x]
            s^=cross(x,a)^(u if i==0 else 0);x^=a
            if i==3 and u==c==0:freeze=x,s
        assert x==128 and (u^s)==1^u
        print('committed',c,'entry',u,'cut',freeze,'enable',c,'read',u^s)
if __name__=='__main__':prove()
