"""Causal overlap from private order alone. All finite checks use integer arithmetic."""
import sys
from itertools import permutations
from collections import Counter
from bank import here, V, axes, actors, B, q, span
from calibration import J, X, pairs
from occurrence import rpc
from words_anchor import mul, all_words, word_table

assert __debug__
# A left-nested positive production. A value already seen can occur again.
chain=(157,140,192,227,232,7,13,224,27,176,245,243,209,2,142,202,162,58,
       229,84,43,175,188,91,113,217,200,187,34,114,155,83,14,48,228,49,
       10,118,211,148,230,8,12,69,216,185,32,71,35,21,167,110,11,238,
       146,42,97,116,78,62,53,252,112,138,104,163,136,17,196,218,141,203,
       208,178,181,22,63,168,16,94,68,177,95,119,207,92,41,160,3,81,77,19,
       134,221,226,184,5,23,1,4,61,124,29,172,50,128,76,64,73,173,1,39,
       139,103,199,46,197,212,250,122,80)
probe=(1,2,16,32)
G=range(512)
U=range(32)

def act(i,g):
    # Signed row vector times the ordered native matrix. Recover its unique column.
    j=(i&15)^X[g&255]
    k,s=J[g&255][j]
    assert k==i&15
    return j | (((i>>4)^(s<0)^(g>>8))<<4)

def make():
    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    # Reuse the original 8-slot signed lift. The final ninth slot here is inert.
    src+='\n'.join(word_table().split('word r0 =')[0].splitlines()[4:])+'\n'
    lines=['# Every incoming comparison must be hot for order to carry parity.']
    prev=f'g{chain[0]}'
    last=f'w{chain[0]}'
    for i,a in enumerate(chain[1:],1):
        lines.extend([f'hot{i} = produce({prev}, g{a})',
                      f'word fwd{i} = enact({last}, w{a})',
                      f'word rev{i} = enact(w{a}, {last})'])
        prev,last=f'hot{i}',f'fwd{i}'
    lines+=['word closed = enact(fwd120, w1)',
            'case walk = ['+', '.join(f'hot{j}' for j in range(1,len(chain)))+']']
    for a in axes:lines+=[f'read step{a} = compare(g{a}, walk)']
    lines+=['case launch = ['+', '.join(f'w{x}' for x in G)+']']
    raw=[act(0,g) for g in G]
    lines+=['read visible = '+str(raw),'read signed = '+str(list(G))]
    for j,a in enumerate((0,)+probe):
        raw=[act(x,a) for x in raw]
        lines+=[f'read eye{j} = '+str([x>>4 for x in raw])]
    def panel(skip=-1):return '['+', '.join(f'eye{i}' for i in range(5) if i!=skip)+']'
    issue='['+', '.join(f'enact(w{a})' for a in actors)+']'
    lines+=['refute covers(eye0,visible)',f'prove covers({panel()},visible)']
    lines+=[f'refute covers({panel(j)},visible)' for j in range(5)]
    lines += [f'future = compile(launch,eye0,{issue})',
              'prove covers(future,visible)','refute covers(future,signed)',
              f'prove reuse(launch,future,{issue})',f'prove reversible(launch,future,eye0,{issue})']
    return src+'\n'.join(lines)+'\n'

def schedule(bits):
    """Return the 122 physical addresses, sign difference, and positions of fair choices."""
    w=[chain[0]]
    where={}
    for j,a in enumerate(chain[1:],1):
        if a in w:flip=0
        else:
            where[a]=len(where)
            flip=(bits>>where[a])&1
        if flip:w.insert(0,a)
        else:w.append(a)
    return w+[1],bits.bit_count()&1,where

def audit(exe):
    all_words(exe)
    src=here/'ground_causal.obl'
    assert src.read_text()==make()
    result=rpc(exe,src)
    assert result==rpc(exe,src)
    v=result['values']
    assert len(result['judgments'])==11
    assert Counter(chain)==Counter(actors+[1])
    assert all(sum(B(a,b) for a in actors)==56 for b in actors)
    decode={sum(a*B(a,x) for a in axes):x for x in V}
    cur=chain[0]
    for j,a in enumerate(chain[1:],1):
        g=decode[sum(a*v['step'+str(a)][j-1] for a in axes)]
        assert B(cur&255,a)==1 and q(g)
        assert mul(cur,a)==mul(a,cur)^256
        cur=mul(cur,a)
        assert cur&255==g
        for key,value in [('fwd',cur),('rev',cur^256)]:
            assert v[key+str(j)]==v['w'+str(value)]
    assert cur&255==1
    base=mul(cur,1)
    assert v['closed']==v['w'+str(base)]
    assert base in (0,256)
    print('native order chain 121 leaves, 120 hot nodes, 122 calls, base sign bit',base>>8)
    auto=v['future']
    assert auto['num_classes']==32 and auto['is_reversible']
    lut={v['visible'][g]:auto['class_of'][g] for g in G}
    assert sorted(lut)==list(U) and set(lut.values())==set(U)
    for a,row in zip(actors,auto['transitions'],strict=True):
        assert all(row[lut[i]]==lut[act(i,a)] for i in U)
    assert all(act(act(0,g),h)==act(0,mul(g,h)) for g in G for h in G)
    assert len({tuple(act(i,g) for i in U) for g in G})==512
    assert len({tuple(v['eye'+str(j)][g] for j in range(5)) for g in G})==32
    assert all(act(i,256)==(i^16) for i in U)
    print('512 actions on 32 future states, 3840 native transitions, five-bit scan and deletions')
    # Every split has an earliest knob outside the starting component.
    # Check witnesses for all 119 possible first exits. A vote uses the
    # orders, not the compiled grade as an auxiliary side channel.
    allones=(1<<119)-1
    for bits in [0,allones,allones//3]:
        w,par,positions=schedule(bits)
        assert len(positions)==119 and len(w)==122
        for a,n in positions.items():
            alt,opposite,_=schedule(bits^(1<<n))
            assert opposite==par^1
            x=y=0
            for l,r in zip(w,alt,strict=True):
                x=mul(x,l)
                y=mul(y,r)
            assert x==base^(par<<8) and x^y==256
            # Before the first exit, every earlier knob is in the
            # starting component. Later insertions only surround the block.
            before=set(chain[:chain.index(a)])
            assert all([t for t in w if (t in before)==c]==
                       [t for t in alt if (t in before)==c] for c in (0,1))
            # Suffix commands, including a repeated 1, never cross the swapped block.
            changed=[i for i in range(len(w)) if w[i]!=alt[i]]
            assert len(changed)>1 and all(t in before|{a} for t in w[min(changed):max(changed)+1])
    print('119 first-exit cuts at three challenge seeds, 357 paired paths')
    # Clock-aware direct influence test with a fixed terminal reader.
    for i in U:
        for a in actors:
            assert act(act(i,a),a)==(i^16)
    print('fixed-slot experiment 120 independent toggles at every signed start')
    return base>>8

def trades():
    # Check the formal cancellation at every word in a five-letter menu.
    for w in permutations(chain[:5]):
        total=Counter()
        for mask in range(32):
            left=[x for j,x in enumerate(w) if (mask>>j)&1]
            right=[x for j,x in enumerate(w) if not ((mask>>j)&1)]
            g=0
            for a in left[::-1]+right:g=mul(g,a)
            total[g]+=(-1)**len(left)
        assert not any(total.values())
    # Parity trade. No k-1 projections of k shares distinguish the colors.
    for k in range(1,9):
        for i in range(k):
            d=Counter()
            for x in range(1<<k):
                d[x&~(1<<i)]+=(-1)**x.bit_count()
            assert not any(d.values())
    print('120 shuffle cancellations, parity trades through eight sites')

def disjoint():
    # Independent commuting order-four knobs. A physical state consists
    # of k mod-4 counters and a (4-r)-bit mask for the untouched slots.
    root=[a^b for a,b in pairs]
    knobs=root+[v for v in span(root) if q(v) and v not in root]
    assert len(knobs)==8 and all(not B(x,y) for x in knobs for y in knobs)
    assert [X[g] for g in root]==[1,2,4,8]
    for k in range(1,9):
        r=min(k,4)
        pool=[[] for _ in U]
        code={}
        for state in range(1<<(2*k+4-r)):
            i=(state>>(2*k))<<r
            for j,a in enumerate(knobs[:k]):
                for _ in range((state>>(j*2))&3):i=act(i,a)
            code[state]=i
            pool[i].append(state)
        assert {len(group) for group in pool}=={1<<(2*k-r-1)}
        for state,i in code.items():
            for j,a in enumerate(knobs[:k]):
                step=1<<(2*j)
                nxt=state+step if state&(3*step)!=3*step else state-3*step
                assert code[nxt]==act(i,a)
        # Every other knob lifts by matching equal-index positions in
        # the visibly permuted pools. The orbits are connected by the
        # untouched translations and arbitrary changes of counter.
        for a in actors:
            assert {act(i,a) for i in U}==set(U)
        # The other knobs move transitively on the 4-r untouched bits.
        assert len(span([X[a]>>r for a in actors if a not in knobs[:k]]))==1<<(4-r)
        print('disjoint',k,'knobs',knobs[:k],'real states',len(code),'fiber',len(pool[0]))

if __name__=='__main__':
    audit(sys.argv[1])
    trades()
    disjoint()
