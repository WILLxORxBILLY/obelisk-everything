"""Consume six supplied signed entries per graph. The sign of the loop is never a control."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import *
from inherited import table,loop,encode,G,Random
def drive(t,gauge,erase=False):
    rng=Random(gauge)
    f=table(t,2,{k:rng.randrange(2) for k in product(G,repeat=2)})
    L=['model Deck { port [a,b] compare = [[0,1],[1,0]] }','start = [a,a,b,b,b,a]','short = [a,a,b]']
    raw=[]
    for j in range(4):
        steps=[];trits=[]
        for k,(x,y) in enumerate(zip(loop(j),loop(j)[1:])):
            if x[0]!=y[0]:continue
            for n,d in enumerate((x,y)):
                v=f'g{j}k{k}n{n}'
                bit=int(f[d] and not erase)
                raw.append(bit)
                L+=[v+'w = word("'+('-I' if bit else 'I')+'")',v+' = enact('+v+'w,"sign")']
                steps+=['0',v,v]*2
                trits+=['0',v,v]
        for prefix,start,w in [('deck','start',steps),('small','short',trits)]:
            name=prefix+str(j)
            L+=[name+' = braid('+start+','+vector(w)+')',
                name+'back = braid('+name+','+vector(inv(w))+')']
        L+=['b'+str(j)+' = '+cmp('deck'+str(j),0,5),'c'+str(j)+' = '+cmp('small'+str(j),0,1)]
    L+=['read returns = [b0,b1,b2,b3,c0,c1,c2,c3,b0,other(b0,b1),other(b0,b2)]']
    return '\n'.join(L)+'\n',raw
if __name__=='__main__':
    allsrc=[];blind=set()
    for gauge,t,e in product([322,842],range(8),[False,True]):
        src,raw=drive(t,gauge,e)
        allsrc.append(src)
        if e:blind.add(src)
        if gauge==322 and t==5 and not e:
            p=Path('Transport.obl')
            if '--write' in sys.argv:p.write_text(src)
            assert p.read_text()==src
        a=0 if e else t
        ans=[encode(a,j) for j in range(4)]
        for j in range(4):
            w=sum(([0,b,b] for b in raw[6*j:6*j+6]),[])
            assert bits(braid(seed[:3],w))[0]==ans[j]
        if len(sys.argv)>1:
            v=run(src)
            assert list(map(int,v['returns']))==ans*2+[(a>>j)&1 for j in range(3)]
            for j in range(4):
                for side,tup in [('small',seed[:3]),('deck',seed)]:
                    assert tuple(x['coord']-1 for x in v[side+str(j)+'back'])==tup
    assert len(blind)==1
    print('PASS 32 entries of 4 panels each, one erased program',sha(''.join(allsrc)))
