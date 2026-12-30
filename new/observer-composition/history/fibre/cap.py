"""Terminal codes when one operand is promised to the inverse. No refusal test."""
from collections import Counter, defaultdict


def color(counts):
    """Partition parallel edges into intervals of colors, no expansion into words."""
    rows = sorted({a for a,b in counts})
    cols = sorted({b for a,b in counts})
    n = max(len(rows),len(cols))
    rows += list(range(-n,-len(rows)))
    cols += list(range(-n,-len(cols)))
    left, right = Counter(), Counter()
    for (a,b), size in counts.items():
        left[a] += size
        right[b] += size
    delta = max(max(left.values()),max(right.values()))
    matrix = Counter(counts)
    # Balance by adding parallel dummy edges in cells with two deficits.
    for a in rows:
        for b in cols:
            d = min(delta-left[a], delta-right[b])
            if d:
                matrix[a,b] += d
                left[a] += d
                right[b] += d
    assert all(left[a] == delta for a in rows)
    assert all(right[b] == delta for b in cols)
    intervals = defaultdict(list)
    used = Counter()
    start = 0
    while start < delta:
        owner = {}
        def augment(a, seen):
            for b in cols:
                if not matrix[a,b] or b in seen:
                    continue
                seen.add(b)
                if b not in owner or augment(owner[b],seen):
                    owner[b] = a
                    return True
            return False
        for a in rows:
            if not augment(a,set()):
                raise AssertionError('no perfect matching in regular graph')
        amount = min(matrix[a,b] for b,a in owner.items())
        assert amount > 0
        for b,a in owner.items():
            matrix[a,b] -= amount
            retain = min(amount, counts.get((a,b),0)-used[a,b])
            if retain:
                intervals[a,b].append((used[a,b],start,retain))
                used[a,b] += retain
        start += amount
    assert used == counts and not any(matrix.values())
    # Inspect every block and certify row and column disjointness.
    for side in (0,1):
        allocated = defaultdict(list)
        for pair,blocks in intervals.items():
            previous = 0
            for offset,j,k in blocks:
                assert offset == previous and k>0
                previous += k
                allocated[pair[side]].append((j,j+k))
            assert previous == counts[pair]
        for blocks in allocated.values():
            end = 0
            for j,h in sorted(blocks):
                assert end <= j < h <= delta
                end = h
    return delta,dict(intervals)


def widths(groups, audit=False):
    result = {}
    for g, group in groups.items():
        by_parity = defaultdict(dict)
        for (a,b,p),size in group.items():
            by_parity[p][a,b]=size
        total=0
        for p,counts in by_parity.items():
            rows,cols=Counter(),Counter()
            for (a,b),size in counts.items():
                rows[a]+=size
                cols[b]+=size
            delta=max(max(rows.values()),max(cols.values()))
            if audit:
                assert color(counts)[0]==delta
            total+=delta
        result[g]=total
    return result


class Terminal:
    """Delegates subterminal state encoding to Recorder. Terminal-only API below."""
    def __init__(self,recorder,layers):
        self.d=recorder
        self.layers=layers
        self.H=recorder.cap
        self.coloring={}

    def prepare(self,g):
        if g in self.coloring:
            return self.coloring[g]
        cells=defaultdict(dict)
        for (h,a,b,p),count in self.layers[-1].items():
            if g==h:
                cells[p][a,b]=count
        start=0
        slots={}
        for p in sorted(cells):
            width,blocks=color(cells[p])
            for (a,b),parts in blocks.items():
                slots[a,b,p]=[(offset,x+start,s) for offset,x,s in parts]
            start+=width
        self.coloring[g]=slots
        return slots

    def predecessors(self,n,g,a,b,p):
        for off,size,h,t in self.d.intervals[n][g]:
            if t!=b:
                continue
            if n==1:
                if a==b and p==0:
                    yield (0,0,0,0),1
                continue
            for c in self.d.actors:
                key=(h,a,c,p^(c==b))
                amount=self.layers[n-1].get(key,0)
                if amount:
                    yield key,amount

    def internal(self,w):
        if not w:
            return (0,0,0,0),0
        prev,i=self.internal(w[:-1])
        h,f,t,p=prev
        b=w[-1]
        key=(self.d.edges[h][b],f or b,b,p^(t==b))
        for prior,size in self.predecessors(len(w),*key):
            if prior==prev:
                return key,i
            i+=size
        raise AssertionError('missing predecessor')

    def external(self,n,key,i):
        if not n:
            assert key==(0,0,0,0) and i==0
            return ()
        for prior,size in self.predecessors(n,*key):
            if i<size:
                return self.external(n-1,prior,i)+(key[2],)
            i-=size
        raise AssertionError('invalid internal rank')

    def finish(self,left,right):
        if left[0]+right[0]!=self.H or min(left[0],right[0])<1:
            raise ValueError('need two nonempty blocks filling the horizon')
        w=self.d.decode(left)+self.d.decode(right)
        (g,a,b,p),i=self.internal(w)
        for offset,start,size in self.prepare(g)[a,b,p]:
            if offset<=i<offset+size:
                return g,start+i-offset
        raise AssertionError('missing color')

    def recover(self,final,known,is_left):
        g,j=final
        w=self.d.decode(known)
        if not (0<len(w)<self.H):
            raise ValueError('use identity case directly')
        k=0 if is_left else -1
        for (a,b,p),blocks in self.prepare(g).items():
            if (a,b)[k]!=w[k]:
                continue
            for offset,start,size in blocks:
                if start<=j<start+size:
                    whole=self.external(self.H,(g,a,b,p),offset+j-start)
                    if is_left and whole[:len(w)]==w:
                        return self.d.encode(whole[len(w):])
                    if not is_left and whole[-len(w):]==w:
                        return self.d.encode(whole[:-len(w)])
        raise ValueError('outside promised inverse domain')
