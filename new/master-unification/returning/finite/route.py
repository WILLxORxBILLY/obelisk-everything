"""Derive packet-robust words and obstructions from issued E/U tables."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
exec('def panel'+Path('../../reset/native.py').read_text().split('def panel')[1].split('pin8=')[0])
from itertools import product, permutations, combinations
import numpy as np
axes=[1<<i for i in range(8)]
V=range(256)
B=[];base={};stocks=[]
for k in 'EU':
    h=Path('../../continuity/data/Source'+k+'.obl').read_text()
    base[k]=h.split('read r1 =')[0]
    v=test('Source'+k,h)
    stocks.append(sorted(axes+[v[n]['coord'] for n in v if n.startswith('made')]))
    c=test('Compare'+k,Path('../../reset/data/Compare'+k+'.obl').read_text())
    b=np.array([c['c'+str(i)] for i in V],np.uint8)
    B.append(b)
    for a in axes:
        assert [v[f't{a}x{x}']['coord'] for x in V]==[int(x^a*int(b[a,x])) for x in V]
    q=[(x.bit_count()+sum(int(b[i,j]) for i,j in combinations(axes,2) if i&x and j&x))%2 for x in V]
    assert q[6]==0 and sum(q)==120 and all(q[a] for a in stocks[-1])
    assert len(set(map(bytes,b)))==256
assert stocks[0]==stocks[1]
stock=np.array(stocks[0],np.uint8)
def certify(k,b,title,word,n):
    src=base[k]+'read zero = '+line([1]+[0]*255)+'\n'
    pairs=[];z='p6';q=6;O=[]
    for j in range(4*n):
        O.append(q)
        src+=f'read d{j} = compare({z},bank)\n'
        if j%4==3:
            for u,w in combinations(range(j-3,j+1),2):
                p=f'h{u}x{w}'
                src+=f'read {p} = change(d{u},d{w})\n'
                pairs.append(p)
            src+='prove covers('+line(pairs)+',zero)\n'
        if j+1<4*n:
            for a in word:
                t=f'z{j}x{a}'
                p=('p' if a in axes else 'made')+str(a)
                src+=f'{t} = turn({p},{z})\n'
                z=t
                if b[a,q]:q^=a
    v,js=panel(title+k,src)
    assert [v[f'd{j}'] for j in range(len(O))]==b[O].tolist()
    live=list(range(1,256));W=[]
    for h,J in enumerate(js):
        live=[x for x in live if sum(v[f'd{i}'][x] for i in range(4*h,4*h+4))<=1]
        assert J['satisfied']==(not live)
        W.append(live)
    m=[i for i in V if functools.reduce(int.__xor__,(a for j,a in enumerate(O[:8]) if i>>j&1),0)==O[8]]
    assert len(m)==1
    print(title,k,word,'mask',m[0], 'live',list(map(len,W)))
    return dict(word=word,grades=O,mask=m[0],survivors=W)
old=[1,4,8,32,16,128,64]
report={}
for k,b in zip('EU',B):
    w=report['Original'+k]=certify(k,b,'Original',old,15)
    assert w['grades'][:30]==w['grades'][30:] and len(w['survivors'][-1])==5

# Every cyclic period is reciprocal. Exhaust possible comparison streams.
def packet(m,x):
    for _ in range(4):x=(x>>1)+128*((x&m).bit_count()%2)
    return x
feasible=[]
for a,b,c,d in product((0,1),repeat=4):
    m=sum(x<<i for i,x in enumerate([1,a,b,c,d,c,b,a]))
    grams=[]
    for j in range(0,256,2):
        rows=[sum((j>>abs(i-k)&1)<<k for k in range(8)) for i in range(8)]
        if any(((rows[i+1]&m).bit_count()^(j>>(7-i)))%2 for i in range(7)):continue
        def Q(x):return sum((x&r&((1<<i)-1)).bit_count() for i,r in enumerate(rows) if x>>i&1)%2
        if not Q(m) and sum(Q(x) for x in V)==120:grams.append(j)
    cost=[];fatal=[]
    for x in range(1,256):
        v=x;weights=[]
        while True:
            weights.append((v&15).bit_count())
            v=packet(m,v)
            if v==x:break
        if max(weights)<=2:fatal.append([x,len(weights)])
        cost.append(next((i+1 for i,y in enumerate(weights) if y>1),256))
    assert fatal
    t=max(cost)
    print('mask',m,'grams',grams,'at most two',fatal[0],'one-return horizon',t if t<256 else 'infinite','witness',cost.index(t)+1)
    report[str(m)]=dict(grams=grams,two=fatal[0],one=t if t<256 else None,witness=cost.index(t)+1)
    if grams and t<256:feasible.append((m,t))
assert feasible==[(109,9),(187,7)]
# Search joint roots in the only shortest horizon class. Then sample
# joint produced words for the sharp commuting-prefix class.
def select(words,m,sharp):
    ok=np.ones(len(words),bool)
    for b in B:
        q=np.full(len(words),6,np.uint8)
        O=[]
        for _ in range(8):
            O.append(q)
            if sharp and len(O)<=4:ok&=b[6,q]==0
            for a in words.T:q=q^(a*b[a,q])
        ok&=q==np.bitwise_xor.reduce([O[i] for i in range(8) if m>>i&1],axis=0)
        ix=np.where(ok)[0]
        if not len(ix):return
        z=np.stack(O)[:,ix]
        for i in range(1,256):
            ok[ix]&=np.bitwise_xor.reduce([z[j] for j in range(8) if i>>j&1],axis=0)!=0
    if ok.any():return words[np.argmax(ok)].tolist()
a=select(np.array(list(permutations(axes)),np.uint8),187,False)
rng=np.random.default_rng(17)
for _ in range(100):
    s=select(rng.choice(stock,(120000,7)),109,True)
    if s:break
assert a and s
for k,b in zip('EU',B):
    for title,word,n,mask in [('Fast',a,7,187),('Shared',s,9,109)]:
        w=report[title+k]=certify(k,b,title,word,n)
        assert w['survivors'][-2] and not w['survivors'][-1] and w['mask']==mask
        if title=='Shared':assert [int(b[6,x]) for x in w['grades'][:5]]==[0,0,0,0,1]
save('witness',report)
save('receipts',receipts)
