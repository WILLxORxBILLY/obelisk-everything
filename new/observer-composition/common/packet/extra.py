"""Cross-check exact reverse and the all-hit ambiguity on the same packet."""
from packet import *
def order_list(base):
    n=len(base);v=range(1,1<<n)
    def complete(prefix):
        if len(prefix)==n:
            yield tuple(apply(base,u)for u in prefix)
        else:
            for u in v:
                if dot(u,u)and not any(dot(u,x)for x in prefix):
                    yield from complete(prefix+[u])
    return list(complete([]))

def check(base,n,b):
    words=order_list(base)
    counts=[len({w[:k]for w in words})for k in range(len(base)+1)]
    assert len(words)==counts[-1]
    # Check equality on a basis. Enumerate the all-hit domain of each word
    # by its mask solve. Orthogonal columns force commutation.
    assert all(b(a,c)==0 for a in base for c in base)
    def step(x,w):
        for a in w:x^=a*b(x,a)
        return x
    def active(x,w):return all(b(x,a)for a in w)
    hits=set(x for x in range(1<<n) if active(x,base))
    images={tuple(step(1<<i,w) for i in range(n)) for w in words}
    assert len(images)==1
    assert all({x for x in range(1<<n)if active(x,w)}==hits for w in words)
    assert all(step(step(x,w),w[::-1])==x for w in words for x in hits)
    return dict(allHit=sorted(hits),prefixes=counts,complete=len(words),total=sum(counts))

def main():
    H=[22,41,73,134,97,146,148,104]
    rank6=check(standard,6,beta)
    rank8=check([23,142,178,212],8,lambda x,y:dot(apply(H,x),y))
    assert rank6['prefixes']==[1,15,120,360,720,720] and rank6['allHit']==[11,56]
    assert rank8['prefixes']==[1,8,24,48,48]
    data=json.load(open('packet.json'))
    N=data['weights']
    raw=list(map(int,json.loads((peer/'words.json').read_text())['trace']))
    assert tap(raw,85)==15 and 15 in rank8['allHit']
    damaged={x for x in A if not read(F,x)}
    guarded=set(rank6['allHit'])
    assert not damaged&guarded
    def labels(C,masks):
        return [tuple([int(x in C)]+[int(x in C)*dot(m,x)for m in masks])for x in A]
    a=brief(labels(damaged,[]),N);b=brief(labels(guarded,[]),N)
    assert a.pop('maxX')==60 and b.pop('maxX')==62
    assert a==b
    d=brief(labels(damaged,[1,40]),N)
    g=brief(labels(guarded,[1,40]),N)
    assert d!=g
    assert all(dot(11,x)==(x in guarded) for x in damaged|guarded)
    assert (len(damaged|guarded),sum(N[x] for x in damaged|guarded))==(6,56)
    assert all(len({read([1,40],x)for x in C})==len(C)for C in (damaged,guarded))
    out=dict(rank6=rank6,rank8=rank8,zero=a,damaged=d,guarded=g,damagedSet=sorted(damaged))
    path=Path('chronology.json')
    txt=json.dumps(out,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:path.write_text(txt)
    assert path.read_text()==txt
    print('Exact reverse, rank six and rank eight',rank6,rank8)
    print('Identical packet law at zero, disjoint pass supports.',a)
if __name__=='__main__':main()
