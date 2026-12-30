"""Local controls for WIDTH.md. Only the Python standard library is needed."""
from collections import Counter, defaultdict
from itertools import combinations


def ceil(n, d):
    return (n + d - 1) // d


def path_checks():
    trials = exclusions = 0
    for m in range(3, 34):
        for t in range(1, 4*m + 1):
            # Independent simultaneous integer updates, open boundary T at left.
            f = [t] + [1]*(m-1) + [0]
            for _ in range(t*m+1):
                nxt = [t] + [max(f[i], ceil(f[i-1] + f[i+1], 2))
                             for i in range(1, m)] + [0]
                if nxt == f:
                    break
                f = nxt
            else:
                raise AssertionError("path iteration")
            q, r = divmod(t, m)
            assert [f[i]-f[i+1] for i in range(m)] == [q]*(m-r)+[q+1]*r
            assert f[1]+f[-2] == t + bool(r)
            trials += 1
            for h in range(m):
                got = sum(t+j+int((t+j) % m != 0) for j in range(m) if j != h)
                expect = (m-1)*t + m*(m-1)//2 - h + m-2 + int((t+h) % m == 0)
                assert got == expect
                exclusions += 1
    print(f"Path controls: {trials} endpoints, {exclusions} excluded-offset totals")


def pair(a, b):
    return tuple(sorted((a, b)))


class Bags:
    def __init__(self):
        self.nodes = []
        self.edges = []

    def attach(self, labels, *children):
        j = len(self.nodes)
        self.nodes.append(set(labels))
        self.edges.extend((j, i) for i in children)
        return j

    def extend(self, paths):
        # For every wire use a bag containing its endpoints, then subdivide it.
        location = {pair(a,b):i for i,bag in enumerate(self.nodes)
                    for a,b in combinations(bag,2)}
        for p in paths:
            u, v = p[0], p[-1]
            root = location[pair(u,v)]
            for w in p[1:-1]:
                root = self.attach([u, v, w], root)
                u = w

    def check(self, vertices, edges):
        # Coverage, tree and running-intersection tests, including every delay.
        parent = list(range(len(self.nodes)))

        def find(i):
            while parent[i] != i:
                i = parent[i]
            return i

        assert len(self.edges) == len(parent)-1
        occ = Counter(a for b in self.nodes for a in b)
        assert set(occ) == set(vertices)
        for i,j in self.edges:
            a,b = find(i),find(j)
            assert a != b
            parent[a] = b
            occ.subtract(self.nodes[i] & self.nodes[j])
        assert set(occ.values()) == {1}
        present = {pair(a,b) for bag in self.nodes for a,b in combinations(bag,2)}
        assert all(pair(a,b) in present for a,b in edges if a != b)
        return max(map(len,self.nodes)) - 1


def var(i):
    return 2*i


def row(i):
    return 2*i+1


class Model:
    def __init__(self):
        self.wires = []
        self.loop = []
        self.walk = set()
        self.state = Bags()
        self.inc = Bags()

    def new(self, loop=False):
        k = len(self.loop)
        self.loop.append(loop)
        return k

    def center(self, i):
        return row(i) if self.loop[i] else var(i)

    def link(self, s, t):
        assert s != t
        self.wires.append((s,t))

    def bag(self, labels, *kids):
        return (self.state.attach(labels, *(k[0] for k in kids)),
                self.inc.attach([self.center(i) for i in labels], *(k[1] for k in kids)))

    def tree(self, left, ports, plans):
        if len(plans) == 1:
            return plans[0][1](self,left,ports)
        m = len(plans)//2
        a,b = plans[:m],plans[m:]
        aa = set().union(*(p[0] for p in a))
        bb = set().union(*(p[0] for p in b))
        assert aa | bb == ports.keys()
        s = self.new()
        self.link(left,s)
        dest = dict(ports)
        for name in sorted(aa & bb):
            dest[name] = self.new(True)
            self.link(dest[name],ports[name])
        ba = self.tree(s,{n:dest[n] for n in sorted(aa)},a)
        rchild = self.tree(s,{n:dest[n] for n in sorted(bb)},b)
        if len(ports)==3:
            # Only at an occurrence divider root. One shared nonfeedback join.
            assert left == ports['f'] and len(aa & bb) == 1
            common, = aa & bb
            assert common != 'f' and len(aa) == len(bb) == 2
            middle = self.bag([s,*dest.values()],ba,rchild)
            return self.bag([*ports.values(),dest[common]],middle)
        if len(aa & bb)==2:
            # Triangulate the four-cycle of two ports and their joins.
            a,b = sorted(aa & bb)
            middle = self.bag([s,ports[a],*dest.values()],ba,rchild)
            middle = self.bag([s,*ports.values(),dest[b]],middle)
        else:
            middle = self.bag([s,*ports.values(),*dest.values()],ba,rchild)
        return self.bag([left,s,*ports.values()],middle)

    def color(self, q):
        # The hub has ID zero. All other original vertices receive on zero.
        n = len(self.loop)
        letter = [0]*n
        direct = set()
        spaths, ipaths = [], []
        arcs = []
        for u,v in self.wires:
            chain = [u]
            k = q-1 if u == 0 else int(u in direct or self.loop[u])
            direct.add(u)
            for i in range(k):
                chain.append(self.new(True))
                letter.append(1-(i%2))
            chain.append(v)
            arcs.extend(zip(chain, chain[1:]))
            spaths.append(chain)
            a = [self.center(u)]
            if self.loop[u]:
                a.append(var(u))
            for x in chain[1:-1]:
                a.extend([row(x),var(x)])
            a.append(row(v))
            if not self.loop[v] and v not in self.walk:
                a.append(var(v))
            ipaths.append(a)
        self.state.extend(spaths)
        self.inc.extend(ipaths)
        arcs.extend((i,i) for i,t in enumerate(self.loop) if t)
        assert len({(s,letter[t]) for s,t in arcs}) == len(arcs)
        pred = [[] for _ in self.loop]
        for s,t in arcs:
            pred[t].append(s)
        assert max(map(len,pred)) == 3
        width = self.state.check(range(len(pred)),arcs)
        ip = [(var(i),row(t)) for t,S in enumerate(pred) if S for i in set(S+[t])]
        iw = self.inc.check([var(i) for i in range(len(pred))] +
                            [row(i) for i,S in enumerate(pred) if S],ip)
        primal = Bags()
        primal.nodes = [b.union(*(pred[i] for i in b)) for b in self.state.nodes]
        primal.edges = self.state.edges
        pw = primal.check(range(len(pred)),[e for t,S in enumerate(pred)
                                             for e in combinations(set(S+[t]),2)])
        assert len(pred)-q <= 2*(n-1)
        return (width,iw,pw),pred


def wire(name):
    def build(g, u, ports):
        v = ports[name]
        g.link(u,v)
        return g.bag([u,v])
    return {name},build


def divider(m, chosen=0):
    d = 1 << (m-1).bit_length()
    nonfeedback = sorted([['c']*chosen,['r']*(m-chosen)],key=len,reverse=True)
    names = ['f']*(d-m) + nonfeedback[0] + nonfeedback[1]
    def build(g,u,ports):
        if d == 1:
            return wire(names[0])[1](g,u,ports)
        z = g.new(True)
        g.link(u,z)
        target = dict(ports)
        if d > m:
            target['f'] = z
        root = g.tree(z,target,[wire(n) for n in names])
        return g.bag([u,z,*ports.values()],root)
    return set(names)-{'f'},build


def group(terms, modulus, unit):
    def build(g,u,ports):
        v = ports['r']
        c,a = g.new(True),g.new(True)
        g.link(a,v)
        plans = [divider(m,k) for m,k in terms] + [wire('r')]*(4-len(terms))
        kids = [g.tree(u,{'c':c,'r':a},plans),divider(modulus)[1](g,c,{'r':a})]
        if unit:
            w = g.new()
            g.link(w,c)
            kids.append(g.bag([w,c]))
        return g.bag([u,v,c,a],*kids)
    return {'r'},build


def loss(b):
    def build(g,u,ports):
        s,v = g.new(),ports['r']
        g.link(u,s)
        if b == 1:
            g.link(s,v)
            return g.bag([u,s,v])
        a = g.new(True)
        g.link(s,a)
        g.link(a,v)
        child = loss(b-1)[1](g,s,{'r':a})
        return g.bag([u,s,v],g.bag([s,v,a],child))
    return {'r'},build


def walk(m,offset):
    def build(g,u,ports):
        v = ports['r']
        prev = u
        extra = []
        for _ in range(offset):
            t,h = g.new(True),g.new()
            g.link(prev,t)
            g.link(h,t)
            extra.append((prev,t,h))
            prev = t
        a = g.new(True)
        g.link(a,v)
        sites = [g.new() for _ in range(m-1)]
        g.walk.update(sites)
        g.link(prev,sites[0])
        g.link(sites[0],a)
        g.link(sites[-1],a)
        ds = di = None
        for j in reversed(range(m-2)):
            x,y = sites[j:j+2]
            g.link(x,y)
            g.link(y,x)
            ds = g.state.attach([a,x,y],*(() if ds is None else (ds,)))
            di = g.inc.attach([row(a),row(x),row(y),var(y)],*(() if di is None else (di,)))
            di = g.inc.attach([row(a),row(x),var(x),row(y)],di)
        ds = g.state.attach([prev,a,sites[0]],ds)
        di = g.inc.attach([g.center(prev),row(a),row(sites[0])],di)
        root = g.bag([prev,a,v],(ds,di))
        for x,t,h in reversed(extra):
            root = g.bag([x,v,t],root,g.bag([t,h]))
        return root
    return {'r'},build


def run(name,plans,f,y,q,expected,limits):
    g = Model()
    hub = g.new(True)
    g.tree(hub,{'r':hub},plans)
    widths,pred = g.color(q)
    assert all(a<=b for a,b in zip(widths,limits))
    x = f*y
    cap = [x]+[1]*(len(pred)-1)
    for _ in range(2000):
        nxt = [x]+[max(1,ceil(sum(cap[j] for j in sources),2)) for sources in pred[1:]]
        if nxt == cap:
            break
        cap = nxt
    else:
        raise AssertionError("fixture budget")
    assert sum(cap[j] for j in pred[0] if j != 0) == expected <= x
    assert all(sum(cap[j] for j in sources) <= 2*cap[i] for i,sources in enumerate(pred))
    assert max(cap) <= 2*x and q*x <= sum(cap) <= (q+2*(len(pred)-q))*x
    print(f"{name}: {len(pred)} labels, widths (state, incidence, primal) <= {widths}, "
          f"hub {x}, return {expected}, total {sum(cap)}")


def main():
    path_checks()
    y,b,q = 2**15,4,8
    leak = sum(ceil(y,1<<i) for i in range(1,b+1))
    m,h = 7,2
    paths = [walk(m,j) for j in range(m) if j!=h] + [loss(b),wire('r')]
    want = 7*y + m*(m-1)//2-h + m-2 + int((y+h)%m==0) + leak
    run("Endpoint path",paths,8,y,q,want,(2,3,8))
    terms = [(7,3),(9,4),(13,9)]
    mod = 11
    def plain(g,u,ports):
        return g.tree(u,ports,[loss(b),divider(5),wire('r'),wire('r')])
    selected = sum(k*ceil(y,m) for m,k in terms) + 1
    want = (sum((m-k)*ceil(y,m) for m,k in terms) + mod*ceil(selected,mod) +
            3*y + 5*ceil(y,5) + leak)
    run("Grouped dividers",[group(terms,mod,1),({'r'},plain)],8,y,q,want,(3,3,11))


if __name__ == '__main__':
    main()
