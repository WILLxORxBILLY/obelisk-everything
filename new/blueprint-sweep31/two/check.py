from fresh import *
import sys,random
from pathlib import Path
from contextlib import redirect_stdout
from io import StringIO
import grid

def brute(events,w):
    n=m=0
    for x in product(range(3),repeat=len(w)):
        if replay(events,x):
            n+=1
            z=1
            for t,j in zip(w,x):z*=t[j]
            m+=z
    return n,m

def one(events,w,k=0):
    n,m=brute(events,w)
    for weight,v in [(None,n),(w,m)]:
        q=witness(events,weight)
        assert (q is not None)==(v>0),(events,w,v,q)
        if q is not None and weight is not None:
            assert all(x[y] for x,y in zip(weight,q))
        assert parity(events,weight)==v%2
        for b in range(1,k+1):
            assert low(events,b,weight)==v%(1<<b),(events,w,b,v,low(events,b,weight))
    return n,m

def match(A,d):
    if not d:return 1
    z=d[0]*match([row[1:] for row in A[1:]],d[1:])
    for i in range(1,len(d)):
        z+=A[0][i]*match([row[1:i]+row[i+1:] for row in A[1:i]+A[i+1:]],d[1:i]+d[i+1:])
    return z

def run():
    if not __debug__:raise ValueError('enable assertions')
    r=random.Random(61020)
    for n in range(9):
        for _ in range(16):
            A=[[0]*n for i in range(n)]
            for i,j in combinations(range(n),2):A[i][j]=A[j][i]=r.randrange(-9,10)
            d=[r.randrange(-9,10) for i in range(n)]
            ref=match(A,d)
            for k in range(1,5):assert monomers(A,d,k)==ref%(1<<k)
    print('144 signed matching instances, four precisions each, checked directly')
    # Three positions, two draw channels or six tap alternatives per instruction.
    ct=0
    letters=[('D',0),('D',1)]+[('T',i,b) for i in range(3) for b in (0,1)]
    for n in range(5):
        for word in product(letters,repeat=n):
            w=[tuple(r.randrange(5) for _ in range(3)) for e in word if e[0]=='D']
            one(word,w,2 if n<4 else 0);ct+=1
    print(ct,'complete command strings through length four, tagged and weighted')
    for i in range(600):
        # Include hidden endpoints, empty windows, contradictory taps, and large site IDs.
        events=[];w=[]
        off=0 if i%3 else 10**33
        for j in range(r.randrange(1,14)):
            t=r.randrange(5);z=off+r.randrange(4)
            if t<2 and len(w)<6:
                events.append(('D',z));w.append(tuple(r.choice([0,1,3,6,2**46+7]) for _ in range(3)))
            elif t==2:events.append(('F',z))
            else:events.append(('T',z,r.randrange(2)))
        one(events,w,3 if i<170 else 0)
        ask=[('T',off+r.randrange(4),r.randrange(2)) for _ in range(r.randrange(4))]
        values={replay(events+ask,x) for x in product(range(3),repeat=len(w)) if replay(events,x)}
        assert force(events,ask)==('Neither','Is','Isnt','Both')[(True in values)+2*(False in values)]
    print('600 mixed schedules, fixed flips, sparse coordinates, joint Force, zero weights')
    cs=0
    for j in range(6):
        events=[('D',0)]*j
        for a,b in product([0,1],repeat=2):
            ws=[(1,2,3),(7,8,9),(0,1,1),(1,1,1),(2,2,2)][:j]
            one(events+[('T',0,a),('T',1,b)],ws,5);cs+=1
    print(cs,'parallel-edge fibres through five low bits of count and mass')
    events=[('D',0),('T',0,0),('T',1,1)]
    assert witness(events)==None
    events=[('D',0),('D',0),('T',0,0),('T',1,1)]
    assert witness(events)!=None and parity(events)==0
    assert one(events,[(0,0,0),(1,1,1)],2)==(2,0)
    # A long forest, deliberately impossible iff every demand stays odd.
    n=5000
    events=[('D',i) for i in range(n)]+[('T',i,int(i==n)) for i in range(n+1)]
    assert witness(events) is None
    assert witness(events[:-1]) is not None
    print('Adversarial one-edge tree, two-edge cycle, zero mass, and 5000-edge chain passed')
    from stream import Stream
    nt=0;maxn=0
    for n in range(2,8):
        for trial in range(16):
            s=Stream(n);pop={0:1}
            for step in range(40):
                j=r.randrange(n-1)
                a=r.randrange(6)
                if a<4:
                    s.step(('D',j));dest=defaultdict(int)
                    for x,v in pop.items():
                        for u in [0,1,3]:dest[x^(u<<j)]+=v
                    pop=dest
                else:
                    j=r.randrange(n)
                    if a==4:
                        b=r.choice(list(pop))>>j&1 if pop and trial else r.randrange(2)
                        s.step(('T',j,b));pop={x:v for x,v in pop.items() if x>>j&1==b}
                    else:
                        s.step(('F',j));pop={x^(1<<j):v for x,v in pop.items()}
                if s.B is not None:assert len(s.B)<=2*n
                s=Stream.load(s.snapshot())
                for x in range(1<<n):
                    nt+=1
                    assert s.odd(x)==pop.get(x,0)%2
                    assert s.supports(x)==bool(pop.get(x,0))
    print(nt,'terminal word checks after serialized restarts')
    grid.test()
    print('PASS width two')

if __name__=='__main__':
    with redirect_stdout(StringIO()) as out:run()
    data=out.getvalue();p=Path(__file__).with_name('replay.log')
    if sys.argv[1:]==['--record']:p.write_text(data)
    else:assert not sys.argv[1:] and p.read_text()==data
    print(data,end='')
