"""Exact enumerative recording for feasible guarded words. Python 3.10+, stdlib."""
from collections import Counter, defaultdict
from cap import Terminal, widths
from pathlib import Path
import json

def hit(x, a):
    # Adjacent coordinate pairs (0,1), (2,3), ...
    return ((((x & 0x55) << 1) | ((x & 0xaa) >> 1)) & a).bit_count() & 1

def act(g, a):
    return tuple(y ^ a if hit(y, a) else 0 for y in g)

def compose(g, f):
    return tuple(f[y] for y in g)

def summary(w):
    if not w:
        return (0, 0, 0)
    return (w[0], w[-1], sum(a == b for a,b in zip(w,w[1:])) % 2)

def merge(x, y):
    a,b,r = x
    c,d,s = y
    if not a:
        return y
    if not c:
        return x
    return (a, d, r ^ s ^ (b == c))

class Recorder:
    # Persistent code (length, action ID, fibre index). The initial code is fixed.
    initial = (0,0,0)

    def __init__(self, dimension, cap):
        assert dimension in (2,4) and cap >= 0
        self.cap = cap
        self.dimension = dimension
        self.actors = range(1, 1 << dimension)
        self.maps = [tuple(range(1 << dimension))]
        self.ids = {self.maps[0]: 0}
        self.edges = []
        for g in self.maps:  # Breadth-first closure, including identity, omitting sink.
            row = {}
            for a in self.actors:
                h = act(g, a)
                if any(h):
                    if h not in self.ids:
                        self.ids[h] = len(self.maps)
                        self.maps.append(h)
                    row[a] = self.ids[h]
            self.edges.append(row)
        self.count = [{0:1}]
        self.offset = []
        self.intervals = [dict()]
        for n in range(cap):
            nxt = Counter()
            place = {}
            blocks = defaultdict(list)
            for g, size in sorted(self.count[-1].items()):
                for a,h in self.edges[g].items():
                    place[g,a] = nxt[h]
                    blocks[h].append((nxt[h],size,g,a))
                    nxt[h] += size
            self.count.append(dict(nxt))
            self.offset.append(place)
            self.intervals.append(dict(blocks))

    def valid(self, code):
        n,g,i = code
        return 0 <= n <= self.cap and 0 <= i < self.count[n].get(g,0)

    def append(self, code, a):
        if not self.valid(code):
            raise ValueError('invalid code')
        n,g,i = code
        if n == self.cap or a not in self.edges[g]:
            raise ValueError('over budget or infeasible')
        return n+1, self.edges[g][a], self.offset[n][g,a]+i

    def pop(self, code):
        if not self.valid(code) or not code[0]:
            raise ValueError('not a nonempty code')
        n,h,i = code
        for start,size,g,a in self.intervals[n][h]:
            if start <= i < start + size:
                return (n-1,g,i-start),a
        raise AssertionError('broken partition')

    def encode(self, w, start=initial):
        for a in w:
            start = self.append(start, a)
        return start

    def decode(self, code):
        if not self.valid(code):
            raise ValueError('invalid code')
        w = []
        while code[0]:
            code, a = self.pop(code)
            w.append(a)
        return tuple(reversed(w))

    def join(self, left, right):
        if not self.valid(left) or not self.valid(right):
            raise ValueError('invalid code')
        return self.encode(self.decode(right), left)

    def split(self, code, position):
        n = code[0]
        if not 0 <= position <= n or not self.valid(code):
            raise ValueError('invalid split')
        suffix = []
        for _ in range(n-position):
            code, a = self.pop(code)
            suffix.append(a)
        return code,self.encode(reversed(suffix))

    def reverse(self, code):
        return self.encode(reversed(self.decode(code)))

    def profiles(self):
        # Count by (first letter, last letter, parity of adjacent repeats).
        layer = {(0,0,0,0): 1}
        yield layer
        for _ in range(self.cap):
            out = defaultdict(int)
            for (g,first,last,p), n in layer.items():
                for a,h in self.edges[g].items():
                    out[h, first or a, a, p ^ (a == last)] += n
            layer = out
            yield layer

def endpoints(g):
    return [(x,y) for x,y in enumerate(g) if y]

def example(d,code):
    n,g,i = code
    w = d.decode(code)
    (x,y), = endpoints(d.maps[g])
    return dict(word=w, effect=g, input=x, output=y, index=i, size=d.count[n][g], summary=summary(w))

def refusals(op, *args):
    try:
        op(*args)
    except ValueError:
        return
    raise AssertionError('accepted illegal call')

def check_word(d, code):
    w = d.decode(code)
    assert d.encode(w) == code
    n,g,i = code
    assert len(w) == n and d.reverse(d.reverse(code)) == code
    assert sorted((y,x) for x,y in endpoints(d.maps[g])) == endpoints(d.maps[d.reverse(code)[1]])
    for j in range(n+1):
        l,r = d.split(code,j)
        assert l == d.encode(w[:j]) and r == d.encode(w[j:])
        assert d.join(l,r) == code
        assert compose(d.maps[l[1]],d.maps[r[1]]) == d.maps[g]
        assert merge(summary(w[:j]),summary(w[j:])) == summary(w)

def check_undo(d):
    # Same final quotient and same named last call need not fix the old quotient.
    for n in range(1,4):
        seen = {}
        for g,s in d.count[n].items():
            for i in range(s):
                w=d.decode((n,g,i))
                for a,h in d.edges[g].items():
                    key=(a,h,summary(w+(a,)))
                    before=(g,summary(w))
                    if n < 3:
                        assert seen.setdefault(key,before)==before
    u,v = (3,3,3), (3,2,2)
    assert summary(u) != summary(v) and d.encode(u)[1] != d.encode(v)[1]
    assert summary(u+(2,)) == summary(v+(2,)) == (3,2,0)
    assert d.encode(u+(2,))[1] == d.encode(v+(2,))[1]
    assert d.encode(u+(2,))[2] != d.encode(v+(2,))[2]

def check(d):
    assert len(d.maps) == {2:16,4:1366}[d.dimension]
    refusals(d.pop,d.initial)
    refusals(d.append,d.initial,0)
    refusals(d.append,d.encode((1,2)),1)
    refusals(d.join,d.encode((1,)),d.encode((2,1)))
    refusals(d.append,d.encode((1,)*d.cap),1)
    refusals(d.decode,(0,0,1))
    check_undo(d)
    levels = []
    checked_codes = checked_blocks = 0
    singles = {i:d.ids[act(d.maps[0],i)] for i in d.actors}
    # Independent DP in the opposite direction, by prepending rather than appending.
    prep = {g:[d.ids.get(compose(d.maps[h],f)) for h in singles.values()]
            for g,f in enumerate(d.maps)}
    prefix_count = {0:1}
    layers=list(d.profiles())
    for n,layer in enumerate(layers):
        assert d.count[n] == prefix_count
        groups = defaultdict(dict)
        for (g,a,b,p),multiplicity in layer.items():
            groups[g][a,b,p] = multiplicity
        assert d.count[n] == {g:sum(group.values()) for g,group in groups.items()}
        # Count paths including a start independently by regularity of the hit graph.
        paths = sum(len(endpoints(d.maps[g]))*c for g,c in d.count[n].items())
        assert paths == len(d.actors) * (1 << (d.dimension - 1))**n
        # Every transition block, including its two endpoints and its exact inverse.
        if n:
            expected = {(g,a) for g in d.count[n-1] for a in d.edges[g]}
            seen = set()
            for h, intervals in d.intervals[n].items():
                boundary = 0
                for offset,size,g,a in intervals:
                    assert boundary == offset and size == d.count[n-1][g]
                    assert (g,a) not in seen
                    seen.add((g,a))
                    for i in {0,size-1}:
                        code = (n-1,g,i)
                        result = (n,h,offset+i)
                        assert d.append(code,a) == result and d.pop(result) == (code,a)
                    boundary += size
                    checked_blocks += 1
                assert boundary == d.count[n][h]
            assert seen == expected
        for g,c in d.count[n].items():
            for i in {0,c//2,c-1}:
                check_word(d,(n,g,i))
                checked_codes += 1
        # Distinct summaries are separated by an empty or single-sided legal test.
        for g,group in groups.items():
            f = d.maps[g]
            first = {a for a,b,p in group}
            last = {b for a,b,p in group}
            if n:
                assert all(a in d.edges[g] for a in last)
                assert all(compose(d.maps[singles[a]],f) in d.ids for a in first)
            assert len(group) == len({(p,tuple(p^(a==t) for t in first),
                                         tuple(p^(b==t) for t in last)) for a,b,p in group})
        singleton = [g for g in groups if len(endpoints(d.maps[g])) == 1]
        limits=widths(groups,audit=(n==d.cap))
        levels.append(dict(duration=n,max_terminal=max(limits.values()),
                           terminal_classes=sum(limits.values()),
                           singleton_terminal=dict(Counter(limits[g] for g in singleton)),effects=len(groups),words=sum(d.count[n].values()),
                           max_fibre=max(d.count[n].values()),repeat_classes=len(layer),
                           max_repeat=max(map(len,groups.values())),
                           singleton_sizes=dict(Counter(d.count[n][g] for g in singleton)),
                           singleton_repeat_classes=dict(Counter(len(groups[g]) for g in singleton))))
        if n < d.cap:
            update = Counter()
            for g,c in prefix_count.items():
                for h in prep[g]:
                    if h is not None:
                        update[h] += c
            prefix_count = update
    reps = {}
    for g in singleton:
        (x,y),=endpoints(d.maps[g])
        kind = 'fixed' if x==y else 'hit' if hit(x,y) else 'silent'
        if kind not in reps or g < reps[kind]:
            reps[kind] = g
    def group_example(g):
        c = d.count[d.cap][g]
        return [example(d,(d.cap,g,i)) for i in sorted({0,1,11,c-1}) if i<c]
    best = min(g for g,s in d.count[d.cap].items() if s == levels[-1]['max_fibre'])
    totals = Counter()
    for row in d.count:
        totals.update(row)
    result = dict(levels=levels,examples=group_example(best),checked_codes=checked_codes,
                  checked_blocks=checked_blocks,unknown_length_max=max(totals.values()),
                  representatives={k:group_example(g) for k,g in reps.items()},
                  repeat_multiplicities={k:[[a,b,p,t] for (a,b,p),t in sorted(groups[g].items())]
                                         for k,g in reps.items()})
    terminal=Terminal(d,layers)
    checks=0
    for g in reps.values():
        for (a,b,p),blocks in terminal.prepare(g).items():
            for offset,start,size in blocks:
                for i in {offset,offset+size-1}:
                    w=terminal.external(d.cap,(g,a,b,p),i)
                    assert terminal.internal(w)==((g,a,b,p),i)
                    assert summary(w)==(a,b,p)
                    j=1+i%(d.cap-1)
                    left,right=d.encode(w[:j]),d.encode(w[j:])
                    slot=terminal.finish(left,right)
                    assert slot==(g,start+i-offset)
                    assert terminal.recover(slot,left,True)==right
                    assert terminal.recover(slot,right,False)==left
                    checks+=1
    result['terminal_checks']=checks
    if d.dimension == 2:
        u,v = (1,1,2),(2,3,3)
        assert d.encode(u) == (3,6,0) and d.encode(v) == (3,6,1)
        assert summary(u)[2] == summary(v)[2]
        assert summary((1,)+u)[2] != summary((1,)+v)[2]
        assert d.encode((1,)+u)[1] == d.encode((1,)+v)[1]
        result['triple'] = [example(d,d.encode(w)) for w in (u,v)]
    else:
        assert levels[-1]['singleton_sizes'] == {991872:15,1053864:120,1075200:90}
        assert levels[-1]['singleton_repeat_classes'] == {128:225}
        assert levels[-1]['words'] == 244857285 and levels[-1]['max_repeat'] == 128
        assert result['examples'][0]['input']==10 and result['examples'][0]['output']==5
        # Transvections fixing the endpoints still move every such spelling.
        for g in singleton:
            (x,y),=endpoints(d.maps[g])
            z=next(t for t in d.actors if not hit(x,t) and not hit(y,t))
            w=d.decode((8,g,0))
            alt=tuple(a^z if hit(a,z) else a for a in w)
            assert alt!=w and d.encode(alt)[1]==g
        assert max(totals.values()) == 1220736
        assert levels[-1]['singleton_terminal']=={123984:15,134186:120,135744:90}
        assert levels[-1]['max_terminal']==135744
    return result

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Assertions must be enabled')
    output={}
    for dimension in (2,4):
        d=Recorder(dimension,8)
        output[str(dimension)]=r=check(d)
        print('Rank',dimension,'transition blocks',r['checked_blocks'],'sampled codes',r['checked_codes'])
        print(r['levels'][-1])
        print('Maximum if length unavailable at cap 8:',r['unknown_length_max'])
    Path(__file__).with_name('census.json').write_text(json.dumps(output,sort_keys=True,separators=(',',':'))+'\n')
