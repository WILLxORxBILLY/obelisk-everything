"""Rebuild the changing boundary from issued turns, then force on actual-event cases."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
from collections import deque
def span(xs):
    r=[0]
    for a in xs:
        if a not in r:r+= [a^x for x in r]
    return frozenset(r)
def dims(L):return len(L).bit_length()-1
def chargeprice(cells):return 8-(int(np.gcd.reduce(list(cells.values()))).bit_length()-1)
def bit(n,x):return 'read '+n+' = '+line(map(int,x))+'\n'
info={}
for k in 'EU':
    stock=json.loads((dst/('stock'+k+'.json')).read_text())
    rows=np.array(stock['rows'])
    B=((np.arange(256)[:,None]>>np.arange(8))&1)@rows%2
    q=np.array(json.loads((dst/'privacy.json').read_text())[k]['q'])
    S=stock['charged']
    L=frozenset([0]+json.loads(Path('../matching/data/spread.json').read_text())['panels'][k][0])
    base=(dst/('Closure'+k+'.obl')).read_text().split('read m1 =')[0]
    route=[1,2,8,32,32,8,2,1]
    gs=sorted(L)
    prev=['p'+str(a) for a in gs]
    for i,a in enumerate(route):
        cur=[f'r{i}g{j}' for j in range(16)]
        for new,old in zip(cur,prev):base+=new+' = turn(p'+str(a)+','+old+')\n'
        base+=f'read row{i} = compare({cur[-1]},bank)\n'
        prev=cur
    base+='prove covers(row0,row2)\nprove covers(row0,row6)\n'
    # A hot resident on the initial frame. Query a direction sensitive to the first turn.
    h=next(g for g in gs if B[1,g])
    for i in range(1,8):base+=f'z{i} = turn(p1,'+('p'+str(h) if i==1 else 'z'+str(i-1))+')\n'
    base+='case steps = '+line(['p'+str(h)]+[f'z{i}' for i in range(1,8)])+'\n'
    base+=f'read endbit = compare(p{h},steps)\n'
    base+=bit('once',[0,1,0,0,0,0,0,0])+'prove covers(endbit,once)\n'
    v,tests=panel('Loop'+k,base)
    assert v['endbit']==[0,1]*4 and tests[-1]['evidence']['collision']==[1,3]
    def turn(F,a):return frozenset(x^a if B[x,a] else x for x in F)
    def cell(F):
        rep=[min(b^x for x in F) for b in range(256)]
        return rep
    old=L; path=[L]
    prices=[5]
    for i,a in enumerate(route):
        cur=frozenset(v[f'r{i}g{j}']['coord'] for j in range(16))
        assert cur==turn(old,a)
        path.append(cur);old=cur
        answers=[cell(F) for F in path]
        prices.append(chargeprice(Counter(zip(*answers,q))))
        assert prices[-1]==min(8,dims(span(sum([list(F) for F in path],[])))+1)
    assert old==L and prices==[5,6,7,8,8,8,8,8,8]
    adj={}
    todo=deque([L])
    while todo:
        F=todo.popleft()
        if F in adj:continue
        neighbors=Counter(turn(F,a) for a in S)
        assert len(neighbors)==15 and set(neighbors.values())=={8} and not any(q[list(F)])
        adj[F]=list(neighbors)
        todo.extend(neighbors)
    assert len(adj)==270
    by=Counter()
    for F in adj:
        dist={F:0};todo=deque([F])
        while todo:
            for G in adj[P:=todo.popleft()]:
                if G not in dist:
                    dist[G]=dist[P]+1;todo.append(G)
        assert len(dist)==270
        for G,j in dist.items():
            H=F&G
            assert j==4-dims(H)
            by[j]+=1
    # Actual fibre counts for every possible shared kernel (including all 72,900 pairs).
    kernels={F&G for F in adj for G in adj}
    for H in kernels:
        cells=Counter(zip(cell(H),q))
        assert chargeprice(cells)==min(8,9-dims(H))
    assert sum(by.values())==72900
    print(k,'hot',h,'twin',tests[-1]['evidence']['collision'],'pairs',sorted(by.items()),'kernels',len(kernels),'closed walk',prices)
    info[k]=dict(hot=h,pairs=sorted(by.items()),kernels=len(kernels),walk=prices)
# Seven possible contacts, all 128 actual delivery patterns, including failed attempts.
N=128
events=[[b>>i&1 for b in range(N)] for i in range(7)]
src='model Delivery { case 128 }\n'+bit('one',[1]*N)+bit('once',[b.bit_count()==1 for b in range(N)])
for name in ['p','c','s','t']:src+=bit(name+'0',[0]*N)
for i,e in enumerate(events):
    j=i+1
    src+=bit('e'+str(i),e)
    src+=f"""read hit{i} = change(p{i},e{i})
read p{j} = other(p{i},e{i})
read c{j} = other(c{i},hit{i})
read s{j} = other(s{i},change(hit{i},c{i}))
read t{j} = other(t{i},change(hit{i},other(one,t{i})))
"""
src+='prove covers(p7,once)\nprove covers([p7,c7],once)\nprove covers([p7,c7,s7],once)\nprove covers([p7,t7],once)\n'
v,results=panel('Delivery',src)
assert [a['satisfied'] for a in results]==[False,False,True,True]
for j in range(8):
    for b in range(N):
        n=(b%(1<<j)).bit_count()
        assert [v[g+str(j)][b] for g in 'pcst']==[n&1,n>>1&1,n>>2,int(n>=2)]
print('delivery patterns 128, one-register failures',[a['evidence']['collision'] for a in results[:2]],'reversible and saturating PASS')
save('loop',info)
save('loop-receipts',receipts)
