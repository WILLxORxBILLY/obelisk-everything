"""One final positive call. Use actual supports to choose tests, not a supplied linear map."""
from itertools import combinations
from pathlib import Path

def pairs(n):
    return list(combinations(range(n),2))

def wedge(n,x,y):
    w=0
    for k,(i,j) in enumerate(pairs(n)):
        if ((x>>i & y>>j) ^ (x>>j & y>>i)) & 1:
            w |= 1<<k
    return w

def parity(w):
    return w.bit_count()&1

def basis_add(rows,x):
    while x:
        k=x.bit_length()-1
        if k not in rows:
            rows[k]=x
            return True
        x ^= rows[k]
    return False

def plan(n):
    a,b,c = 1,2,4
    xs = [1<<i for i in range(3,n)]
    u,v = a^b,b^c
    yield a,b
    yield b,c
    for x in xs:
        yield u,x
        yield v,x
    for x in xs:
        yield u^x,c
    for x,y in combinations(xs,2):
        yield u^x,v^y
    yield u,c

def target(n):
    # B touches everyone. Extra vertices form a clique.
    return sum(1<<k for k,e in enumerate(pairs(n)) if 1 in e or e[0]>=3)

def demo(n):
    m=n*(n-1)//2
    actual=target(n)
    delta=((1<<m)-1) ^ 1 ^ (1<<pairs(n).index((1,2)))
    record,live={},[1<<i for i in range(n)]
    for j,(x,y) in enumerate(plan(n)):
        assert x in live and y in live
        r=wedge(n,x,y)
        assert parity(r&actual)==1 and parity(r&delta)==(j==m-1)
        assert basis_add(record,r)
        live.append(x^y)
    assert len(record)==m and len(live)==n+m and delta.bit_count()==m-2
    print('items',n,'positive calls',len(record),'settled by last',delta.bit_count(),
          'present items',len(live))

def exhaustive(n):
    # Fix the witnessed positive bit ab. For each pair of possible worlds
    # close all initially present items under every agreeing positive test.
    m=n*(n-1)//2
    xy={(x,y):wedge(n,x,y) for x in range(1,1<<n) for y in range(x+1,1<<n)}
    best=count=0
    for d,f in combinations(range(1,1<<m,2),2):
        weight=(d^f).bit_count()
        if weight<best: continue
        bank={1<<i for i in range(n)}
        while True:
            old=len(bank)
            bank.update(x^y for (x,y),r in xy.items() if x in bank and y in bank
                        and parity(r&d) and parity(r&f))
            if len(bank)==old: break
        pivots={}
        for (x,y),r in xy.items():
            if x in bank and y in bank and not parity(r&(d^f)):
                basis_add(pivots,r)
        if len(pivots)==m-1:
            if weight>best: best,count=weight,0
            count+=1
    assert best==(2 if n==3 else m-2)
    print('exact pair search n',n,'max',best,'attaining unordered pairs',count)

def native():
    # Every possible table with AB and BC already observed positive.
    n=4
    cases=[d for d in range(64) if d&9==9]
    r=[wedge(n,x,y) for x,y in plan(n)]
    assert r[:2]==[1,8]
    assert [d for d in cases if all(parity(d&k) for k in r[:-1])]==[25,47]
    assert [d for d in cases if all(parity(d&k) for k in r)]==[25]
    names=['ac','ax','bx','cx']
    lines=['# All four-anchor worlds with ab=bc=1. Bits ab,ac,ax,bc,bx,cx.',
           '# On the actual path u=a+b, v=b+c, l=u+x. Only the all-yes prefix uses l.',
           'model Last { case 16 }']
    for name,k in zip(names,(1,2,4,5)):
        lines.append('read '+name+' = ['+','.join(str((d>>k)&1) for d in cases)+']')
    lines+=['read yes = ['+','.join('1' for _ in cases)+']',
            'read ux = other(ax,bx)','read vx = other(bx,cx)',
            'read uc = other(ac,yes)','read lc = other(uc,cx)',
            'read prior = change(change(ux,vx),lc)',
            'read final = change(prior,uc)','read originals = [ac,ax,bx,cx]']
    # lc on cases without l is only a polynomial. Gate before using as evidence.
    for name in names:
        lines += ['prove force(prior,1,'+name+',"free")',
                  'prove force(final,1,'+name+','+str(int(name=='bx'))+')']
    lines+=['prove force(prior,1,uc,"free")',
            'refute covers([ux,vx,lc],originals)',
            'prove covers([ux,vx,lc,uc],originals)']
    code='\n'.join(lines)+'\n'
    assert Path('Last.obl').read_text()==code
    print('Last.obl verified over',len(cases),'worlds')

if __name__=='__main__':
    for n in (4,5,6,10,24,40): demo(n)
    for n in (3,4,5): exhaustive(n)
    native()
