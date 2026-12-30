"""Exact costs of a binary join with one call-specific inverse receipt."""
from functools import cache
from math import comb
from pathlib import Path
import json
def partitions(m):
    # Canonical names in order of first use. Every set partition occurs once.
    if not m:
        yield ()
    else:
        for part in partitions(m-1):
            for j in range(2+max(part,default=-1)):
                yield part+(j,)

@cache
def trees(n):
    if n==1:
        return ((),)
    return tuple((a,b) for i in range(1,n) for a in trees(i) for b in trees(n-i))

@cache
def leaves(t):
    return leaves(t[0])+leaves(t[1]) if t else 1

def together(t,u,design):
    if not t:
        return not u
    i=leaves(t[0]); j=leaves(u[0]); tags=design[leaves(t)]
    return tags[i-1]==tags[j-1] and (i!=j or all(together(x,y,design) for x,y in zip(t,u)))

def optimize(k,H):
    T=[0,1]; design=[[],[]]; intervals=[[],[]]; certified={():0}; controls=0
    for n in range(2,H+1):
        def plan(p):
            offsets=[]; loads=[0]*k
            for i,r in enumerate(p,1):
                offsets.append(loads[r])
                loads[r]+=T[i]*T[n-i]
            return max(loads),p,offsets
        d,p,offsets=min(plan(p) for p in partitions(n-1) if max(p)<k)
        T.append(d);design.append(p);intervals.append(offsets)
        # Decode both child labels given the actual tag and parent label.
        back={}
        def join(i,a,b):
            return offsets[i-1]+a*T[n-i]+b
        for i,r in enumerate(p,1):
            for a in range(T[i]):
                for b in range(T[n-i]):
                    key=(r,join(i,a,b))
                    assert key not in back
                    back[key]=(i,a,b)
        codes=set()
        for t in trees(n):
            a,b=t; i=leaves(a)
            c=join(i,certified[a],certified[b])
            assert back[p[i-1],c]==(i,certified[a],certified[b])
            certified[t]=c
            codes.add(c)
        assert codes==set(range(T[n]))
        # Exhaustive orthogonality test for all same-length shapes.
        for a,t in enumerate(trees(n)):
            for u in trees(n)[:a]:
                if together(t,u,design):
                    assert certified[t]!=certified[u]
                controls+=1
    return dict(k=k,T=T,patterns=design,offset=intervals,controls=controls)

def audit():
    levels=json.loads(Path('fibre/census.json').read_text())['4']['levels']
    results=[]
    for k in range(1,8):
        row=optimize(k,8)
        row['peak']=max(row['T'][n]*levels[n]['max_fibre'] for n in range(1,9))
        row['bits']=(row['peak']-1).bit_length()
        results.append(row)
        print('Split alphabet',k,'rates',row['T'][1:],'peak',row['peak'],'bits',row['bits'])
    for n in range(1,9):
        assert results[0]['T'][n]==len(trees(n))==comb(2*n-2,n-1)//n
        assert results[-1]['T'][n]==1
    Path('split.json').write_text(json.dumps(results,separators=(',',':'))+'\n')
    print(sum(row['controls'] for row in results),'shape pairs tested.')
if __name__=='__main__':
    audit()
