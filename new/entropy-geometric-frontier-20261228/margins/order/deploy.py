"""Reuse the exact packet chart, slot bank, shared products and actor list."""
from pathlib import Path
from functools import reduce
from operator import xor
import csv,json
assert __debug__
M=json.load(open('data.json'))['models']
W=json.load(open('../../cycle/native/words.json'))
A=W['words'][0];assert A['mode']=='alternating' and A['d']==266
actors=[int(x,16) for x in A['actors']];assert len(actors)==527
U=json.load(open('../../prepare/support/upper.json'));assert len(U['gates'])==258
rows=list(csv.DictReader(open('../../marked/packet.csv')))
assert len(rows)==4382
h,t,b=[1<<(532+j) for j in [1,2,0]]
def parity(x):return x.bit_count()&1
def col(x):
    return ((x&((1<<266)-1))<<266)^((x>>266)&((1<<266)-1))^(4095 if x&b else 0)^(b if parity(x&4095) else 0)^(t if x&h else 0)^(h if x&t else 0)
def fire(x,seq):
    for p,q in seq:
        if parity(x&q):x^=p
    return x
def prepare(x,v):
    return x|t|((v&((1<<254)-1))<<12)|(h if v>>254 else 0)
def slots(v):
    e=[512,512^t]+[h^(1<<(12+i))for i in range(254) if v>>i&1]+[h]*parity(v)
    return [(a,col(a))for a in e]
def components(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1
def lin(B,x):return reduce(xor,(B[i] for i in components(x)),0)
def transpose(rows,N):
    a=[0]*N
    for i,r in enumerate(rows):
        for j in components(r):a[j]|=1<<i
    return a
def span(B):
    T={}
    for i,x in enumerate(B):
        y=1<<i
        while x:
            j=x.bit_length()
            if j not in T:T[j]=(x,y);break
            a,c=T[j];x^=a;y^=c
    return T
def coefficients(T,x):
    v=0
    while x:
        a,c=T[x.bit_length()];x^=a;v^=c
    return v
def gates(q):
    v=q*2+1
    for i,(x,y,_) in enumerate(U['gates']):
        v|=(parity(v&int(x,16))&parity(v&int(y,16)))<<(10+i)
    return v
B=transpose([gates(q)for q in range(512)],268)
T=span(B);assert len(T)==268
seq=[(a,col(a)) for a in actors]
orig=[[0]*512 for a in range(8)]
for r in rows[286:]:
    x=int(r['leaves']);q=int(r['raw_rank']);a=int(r['name'])-286
    assert a==((x^(x>>3)^(x>>6))&7)and q==(parity(x)|(x&63)<<1|(x>>10)<<7)
    orig[a][q]=x|b
assert len({x for row in orig for x in row})==4096
assert fire(0,seq)==0
results={}
for k,m in M.items():
    z=int(m['bits'][::-1],2);jets=[]
    while z:
        jets.append(z)
        z^=(z>>1)|((z&1)<<511)
    assert len(jets)==265 and jets[-1]==(1<<512)-1
    private=[0]*512
    for i,x in enumerate(transpose(jets,512)):
        private[m['rank'][i]]=((x>>9)&((1<<254)-1))|(((x^(x>>263))&1)<<254)
    C=[coefficients(T,x)for x in transpose(private,255)]
    assert len(span([x>>13 for x in C]))==255
    assert transpose([lin(B,x)for x in C],512)==private
    if k=='archive':assert C==list(map(lambda x:int(x,16),U['private']))
    for j,q in enumerate(m['rank']):
        fq=m['rank'][(j+1)%512]
        L=slots(private[q])
        for a,row in enumerate(orig):
            x=prepare(row[q],private[q]);y=prepare(row[fq],private[fq])
            assert fire(row[q],L)==x and fire(x,reversed(L))==row[q]
            assert fire(x,seq)==y and fire(y,reversed(seq))==x
    print(k,'258 products | private labels',len(set(private)),'| 4096 loads, steps and inverses with original 527 actors')
    results[k]=[hex(x)for x in C]
Path('loaders.json').write_text(json.dumps(results,separators=(',',':'))+'\n')
