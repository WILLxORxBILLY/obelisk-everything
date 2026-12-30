"""Rank-four exterior records. Run with Python >=3.10. No numerical libraries."""
from collections import Counter
from pathlib import Path
import json

A = range(1, 16)
def hit(x,a):
    return (((x & 5)<<1 | (x & 10)>>1) & a).bit_count() % 2
def q(x):
    return ((x & (x>>1)) & 5).bit_count() % 2
def mask(a):
    return 1 << (a-1)
def xor(xs):
    s = 0
    for a in xs:
        s ^= a
    return s
def bits(n):
    return (n-1).bit_length()

# The only targets considered at the final depth. A common isometry transports
# each census to all other pairs of its type.
ends = [1,4,2]
types = {1: 'equal', 4: 'silent', 2: 'hit'}
multiplicity = {1:15, 4:90, 2:120}
moves = {x: [(a,x^a,mask(a),1<<(4*(a-1))) for a in A if hit(x,a)] for x in A}
last = {x: [m for m in moves[x] if m[1] in ends] for x in A}
# Full rank iff no nonzero probe is silent against all used actors.
panels = [sum(mask(a) for a in A if hit(x,a)) for x in A]
full = bytearray(all(s & p for p in panels) for s in range(1<<15))
quad = sum(mask(a) for a in A if q(a))

def census():
    counts = {e:Counter() for e in ends}
    # A 4-bit counter per actor cannot overflow in eight steps. Keep one
    # extra bit recording parity of the seven adjacent-repeat indicators.
    def extend(depth,x,s,last_a,r,h):
        if depth == 7:
            for a,y,b,t in last[x]:
                if full[s|b]:
                    counts[y][((h+t)<<1) | (r ^ (a==last_a))] += 1
        else:
            for a,y,b,t in moves[x]:
                extend(depth+1,y,s|b,a,r ^ (a==last_a),h+t)
    extend(0,1,0,0,0,0)
    return counts

def inspect(e,c):
    modes = {k: Counter() for k in ('P','SP','SP_repeat','histogram','histogram_repeat')}
    for key,n in c.items():
        h,repeat = divmod(key,2)
        p=s=total=0
        for a in A:
            j=(h>>(4*(a-1)))&15
            total+=j
            if j:
                s|=mask(a)
            if j&1:
                p|=mask(a)
        assert total==8 and full[s] and p.bit_count()%2==0
        assert xor(a for a in A if p&mask(a))==1^e
        assert (p&quad).bit_count()%2==q(1)^q(e)
        sp=(s<<15)|p
        for name,k in zip(modes,(p,sp,(sp<<1)|repeat,h,key)):
            modes[name][k]+=n
    result={'type':types[e], 'x':1, 'y':e, 'pairs':multiplicity[e], 'words':sum(c.values())}
    for name,ctr in modes.items():
        maximum=max(ctr.values())
        result[name]={'classes':len(ctr),'largest':maximum,'bits_left':bits(maximum),
                      'singles':sum(n==1 for n in ctr.values())}
    return result

def trace(w):
    x=1
    path=[x]
    for a in w:
        assert hit(x,a)
        x^=a
        path.append(x)
    assert full[sum(mask(a) for a in set(w))]
    return path

def witnesses(e):
    # Exchange the first mixed triangle in fully effective histories.
    left=[2,1,3]
    right=[3,1,2]
    def tail(w,x):
        if len(w)==5:
            if x==e and full[sum(mask(a) for a in set(left+w))]:
                return w
            return
        for a,y,_,_ in moves[x]:
            if a in {1,2,3} or (w and a==w[-1]):
                continue
            found=tail(w+[a],y)
            if found:
                return found
    suffix=tail([],1)
    assert suffix
    p=left+suffix
    v=right+suffix
    assert sorted(p)==sorted(v)
    return [{'actors':w,'path':trace(w)} for w in (p,v)]

def main():
    c=census()
    rows=[]
    for e in ends:
        report=inspect(e,c[e])
        print(report,flush=True)
        report['witness']=witnesses(e)
        rows.append(report)
    assert [(z['words'], z['P']['classes'], z['P']['largest'], z['SP']['classes'],
             z['SP']['largest'], z['SP']['singles']) for z in rows] == [
                 (991872,401,44352,5295,2240,48),
                 (1075200,402,37816,5488,1218,0),
                 (1053864,404,30198,5574,1242,0)]
    assert max(z['histogram_repeat']['largest'] for z in rows)==984
    assert min(t['words'] for t in rows)==991872
    assert max(t['words'] for t in rows)==1075200
    out={'rank':4,'length':8,'types':rows}
    from certify import check
    out['obstructions']=check(A,hit,mask,xor,moves,last,full,trace)
    Path(__file__).with_name('data.json').write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':
    main()
