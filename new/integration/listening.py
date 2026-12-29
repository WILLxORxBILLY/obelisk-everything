"""Chronological old positive logs, censored machine, finite lower certificates."""
from collections import deque, Counter
from itertools import combinations
from native import replay, Path
from swapcheck import D, dot, run, W, U, edges, col, h, r, S

menu = dict(zip('ABCDEFGH', edges))
sites = set(range(1,9))
start = frozenset((1,2,3))
even = 'EEGHFFHG'
words = [W+U,U+W,W*2+U,W+U+W,(W+U)*2,(W+even)*2]
f = sum(1<<i for i,e in enumerate(edges) if 1 in e)
g = 32

def move(i,e):
    return next(iter(e-{i})) if i in e else i

def step(state,a):
    i,T,b = state
    e = menu[a]
    return move(i,e),frozenset(move(x,e) for x in T),b ^ int(a=='F' and i in e)

def track(w):
    z = (1,start,0)
    l = ''
    for a in w:
        if z[1]&menu[a]:
            l += a
        else:
            assert step(z,a)==z
        z = step(z,a)
    return z,l

def fired(w,x):
    hits = ''
    readings = []
    for a in w:
        i = ord(a)-65
        if dot(D[i],x):
            x ^= 1<<i
            hits += a
            readings.append(dot(D[2],x))
    return hits,readings,x

def cases():
    for w in words:
        (i,T,b),l = track(w)
        assert track(l)==((i,T,b),l)
        assert b==dot(g,run(w,f))
        x,y = 1,16
        logs = ''
        for a in w:
            k = ord(a)-65
            u,v = dot(x,D[k]),dot(y,D[k])
            if u or v:
                logs += a
            x ^= u<<k
            y ^= v<<k
        assert logs==l
        print(w, 'E fires, C readings, final mask',fired(w,16),'joint',l,'token',i,b)
    u,v = words[-2:]
    assert Counter(u)==Counter(v)
    for j in range(len(u)+1):
        for x in range(256):
            assert col(run(u[:j],col(x)))==col(run(v[:j],col(x)))
    for x in range(256):
        assert run(v,x)==0
        assert run(u,x)==(dot(x,h)*r ^ dot(x,r)*h)
    print('hard pair: equal counts, equal old prefix profiles, exact wedge vs zero')

def machine():
    # Each retained command meets the occupied triple. BFS provides
    # reachable prefixes for every desired configuration and bit.
    z = (1,start,0)
    queue = deque([z])
    paths = {z:''}
    while queue:
        x = queue.popleft()
        for a,e in menu.items():
            if x[1]&e:
                y = step(x,a)
                if y not in paths:
                    paths[y] = paths[x]+a
                    queue.append(y)
    assert len(paths)==336
    triples = ('123','123','123','146','135','568','167','138')
    states = [(i,frozenset(map(int,T)),b) for b in range(2)
              for i,T in enumerate(triples,1)]
    for x in states:
        assert track(paths[x])==(x,paths[x])
        print('prefix',x[0],x[2],paths[x] or 'empty')
    def separate(x,y):
        queue = deque([(x,y,'')])
        visited = set()
        while queue:
            p,q,w = queue.popleft()
            if p[2]!=q[2]:
                return w
            if (p,q) in visited:
                continue
            visited.add((p,q))
            for a,e in menu.items():
                if p[1]&e and q[1]&e:
                    queue.append((step(p,a),step(q,a),w+a))
        raise AssertionError((x,y))
    checks = 0
    for x,y in combinations(states,2):
        w = separate(x,y)
        l,m = paths[x]+w,paths[y]+w
        assert track(l)[1]==l and track(m)[1]==m
        assert dot(g,run(l,f))!=dot(g,run(m,f))
        if x[2]==y[2]==0:
            print('suffix',x[0],y[0],w)
        checks += 1
    print('common visible suffixes separating all',checks,'pairs including empty suffix')

def blind():
    # Route each matched pair to 13, switch EF vs EE, then undo.
    reach = {frozenset({1,3}):''}
    for _ in range(28):
        for t,w in list(reach.items()):
            for a,e in menu.items():
                reach.setdefault(frozenset(move(i,e) for i in t),w+a)
    assert len(reach)==28
    def observable(w,x):
        out = []
        for a in w:
            i = ord(a)-65
            if dot(D[i],x):
                out.append(a)
                x ^= 1<<i
            else:
                out.append('-')
        return ''.join(out)
    def pairmask(x):
        z=set()
        for i,e in enumerate(edges):
            if (x>>i)&1:
                z ^= e
        return z
    for x in sorted(S):
        t = pairmask(x)
        rest = sorted(sites-t)
        match = [t]+[rest[i:i+2] for i in range(0,6,2)]
        paths = [reach[frozenset(a)] for a in match]
        u,v = [''.join(w[::-1]+pair+w for w in paths) for pair in ('EF','EE')]
        assert observable(u,x)==observable(v,x)
        for j in range(256):
            assert run(v,j)==0
            assert run(u,j)==(dot(j,h)*r ^ dot(j,r)*h)
    print('one-target failures for all',len(S),'positive lifts, including timing of firings')

def source():
    lines = ['model Listening {','  port [A,B,C,D,E,F,G,H]',
             '  compare = '+str([[d>>j&1 for j in range(8)] for d in D]),'}']
    ends,parities = [],[]
    for j,w in enumerate(words):
        x = 'E'
        p = 'compare(E,C)'
        for k,a in enumerate(fired(w,16)[0]):
            z = f'u{j}v{k}'
            lines.append(f'{z} = produce({a},{x})')
            p = f'other({p},compare({z},C))'
            x = z
        ends.append(x)
        parities.append(p)
    # Two possible EF/EE reports. Observe only the second member
    # of each doublet. In these six histories the first is always E.
    inputs = []
    for w in words:
        i = 1
        data = []
        for a in track(w)[1]:
            if a in 'EF':
                data.append((int(i in menu[a]),int(a=='F')))
            i = move(i,menu[a])
        assert all(not b for _,b in data[::2])
        inputs.append((data[1::2]+[(0,0)])[:2])
    lines += ['read '+name+' = '+str([v[j][k] for v in inputs])
              for j,pair in enumerate([('inside','marked'),('later','again')])
              for k,name in enumerate(pair)]
    lines += ['read slot = other(change(inside,marked),change(later,again))',
              'read firstFour = ['+','.join(parities[:4])+']',
              'read truth = [0,1,1,0]',
              'prove force(firstFour,0,truth,0)',
              'prove force(firstFour,1,truth,1)',
              'prove derive([firstFour],truth)',
              'case ends = ['+','.join(ends)+']',
              'read pulse = ['+','.join(parities)+']',
              'read target = '+str([dot(g,run(w,f)) for w in words]),
              'read family = [0,0,1,1,2,2]',
              'read second = [0,0,1,1,0,0]',
              'read last = [0,0,0,0,1,1]']
    for a in menu:
        lines.append(f'prove covers(family,compare({a},ends))')
    lines += ['refute derive([second,last],target)',
              'refute derive([second,last,pulse],target)',
              'prove force(family,0,target,"free")',
              'prove force(family,1,target,"free")',
              'prove force(family,2,target,"free")',
              'prove force(family,3,target,"infeasible")',
              'refute covers(pulse,slot)',
              'prove derive([inside,marked,later,again],target)',
              'prove force(slot,0,target,0)','prove force(slot,1,target,1)']
    return '\n'.join(lines)+'\n'

if __name__=='__main__':
    import sys
    cases()
    machine()
    blind()
    path = Path('Listening.obl')
    if '--write' in sys.argv:
        path.write_text(source())
    assert path.read_text()==source()
    replay(path)
