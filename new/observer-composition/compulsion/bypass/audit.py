"""Observer 50. Positive turns only. Integers encode grades, little-endian."""
from itertools import combinations, permutations
from collections import Counter, deque

E = (22, 41, 73, 134, 97, 146, 148, 104)
U = (230, 217, 185, 118, 110, 157, 155, 103)


def linear(row):
    tab = [0]
    for a in row:
        tab += [x ^ a for x in tab]
    return tab


def frames(n):
    edges = list(combinations(range(n), 2))
    for mask in range(1 << len(edges)):
        a = [0] * n
        for k, (i,j) in enumerate(edges):
            if mask >> k & 1:
                a[i] |= 1 << j
                a[j] |= 1 << i
        s = {0}
        for _ in range(n):
            s |= {j for j in range(n) if any(a[i] >> j & 1 for i in s)}
        if len(s) == n:
            yield tuple(a)


def routes(rows, x, y):
    """Return sorted (cost, helper, word) and distance from {x,y}."""
    n = len(rows)
    assert rows[x] >> y & 1 and x != y
    paths = {x:(x,), y:(y,)}
    # x first chooses an x path whenever a shortest one exists.
    todo = deque([x,y])
    while todo:
        i = todo.popleft()
        for j in range(n):
            if j not in paths and rows[i] >> j & 1:
                paths[j] = paths[i] + (j,)
                todo.append(j)
    assert len(paths) == n
    ports = []
    for r, path in paths.items():
        if r in (x,y):
            continue
        prep = [(i,r) for i in path[-2:0:-1]]
        near = path[1]
        if rows[near] >> x & 1:
            if rows[near] >> y & 1:
                mid = [(r,y),(x,r)] * 2
            else:
                mid = [(x,r),(r,y)] * 2
        else:
            mid = [(y,r),(r,y),(x,r),(r,y),(y,r)]
        w = prep + mid + prep[::-1]
        assert len(w) == 2*(len(path)-1) + 2 + (path[0]==y)
        ports.append((len(w),r,w))
    return sorted(ports), [len(paths[i])-1 for i in range(n)]


def hit(h, i, j):
    return h[:j] + (h[i]^h[j],) + h[j+1:]


def shortest(t, h, x, y, blocked, limit):
    """Bidirectional breadth-first search in literal frames with slot bans."""
    steps = [(i,j) for i,j in permutations(range(len(h)),2)
             if tuple(sorted((i,j))) not in blocked]
    end = hit(h,x,y)
    a, b = {h}, {end}
    reached, other = set(a), set(b)
    for d in range(1,limit+1):
        fresh = set()
        for f in a:
            for i,j in steps:
                if (t[f[i]] & f[j]).bit_count() % 2:
                    g = hit(f,i,j)
                    if g in other:
                        return d
                    if g not in reached:
                        fresh.add(g)
        reached.update(fresh)
        a,b,reached,other = b,fresh,other,reached
    return None


def check(rows, x, y, search):
    n = len(rows)
    t = linear(rows)
    h = tuple(1<<i for i in range(n))
    ports,d = routes(rows,x,y)
    assert len(ports) == n-2
    used = {('slot', min(x,y), max(x,y)), ('grade', min(h[x],h[y]),max(h[x],h[y]))}
    blocked = {tuple(sorted((x,y)))}
    for cost,r,w in ports:
        f = h
        own = set()
        for i,j in w:
            assert (t[f[i]]&f[j]).bit_count()%2
            own.add(('slot', min(i,j), max(i,j)))
            own.add(('grade', min(f[i],f[j]), max(f[i],f[j])))
            own.add(('grade', min(f[i],f[j]^f[i]), max(f[i],f[j]^f[i])))
            selected = [p for p in range(n) if (f[i]|f[j]) >> p & 1]
            assert [p for p in selected if d[p]>=d[r]] == [r]
            assert [p for p in (i,j) if d[p]>=d[r]] == [r]
            f = hit(f,i,j)
        assert f == hit(h,x,y)
        assert used.isdisjoint(own)
        used.update(own)
        if search:
            assert shortest(t,h,x,y,blocked,cost) == cost
        blocked.add(tuple(sorted((x,r))))
    assert len(blocked) == n-1
    return tuple(c for c,_,_ in ports)


def detour_distance(t, start, end, avoid_slot, avoid_grade):
    # Both orientations of a slot are forbidden, but grade exclusion is
    # tested before each actual contact, hence the backwards search tests
    # the predecessor. This gives a lower bound even without safe reversal.
    steps = [(i,j) for i,j in permutations(range(8),2) if {i,j} not in avoid_slot]
    a,b = {start},{end}
    seen,other = set(a),set(b)
    for d in range(1,8):
        fresh = set()
        for v in a:
            for i,j in steps:
                if not (t[v[i]] & v[j]).bit_count()%2:
                    continue
                u = hit(v,i,j)
                pre = v if d%2 else u
                if {pre[i],pre[j]} in avoid_grade:
                    continue
                if u in other:
                    return d
                if u not in seen:
                    fresh.add(u)
        seen.update(fresh)
        a,b,seen,other = b,fresh,other,seen
    return None


def signed():
    # X,Y,Z square to -1, reorder the factors into X^a Y^b Z^c.
    # Low three bits specify (a,b,c), high bit is the central sign.
    for rows,index in [((6,1,1),(2,3)),((6,5,3),(1,2)),((2,5,2),(2,3))]:
        active = linear(rows)
        law = linear([(v & ((1<<i)-1)) | (1<<i) for i,v in enumerate(rows)])
        def write(v,i,j,inverse=False):
            a,b = v[i],v[j]
            assert (active[a&7]&b).bit_count()%2
            product = a^b^((((law[b&7]&a).bit_count() ^ int(inverse))%2)<<3)
            return v[:j]+(product,)+v[j+1:]
        mid = routes(rows,0,1)[0][0][2]
        for sign in range(8):
            initial = tuple((1<<i) | (((sign>>i)&1)<<3) for i in range(3))
            for parity in (0,1):
                aimed = write(initial,0,1)
                aimed = (*aimed[:2],aimed[2]^(parity<<3))
                oriented = repeated = initial
                for k,(i,j) in enumerate(mid):
                    inv = k==index[parity]
                    oriented=write(oriented,i,j,inv)
                    for _ in range(3 if inv else 1):
                        repeated=write(repeated,i,j)
                assert repeated == oriented == aimed
        start = (1,2,4)
        goal = write(start,0,1)
        reached = {start:0}
        queue=[start]
        for src in queue:
            if src==goal:
                break
            for i,j in [(0,2),(2,0),(1,2),(2,1)]:
                if (active[src[i]&7] & src[j]).bit_count()%2:
                    dst=write(src,i,j)
                    if dst not in reached:
                        reached[dst]=reached[src]+1
                        queue.append(dst)
        assert reached[goal] == len(mid)+2
        print('Triple signs all eight assignments and both preparation parities',rows,
              'forward-only minimum with slot 01 forbidden', reached[goal])


def main():
    signed()
    for n in range(3,6):
        total = hits = bfs = 0
        for a in frames(n):
            total += 1
            for i,j in permutations(range(n),2):
                if a[i]>>j & 1:
                    # Every graph is labelled, so 0->1 ranges over all rooted types.
                    check(a,i,j,(i,j)==(0,1))
                    hits += 1
                    bfs += (n-2)*int((i,j)==(0,1))
        print('n',n,'connected tables',total,'directed hits',hits,'exact distance checks',bfs)
    for n in range(3,16):
        path = tuple(((1 << i) >> 1) | ((1 << (i+1)) % (1 << n)) for i in range(n))
        assert check(path,0,1,n<=6)==tuple(2*k+3 for k in range(1,n-1))
    print('Path extremizers n = 3 through 15. Literal distance checks through n = 6.')
    # Every opening hit on both installations.
    for name,a in [('E',E),('U',U)]:
        hist=Counter()
        for x,y in permutations(range(8),2):
            if a[x] >> y & 1:
                hist[check(a,x,y,True)] += 1
        print(name,'minimax lengths k = 1 through 6',sorted(hist.items()))
        assert hist == ({(4,4,5,5,6,7):24} if name=='E'
                        else {(4,4,4,4,5,5):32,(4,4,4,4,6,6):8})
    # Replay the 49 chain avoiding both slot pairs and both initial grade
    # pairs and the intermediate relay pair in a single positive history.
    for name,a in [('E',E),('U',U)]:
        t=linear(a)
        h=tuple(1<<i for i in range(8))
        avoid_slot=[{0,1},{1,2}]
        avoid_grade=[{1,2},{2,4},{3,4}]
        f=h
        path=[]
        for x,y in [(0,1),(1,2)]:
            b=tuple(sum(((t[z]&v).bit_count()%2)<<i for i,v in enumerate(f)) for z in f)
            for cost,r,w in routes(b,x,y)[0]:
                g=f
                for i,j in w:
                    assert (t[g[i]]&g[j]).bit_count()%2
                    if ({i,j} in avoid_slot or {g[i],g[j]} in avoid_grade
                            or {g[i],g[i]^g[j]} in avoid_grade):
                        break
                    g=hit(g,i,j)
                else:
                    assert g==hit(f,x,y)
                    path += w
                    f=g
                    break
            else:
                raise AssertionError
        assert f == hit(hit(h,0,1),1,2)
        assert len(path) == 8
        print(name,'49 with five exclusions preserving midpoint', ' '.join(str(i)+str(j) for i,j in path))
        route = ('15 51 05 51 52 15 52' if name=='E' else '32 13 31 03 32 31 13')
        steps = [tuple(map(int,k)) for k in route.split()]
        def replay(v,ops):
            for i,j in ops:
                assert {i,j} not in avoid_slot and {v[i],v[j]} not in avoid_grade
                assert (t[v[i]]&v[j]).bit_count()%2
                v = hit(v,i,j)
            return v
        assert replay(h,steps)==f and replay(f,steps[::-1])==h
        assert detour_distance(t,h,f,avoid_slot,avoid_grade)==len(steps)
        print(name,'49 with five exclusions endpoint minimum',len(steps),route)
    print('Bypass audit passed.')


if __name__=='__main__':
    main()
