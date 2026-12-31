"""Five steps suffice to defeat a uniform length of twelve."""
from verify import *
import sys
def five(work):
    raw=read('five')
    w=raw['w'];r=mixture(w)
    assert len(w)==17 and len(w[0][1])==18 and all(k==r[0] for k in r[10:])
    assert all(abs(v)<1 for v in r)
    assert tuple(F(a,993) for a in [-110,15,128,290,-480,114,-308,39,425,-575])==r[:10]
    table={}
    for p in range(8,18):
        g=raw['forms'][str(p)]
        assert g[6]==g[8]==0 and len(g)==p+10 and all(type(a)==int for a in g)
        v=dot(g,[1,*r[:10],*r[:1]*(p-1)])
        assert v<0
        table[p]=dict(charge=v,slope=sum(abs(x) for x in g[1:]),scaled=v/g[0])
        assert g[0]>0 and table[p]['scaled']<=F(-1,800) and table[p]['slope']<=5*g[0]
        assert F(1999,2000)*table[p]['scaled']+F(1,1000)<0
        (work/('f%d'%p)).write_text(' '.join(map(str,g)))
    x=list(r[:10]);x[5]=x[7]=None
    # Length-three basis laws for the open box. Letters in slot order A,C,B.
    from period import at_length
    basis={}
    for j in range(10):
        for a in [-1,1]:
            y=[F(0)]*10;y[j]=F(a,3)
            result=at_length(y,3)
            assert result['status']=='yes'
            basis[str(j)+('+' if a>0 else '-')]=result['plans']
    save('axes',basis)
    from decide import solve
    controls={}
    for j in (3,4,6,8,9):
        y=x[:];y[j]=None
        a=solve(y)
        assert a['status']=='yes' and 12%a['order']==0
        controls[j]=a
    save('deletions',controls)
    save('fifth',dict(violations=table,target=x,full=r[:10],rows=len(w)))
    print('17 word triples of length 18, all AC offsets, negative target charge from 8 to 17 including:',table[17]['charge'])
if __name__=='__main__':five(Path(sys.argv[1]))
