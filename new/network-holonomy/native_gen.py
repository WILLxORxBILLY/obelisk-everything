"""Generate finite native controls from actual named lines. Run with --write to regenerate."""
from itertools import combinations
from pathlib import Path
import sys

def header(name,ports):
    assert len(ports)%2==0
    pts=','.join(f'{p}=[40,{i+1}]' for i,p in enumerate(ports))
    B=[[int(i^j==1) for j in range(len(ports))] for i in range(len(ports))]
    return [f'model {name} {{',f' port [{pts}]',f' compare = {B}','}']

def book():
    m=5
    tips=[f's{i}' for i in range(1,m+1)]
    b=header('Book',['p','q','r']+tips)
    b+=['line A = line(p,q)','line B = line(q,r)','line T = line(p,r)',
        'line qp = line(q,p)','line rp = line(r,p)','line rq = line(r,q)',
        'one = other(p,q)','prove compose(A,B)','refute witness(T,A,B)',
        'prove compose(qp,T)','prove compose(T,rq)']
    for i,s in enumerate(tips,1):
        b += [f'line S{i} = line({s},q)',f'line R{i} = line(q,{s})',
              f'prove witness(S{i},A,B)', f'prove compose(A,R{i})',f'prove compose(S{i},B)']
        cs=','.join('T' if j==i else f'S{i}' for j in range(m+1))
        b += [f'case pages{i} = [{cs}]',f'read x{i} = compare(p,pages{i})']
    def xor(row):
        out='x'+str(row[0])
        for i in row[1:]: out=f'other({out},x{i})'
        return out
    for k in range(3):
        row=[i for i in range(1,m+1) if (i>>k)&1]
        b.append(f'read h{k} = {xor(row)}')
        # First endpoint is separately installed as an actor. Each slot is charged.
        res=[]
        for j in range(m+1):
            y='q'
            for i in row:
                actor='p' if i==j else tips[i-1]
                y=f'turn({actor},{y})'
            res.append(y)
        b += [f'case results{k} = ['+','.join(res)+']',f'read z{k} = compare(q,results{k})']
        for val in (0,1): b.append(f'prove force(h{k},{val},z{k},{val})')
    # Test each two-rail omission after all three sensors exist.
    b += ['refute covers([z0,z1],x4)','refute covers([z1,z2],x1)','refute covers([z0,z2],x2)']
    for i in range(1,m+1):
        b += [f'prove covers([z0,z1,z2],x{i})',f'prove derive([z0,z1,z2],x{i})']
    return [s for s in b if s]

def contact(u,v):
    shared,=set(u)&set(v)
    a,=set(u)-{shared}
    c,=set(v)-{shared}
    return f'prove compose(L{a}{shared},L{shared}{c})'

def sub():
    ports='abcdefgh'
    b=header('Subdivide',ports)
    roots=[ports[2*i:2*i+2] for i in range(4)]
    for a in ports:
        for c in ports:
            if a!=c: b.append(f'line L{a}{c} = line({a},{c})')
    # Edge lifts are independently oriented for the two genuine junction tests.
    # The actual names/lines in each of the eight configurations are listed in the cases below.
    cases=[[] for _ in range(6)]
    for sig in range(8):
        for k,(i,j) in enumerate(combinations(range(4),2)):
            u,v=roots[i],roots[j]
            w=u[0]+v[0 if k<3 else (sig>>(k-3))&1]
            cases[k].append('L'+w)
            b.extend([contact(u,w),contact(w,v)])
    for k,ls in enumerate(cases): b.append(f'case edges{k} = ['+','.join(ls)+']')
    for k in range(3,6):
        v=roots[list(combinations(range(4),2))[k][1]]
        b += [f'read t{k} = compare({v[1]},edges{k})']
    for i in range(3,6):
        rest=','.join(f't{j}' for j in range(3,6) if j!=i)
        b += [f'refute covers([{rest}],t{i})']
    return b

def saturated():
    ports='abcd'
    b=header('Dual',ports)
    E=list(combinations(ports,2))
    for a,c in E:
        b.append(f'line L{a}{c} = line({a},{c})')
    for K in combinations(E,3):
        if not all(set(x)&set(y) for x,y in combinations(K,2)):continue
        for dual in (False,True):
            edges=[sorted(set(ports)-set(e)) if dual else e for e in K]
            test='prove' if set.intersection(*map(set,edges)) else 'refute'
            b.append(test+' witness('+','.join('L'+''.join(e) for e in edges)+')')
    return b

if __name__=='__main__':
    assert __debug__
    for name,fn in [('Book',book),('Subdivide',sub),('Dual',saturated)]:
        f=Path('native',name+'.obl')
        data='\n'.join(fn())+'\n'
        if sys.argv[1:]==['--write']: f.write_text(data)
        assert f.read_text()==data
    print('Network sources match generators.')
