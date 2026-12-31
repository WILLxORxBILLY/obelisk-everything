"""Acquisition costs of the supplied last tap. No phase oracle in decision paths."""
from packet import *
def main():
    s=list(map(int,json.loads((peer/'words.json').read_text())['trace']))
    def w(i):return sum(s[(i+j)%512]<<j for j in range(9))
    g={w(i):s[(i+10)%512] for i in range(512)}
    assert len(g)==512 and sum(g.values())==256
    # Direct principal-ideal parity over the subset lattice, independently
    # of the compiler's in-place difference algorithm.
    def subsets(v):return [a for a in g if a&v==a]
    A=[sum(g[j]for j in subsets(i))%2 for i in range(512)]
    census=Counter(i.bit_count()for i,b in enumerate(A)if b)
    assert sum(A)==211 and max(census)==8
    assert all(sum(A[j]for j in subsets(i))%2==g[i]for i in g)
    separate=[next(i for i in range(512)if g[i]!=g[i^v])for v in range(1,512)]
    assert all(g[i]!=g[i^v] for v,i in enumerate(separate,1))
    def build(K):
        live=[x for x in K if g[x]]
        assert len(live)%2==0
        if len(live) in [0,len(K)]:return int(bool(live))
        assert len(K)>=4
        a=add(live)
        q=next(m for m in range(1,512)if not dot(m,a) and len({dot(m,k) for k in K})==2)
        return [q]+[build([k for k in K if dot(k,q)==r])for r in [0,1]]
    tree=build(list(g))
    levels=Counter()
    for k in g:
        t=tree;level=0
        while type(t)==list:
            t=t[1+dot(t[0],k)];level+=1
        levels[level]+=1
        assert t==g[k]
    assert max(levels)==8
    W=[4095,1,2,4,8,16,32,1024,2048]
    names=[73,146,292]
    assert len(span(W+names))==4096
    X={w(i):tap(s,i)&63 for i in range(512)}
    assert Counter(X.values())[10]==1
    for a in rows('packet.csv'):
        if not a['phase']:continue
        p=int(a['leaves']);k=read(W,p)
        assert k==int(a['raw_rank']) and read(names,p)+286==int(a['name'])
        assert X[k]==int(a['X6'])==(read([1,16,4,256,64],k)^32*g[k])
    data=dict(degrees=sorted(census.items()),coefficients=A,translationWitnesses=separate,
        parityTree=tree,levels=sorted(levels.items()),windowMasks=W,nameMasks=names)
    file=Path('window.json')
    txt=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:file.write_text(txt)
    assert file.read_text()==txt
    print('Raw acquisition: rank 9 fixed. Adaptive last tap 8 and full input 9. Depth census',sorted(levels.items()))
if __name__=='__main__':main()
