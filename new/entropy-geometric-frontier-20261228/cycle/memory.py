"""Read back the serialized arbitrary-rank lifts without importing the compiler."""
from collections import Counter
from pathlib import Path
from math import log2
import os,json,sys
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Enable assertions')
def bit(x):return x.bit_count()&1
def rank(X):
    d={}
    for x in X:
        while x:
            a=x.bit_length()
            if a not in d:d[a]=x;break
            x^=d[a]
    return len(d)
def anf(cols):
    v=cols[:];h=1
    while h<len(v):
        for i in range(len(v)):
            if i&h:v[i]^=v[i^h]
        h*=2
    return v
def star(word,r,boundaries=None):
    n=r['h']+13
    R=[int(x,16) for x in r['privateForm']]
    mask=(1<<n)-1
    def covector(z):
        m=(z>>n)^(4095 if z&4096 else 0)^(bit(z&4095)<<12)
        for i,t in enumerate(R):
            if z>>(13+i)&1:m^=t<<13
        return m^((z&mask)<<n)
    def run(x,ops):
        for y,z in ops:
            if bit(x&z):x^=y
        return x
    ops=[(int(y,16),covector(int(y,16))) for y in r['actors']]
    first=int(r['starts'][0],16);x=first;states=[]
    for i in range(512):
        assert x>>n==0 and x>>12&1 and bit(x&4095)==int(word[i])
        states.append(x)
        x=run(x,ops)
        assert run(x,reversed(ops))==states[-1]
    assert first==x and rank(states)==265
    if boundaries is not None:boundaries.extend(map(hex,states))
    sample=[0]*512
    raw=set()
    for a,x0 in enumerate(r['starts']):
        off=int(x0,16)^first
        assert off<4096 and all(not bit(b&off) for _,b in ops)
        for i,x in enumerate(states):
            v=(x^off)&4095
            raw.add(v)
            assert (v^(v>>3)^(v>>6))&7==a
            j=bit(v)|(v&63)<<1|(v>>10)<<7
            assert j==int(''.join(reversed((word+word)[i:i+9])),2)
            sample[j]=x>>13
    assert len(raw)==4096
    assert rank(sample)==r['h']
    f=anf(sample)
    assert f[-1]==0 and rank([v for j,v in enumerate(f) if j.bit_count()==8])==9
    freq=Counter(x>>13 for x in states)
    hist=Counter(freq.values())
    assert hist==({1:252,2:130} if r['compact'] else {1:256,2:128} if r['q']<=256 else {1:512})
    H=sum(-n/512*log2(n/512) for n in freq.values())
    print('q',r['q'],'span',r['h'],'states',len(freq),'bits',H,'degree 8 rank 9')
    return dict(compact=r["compact"],q=r['q'],states=len(freq),H=H,h=r['h'],m=len(ops),labels=[list(freq).index(x>>13) for x in states])
if __name__=="__main__":
    rows=[]
    for k in range(3,18):
        p=1<<(k-1).bit_length();w=2**((p-k).bit_count());m=2**(k-1)
        a=[0]*(k-1)+[1]
        for i in range(k,p):
            a.append(sum(a[i-k+t] for t in range(k) if t&k==t)%2)
        assert sum(a)==w
        if k<=10:
            counts=Counter()
            for v in range(1<<p):
                x=v;r=0
                while x:
                    x^=(x>>1)|((x&1)<<(p-1));r+=1
                if r==k:counts[v.bit_count()]+=1
            assert min(counts)==w
        rows.append([k,p,w,m+w*(m//p),k-1+w/p])
    text=Path('winner.txt').read_text().strip()
    data=[star(text,lift) for lift in json.load(open('actors.json'))]
    out=json.dumps(dict(family=rows,profiles=data),separators=(',',':'))+'\n'
    if '--build' in sys.argv:Path('memory.json').write_text(out)
    assert Path('memory.json').read_text()==out
    print('PASS')
