"""Separate histories. Fixed-pair transport and a native positive witness."""
from collections import Counter, deque
from itertools import combinations
from listening import S, menu, fired, run, r, h, dot, g, f, track, Path, replay, D, col

u = 'ABEFGHEFHGCDGHEFHGDC'
v = 'EFABGHEEHGCDGHFFHGDC'

def gap(w,z):
    return all(run(w,j)^run(z,j)==(dot(j,h)*r ^ dot(j,r)*h) for j in range(256))

def align():
    assert Counter(u)==Counter(v) and gap(u,v)
    for w in (u,v):
        print(w,'A,E,AE',*[fired(w,x)[0] for x in (1,16,17)],
              'joint',track(w)[1],'answer',dot(g,run(w,f)))
    assert dot(g,run(u,f))==0 and dot(g,run(v,f))==1
    # Use only the original tree to transport pairs. Profiles suffice
    # to select a route, then test the actual formal lifts and all columns.
    start = col(1),col(16)
    routes = {start:''}
    q = deque([start])
    while q:
        x,y = q.popleft()
        for a in 'ABCDEGH':
            j = ord(a)-65
            p = (x^D[j]*(x>>j&1),y^D[j]*(y>>j&1))
            if p not in routes:
                routes[p] = a+routes[x,y]
                q.append(p)
    assert len(routes)==336
    cases = 0
    for x,y in combinations(sorted(S),2):
        if not dot(x,col(y)):
            continue
        p = routes[col(x),col(y)]
        a,b = p+u,p+v
        assert all(fired(a,t)[0]==fired(b,t)[0] for t in (x,y))
        assert fired(a,x^y)[0]!=fired(b,x^y)[0]
        assert gap(a,b)
        cases += 1
    print('intersecting positive lift pairs',cases,'all 256 columns checked for each')
    assert cases==672

def source():
    lines = ['model Triangle {','  port [A,B,C,D,E,F,G,H]',
             '  compare = '+str([[d>>j&1 for j in range(8)] for d in D]),'}',
             'R = produce(A,E)']
    for x,name in [(1,'A'),(16,'E'),(17,'R')]:
        last = []
        for j,w in enumerate((u,v)):
            t = name
            for k,a in enumerate(fired(w,x)[0]):
                z = f't{name}{j}v{k}'
                lines.append(f'{z} = produce({a},{t})')
                t = z
            last.append(t)
        lines.append('case end'+name+' = ['+','.join(last)+']')
    lines.extend(['case early = [tR0v0,tR1v0]',
                  'read target = [0,1]',
                  'read first = compare(E,early)',
                  'read zero = [0,0]'])
    for name in 'AER':
        for a in menu:
            lines.append(f'prove force(zero,0,compare({a},end{name}))')
    lines.extend(['refute derive([zero],target)','prove force(zero,0,target,"free")',
                  'prove derive([first],target)','prove force(first,0,target,0)',
                  'prove force(first,1,target,1)'])
    return '\n'.join(lines)+'\n'

if __name__=='__main__':
    import sys
    align()
    path = Path('Triangle.obl')
    if '--write' in sys.argv:
        path.write_text(source())
    assert path.read_text()==source()
    replay(path)
