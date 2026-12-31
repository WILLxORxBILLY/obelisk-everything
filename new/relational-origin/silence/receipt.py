"""Exhaustive optional hits, spectral bound cases, and live initialized controls."""
from collections import deque
from pathlib import Path
import sys,os,subprocess,json
from itertools import product
from bank import chart,reduce_rows

root=Path(__file__).resolve().parent
def B(x,y):
    return ((((x&0x5555)<<1)|((x&0xaaaa)>>1))&y).bit_count()&1
def turn(a,y):
    return y^a if B(a,y) else y
def Q(x):
    return ((x&(x>>1))&0x5555).bit_count()&1
def charge(n):
    m=1<<n
    V=list(range(1,m))
    X={x for x in V if Q(x)==0}
    Y=set(V)-X
    s=1<<(n//2)
    assert len(X)==(m+s)//2-1
    assert {turn(a,y) for a in X for y in X if B(a,y)}==Y
    assert {a for a in V if all(Q(turn(a,y))==Q(y) for y in V)}==Y
    assert {sum(z^x in X for x in X if B(x,z)) for z in Y}=={(m+2*s)//4}
    # In formal coordinates, each internal additive triple certifies a zero.
    pairs,M,W=chart(n)
    r=reduce_rows((W[x][y],0) for x in X for y in X if x^y in X)
    assert len(r)==len(pairs)-1
    print(n,'input cap',len(X),'hit images',len(Y),'ordered makers per mark',(m+2*s)//4,'silent constraints rank',len(r))
    if n>4:
        return
    forbidden={sum(1<<(t-1) for t in [a,y,a^y]) for a in V for y in V if B(a,y)}
    good=[h for h in range(1<<len(V)) if not any(h&t==t for t in forbidden)]
    largest={h for h in good if h.bit_count()==len(X)}
    expected={sum(1<<(x-1) for x in V if Q(x)==B(z,x)) for z in range(m) if not Q(z)}
    assert largest==expected and max(map(int.bit_count,good))==len(X)
    print('  all alphabets',2**len(V),'safe',len(good),'optima',len(largest))

def marks():
    for n in [2,4]:
        V=range(1,2**n)
        for a,x,z in product(V,repeat=3):
            assert B(a,turn(x,z))==B(a,z)^(B(a,x)&B(x,z))
    # Exact readout minima under single-slot turns with the given live rails.
    start=(1,1,1,1)
    def expand(limit):
        que=deque([start])
        d={start:''}
        while que:
            v=que.popleft()
            for k in 'xy358':
                w=tuple(turn(1+((j>>1)&1) if k=='x' else 1+(j&1) if k=='y' else int(k),z)
                        for j,z in enumerate(v))
                if len(set(w))<=limit and w not in d:
                    d[w]=d[v]+k
                    que.append(w)
        return d
    two,three=expand(2),expand(3)
    key=(1,1,1,2)
    assert key not in two and len(three[key])==13 and (len(two),len(three))==(190,4810)
    print('Initialized target, reachable tuples at peaks two and three',len(two),len(three),'AND distance',len(three[key]))

def circuit():
    # Observer 29 section 2 gives the 13-turn word on a prepared rail.
    word='3x5y585x5y385'
    rows=[]
    for x,y in product((1,2),repeat=2):
        names={'x':x,'y':y,'3':3,'5':5,'8':8}
        s='p1'
        values=[1]
        fwd=''
        for i,k in enumerate(word+word[::-1]):
            v=names[k]
            s=f'turn(p{v},{s})'
            values.append(turn(v,values[-1]))
            if i+1==len(word):
                fwd=s
        assert values[13]==1+((x-1)&(y-1)) and values[-1]==1
        rows.append((fwd,s,values))
    peak=max(len(set(v)) for v in zip(*(r[2] for r in rows)))
    assert peak==3
    L=['model Prepared {',' port [p1,p2,p4,p8]',
       ' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}',
       'p3 = other(p1,p2)','p5 = other(p1,p4)']
    for i,name in enumerate(['result','undo']):
        L.append(f'case {name} = ['+','.join(r[i] for r in rows)+']')
    L+=['case expect = [p1,p1,p1,p2]','case blank = [p1,p1,p1,p1]','read nil = [0,0,0,0]']
    for v in [1,2,4,8]:
        for x,y in [('result','expect'),('undo','blank')]:
            L.append(f'prove force(nil,0,other(compare(p{v},{x}),compare(p{v},{y})),0)')
    return '\n'.join(L)+'\n'

def outputs():
    f=root/'Receipt.obl'
    data=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']
    v=data['values']
    assert v['seen']==[0,0,0,1,0,1,0,0]
    assert v['product']==[0,0,0,1] and v['hit']==[0,1,1,0]
    print('Native optional event',v['seen'],'issued hit',v['hit'],'issued product',v['product'])

if __name__=='__main__':
    f=root/'Prepared.obl'
    code=circuit()
    if sys.argv[1:]==['--write']:
        f.write_text(code)
    else:
        assert f.read_text()==code
    for n in (2,4,6,8):
        charge(n)
    marks()
    outputs()
