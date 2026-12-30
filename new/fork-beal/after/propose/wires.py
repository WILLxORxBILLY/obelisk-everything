"""Complete-model controls for section 5. Stores counts, assignments and lengths."""
from pathlib import Path
import itertools as it
import sys,json
from math import comb
from fractions import Fraction
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'replace'))
from examples import Bank,sizes

def shape(h,b,r):
    return sizes(h*b*r+1,h*b*(r+2)+3*h,4*h*(b+1)+1)
def exact(h,b,r):
    stats=shape(h,b,r)
    n=stats['N']
    g=Bank(n)
    z=n-1
    cols=[]
    blocks=[]
    ix=0
    for i in range(h):
        out=n
        for _ in range(b):
            x=ix
            for j in range(1,r):x=g.gate(x,ix+j)
            ix+=r
            cols.append(x)
            out=g.xor(out,x)
        blocks.append(out)
        z=g.xor(z,out)
    def products(seed):
        return [int(all(seed[j:j+r])) for j in range(0,n-1,r)]
    encoded=g.encode(g.gate(z),((s,sum(products(s))%2==s[-1]) for s in it.product(range(2),repeat=n)))
    assert all(encoded[key]==val for key,val in stats.items())
    passing=[row for row in encoded['cases'] if row['model']]
    assert len(passing)==2**(n-1)
    affine=0
    constants=set()
    for row in passing:
        raw=list(map(int,row['seed']))
        model=list(map(int,row['model']))
        results=products(raw)
        assert results==[model[k+1] for k in cols]
        assert [sum(results[i:i+b])%2 for i in range(0,h*b,b)]==[model[k+1] for k in blocks]
        if not any(results):
            assert raw[-1]==0
            affine+=1
            constants.add(tuple(model[n:]))
    assert (len(constants)==1)==(r==2)
    assert affine==(2**r-1)**(h*b)
    print('h b r H L models inactive',h,b,r,stats['H'],stats['L'],len(passing),affine)
    return dict(h=h,b=b,r=r,cols=cols,blocks=blocks,passing=len(passing),inactive=affine,**encoded)
def projection():
    # All affine maps from four bits to the two product bits, all binary error spaces.
    targets=[(x&1)*((x>>1)&1)+2*((x>>2)&1)*(x>>3) for x in range(16)]
    spaces=[[0],[0,1],[0,2],[0,3],[0,1,2,3]]
    best=[0]*len(spaces)
    for a,b in it.product(range(32),repeat=2):
        errs=[z^(((x+16)&a).bit_count()%2)^(2*(((x+16)&b).bit_count()%2)) for x,z in enumerate(targets)]
        for i,U in enumerate(spaces):best[i]=max(best[i],sum(e in U for e in errs))
    assert best==[9,12,12,10,16],best
    print('1024 affine maps, per-space optimum out of 16',best)
    return dict(spaces=spaces,best=best)
def full():
    # Every gate of the earlier even-parity family on uniform message bits.
    levels={}
    for h,z in json.loads((root/'controls.json').read_text())['sources'].items():
        h=int(h)
        words=[int(x['model'],2) for x in z['cases'] if x['model']]
        assert len(words)==1<<h
        for i in range(h):
            for x in range(1<<h):
                if x&(1<<i):words[x]^=words[x^(1<<i)]
        levels[h]=[sum(bool(w&(1<<k)) and j.bit_count()==2 for j,w in enumerate(words))
                   for k in reversed(range(z['V']))]
        assert max(j.bit_count() for j,w in enumerate(words) if w)<=2
    print('All parity-model coordinates degree at most two for',list(levels))
    return levels
def main():
    raw=[exact(*z) for z in [(1,1,2),(2,1,2),(2,2,2),(2,1,3)]]
    rows=[]
    for h,b,e,s in it.product([2,4,8,16,32,64], [1,2,4,8,16,32], range(5), [0,1,2,4]):
        edits=h*e//4
        count=b*(h-edits)
        bound=min(Fraction(1),comb(h,edits)*Fraction(3,4)**max(0,count-s))
        rows.append(dict(h=h,b=b,editStep=e,edits=edits,s=s,checks=max(0,count-s),
                         num=str(bound.numerator),den=str(bound.denominator),**shape(h,b,2)))
    data=dict(cases=raw,projection=projection(),degrees=full(),limits=rows)
    p=root/'wires.json'
    content=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(content)
    assert p.read_text()==content
    print('PASS',len(rows),'rational edit bounds')
if __name__=='__main__':main()
