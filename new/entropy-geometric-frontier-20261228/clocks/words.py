"""Build the exact packet update and smaller exhaustive checks with the same gates."""
from itertools import product
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
examples=['GateSlice','GateReply','GatePacket','SlotWire']
def bit(k,v):return f'read {k} = ['+','.join(str(int(x)) for x in v)+']\n'
def read(k,v):return f'read {k} = {v}\n'
def start(name,desc,rows):
    return f'# {desc}\nmodel {name} {{ case {len(rows)} }}\n'+bit('one',[1]*len(rows))+read('zero','other(one,one)')
def slice_gate():
    # Remainder is equality on the other eight address bits.
    rows=list(product(range(2),repeat=4))
    s=start('GateSlice','A single address wire and the conjunction of all other matches.',rows)
    for k,v in zip(['rest','held','first','second'],zip(*rows)):s+=bit(k,v)
    return s+'''read here = other(one,other(held,first))
read hit = change(rest,here)
read flip = change(hit,other(held,second))
read nextHeld = other(held,flip)
read nextFirst = other(first,flip)
read nextSecond = other(second,flip)
read still = change(rest,other(one,other(nextHeld,nextFirst)))
read reverse = change(still,other(nextHeld,nextSecond))
read back = other(nextHeld,reverse)
prove force(zero,0,other(still,hit),0)
prove force(zero,0,other(reverse,flip),0)
prove force(hit,1,other(nextHeld,second),0)
prove force(hit,1,other(nextFirst,second),0)
prove force(hit,1,other(nextSecond,first),0)
prove force(hit,0,flip,0)
prove perp([rest,nextHeld,nextFirst,nextSecond])
refute covers([rest,nextHeld,nextFirst],held)
prove derive([nextHeld,reverse],back)
'''
def reply():
    rows=list(product(range(2),repeat=4))
    s=start('GateReply','Admissible hit, activity, old answer, order. Unrealizable flat conflicts included.',rows)
    for k,v in zip(['hit','live','before','want'],zip(*rows)):s+=bit(k,v)
    return s+'''read changeable = change(hit,live)
read mismatch = other(before,want)
read scratch = change(changeable,mismatch)
read shown = other(before,scratch)
read restored = other(shown,scratch)
read clean = other(scratch,change(changeable,other(restored,want)))
read valid = other(one,change(change(hit,other(live,one)),mismatch))
read success = change(hit,other(one,other(shown,want)))
prove force(valid,1,other(success,hit),0)
prove force(zero,0,other(restored,before),0)
prove force(zero,0,clean,0)
prove force(live,0,scratch,0)
refute covers([hit,live,shown,want],before)
prove derive([shown,scratch],before)
'''
# Columns are held name, first guest, second guest, held rank, padded first rank, second rank.
tests=[(0,0,286,0,0,0),(0,0,286,0,1,0),(286,286,0,0,1,0),(286,286,0,1,1,0),
       (268,268,269,0,510,0),(269,269,285,0,45,0),(285,285,293,0,144,225),
       (286,286,287,511,1,256),(287,287,286,256,0,511),(292,293,293,5,90,310),
       (293,293,293,4,1,511),(0,256,0,0,111,0),(256,256,256,0,433,0),
       (269,286,285,0,42,0),(290,290,1,84,205,0),(293,293,0,5,0,0)]
def packet():
    s=start('GatePacket','All 54 input bits. One tick including a temporary reply. Rank bit 0 is the active answer.',tests)
    for c,v in zip('iabxuy',zip(*tests)):
        for k in range(9):s+=bit(c+str(k),[(z>>k)&1 for z in v])
    # Named intermediate columns, so the output is itself a straight-line gate list.
    def add(k,op,a,b):
        nonlocal s
        s+=read(k,f'{op}({a},{b})')
        return k
    def ge(c,t):
        old='one'
        for k in range(9):
            v=c+str(k)
            field=f'ge{t}{c}{k}'
            both=add(field+'and','change',v,old)
            if (t>>k)&1:
                old=both
            else:
                term=add(field+'sum','other',v,old)
                old=add(field,'other',term,both)
        return old
    prior='one'
    for k in range(9):
        neq=add(f'd{k}','other',f'i{k}',f'a{k}')
        eq=add(f'e{k}','other','one',neq)
        prior=add(f'prefix{k}' if k<8 else 'hit','change',prior,eq)
    live=ge('i',286)
    mixed=add('mixed','other',ge('i',269),live)
    # The candidate request value matters only on a hit.
    s+=f'''read live = other({live},zero)
read before = other({mixed},change(live,x0))
read want = other({mixed},change(live,u0))
read scratch = change(change(hit,live),other(before,want))
read temp = other(x0,scratch)
read shown = other(mixed,change(live,temp))
read payload = change(hit,shown)
read restored = other(temp,scratch)
read clean = other(scratch,change(change(hit,live),other(other(mixed,change(live,restored)),want)))
'''
    for k in range(9):
        s+=read(f'm{k}',f'change(hit,other(i{k},b{k}))')
        s+=read(f'n{k}','change(hit,other('+('restored' if k==0 else f'x{k}')+f',y{k}))')
        for c in 'iabxuy':
            v='restored' if c=='x' and k==0 else c+str(k)
            move=('m'+str(k) if c in 'iab' else ('zero' if c=='u' else 'n'+str(k)))
            s+=read('out'+c+str(k),f'other({v},{move})')
    return s+'''prove force(zero,0,clean,0)
prove force(hit,1,other(want,shown),0)
prove force(hit,1,other(outi0,b0),0)
prove force(hit,1,other(outy0,x0),0)
refute covers([hit,shown,want,outi0,outx0],before)
refute covers([hit,before,want,outi0,outx0],u0)
'''
def slot_meters():
    # rel0 fresh, rel1 held matching, otherwise held other.
    t=[(v,a,x,y) for v in range(3) for a,x,y in product(range(2),repeat=3)]
    rows=[(v==0,v==1,a,x,y) for v,a,x,y in t]
    src=start("SlotWire","All relative slots and a single rank slice. Last two ports are retained.",t)
    for j,name in enumerate(("empty","match","active","rank","guest")):
        src+=bit(name,[r[j] for r in rows])
    return src+'''read nextEmpty = other(match,zero)
read nextMatch = other(empty,zero)
read cross = change(active,other(empty,match))
read shift = change(cross,other(rank,guest))
read nextRank = other(rank,shift)
read nextGuest = other(guest,shift)
read reverse = change(change(active,other(nextEmpty,nextMatch)),other(nextRank,nextGuest))
read back = other(nextRank,reverse)
read backGuest = other(nextGuest,reverse)
read begin = change(active,empty)
read off = other(one,cross)
prove force(zero,0,other(rank,back),0)
prove force(zero,0,other(guest,backGuest),0)
prove force(begin,1,other(nextRank,guest),0)
prove force(off,1,other(nextRank,rank),0)
prove covers([nextEmpty,nextMatch,active,nextRank,nextGuest],rank)
refute covers([nextEmpty,nextMatch,active,nextRank],rank)
refute covers([nextEmpty,nextMatch,active,nextGuest],rank)
refute covers([nextEmpty,active,nextRank,nextGuest],rank)
'''


def build(name):
    return dict(SlotWire=slot_meters,GateSlice=slice_gate,GateReply=reply,GatePacket=packet)[name]()

def checkpacket(v):
    def decode(c,r):return sum(v['out'+c+str(k)][r]<<k for k in range(9))
    def sign(i,x):return int(i>=269) if i<286 else x&1
    for r,q in enumerate(tests):
        i,a,b,x,u,y=q
        assert x<(512 if i>=286 else 1) and y<(512 if b>=286 else 1)
        t=tuple(decode(c,r) for c in 'iabxuy')
        assert t==((b,b,i,y,u,x) if i==a else q)
        assert v['payload'][r]==(i==a and sign(a,u))
        assert v['before'][r]==sign(i,x)
        assert v['clean'][r]==0
    print(len(tests),'packet fixtures, all 54 output wires and the temporary payload verified')
def verify(name,v):
    assert (root/(name+'.obl')).read_text()==build(name)
    if name=='GatePacket':
        checkpacket(v)
    elif name=='SlotWire':
        for r,(q,a,x,y) in enumerate(product(range(3),range(2),range(2),range(2))):
            assert (v['nextEmpty'][r],v['nextMatch'][r])==(q==1,q==0)
            assert (v['nextRank'][r],v['nextGuest'][r])==((y,x) if a and q<2 else (x,y))
        print('24 slot slices agree')
    elif name=='GateReply':
        for r,(h,l,x,u) in enumerate(product(range(2),repeat=4)):
            assert v['shown'][r]==(u if h and l else x)
            assert v['clean'][r]==0 and v['restored'][r]==x
        print('16 temporary correction inputs and uncomputations checked')
    else:
        for r,(z,i,a,b) in enumerate(product(range(2),repeat=4)):
            t=tuple(v[k][r] for k in ['nextHeld','nextFirst','nextSecond'])
            assert t==((b,b,i) if z and i==a else (i,a,b))
            assert v['back'][r]==i and v['hit'][r]==(z and i==a)
        print('16 address slices and inverses checked')
if __name__=='__main__':
    for k in examples:
        f=root/(k+'.obl')
        if sys.argv[1:]==['--write']:f.write_text(build(k))
        assert f.read_text()==build(k)
