"""Exact alternating and quadratic embedding into the original actor packet."""
from pathlib import Path
import sys,os,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from ring import *
from core import bank,comb,raw,B,unit,mask,bits,par,lin,span,fold,row
N=len(TAGS)
def gram():
    def test(i,j):
        a,p=divmod(i,N);b,q=divmod(j,N)
        if a==b:return int(p!=q)
        if (b-a)%3==1:return cross(TAGS[p],TAGS[q])
        return cross(TAGS[q],TAGS[p])
    return [mask(j for j in range(3*N)if test(i,j))for i in range(3*N)]
def split(g):
    # Orthogonalize (grade, dual row) by simultaneous row operations
    v=[(unit(i),r) for i,r in enumerate(g)]
    pairs=[];rad=[]
    while v:
        x,f=v.pop()
        j=next((i for i,(y,b) in enumerate(v)if par(f&y)),None)
        if j is None:rad.append(x);continue
        y,b=v.pop(j)
        pairs.append((x,y))
        v=[(z^(par(z&f)*y)^(par(z&b)*x),h^(par(z&f)*b)^(par(z&b)*f))for z,h in v]
    return pairs,rad
def construct():
    g=gram();G=comb(263)
    pairs,rad=split(g);host,none=split(G)
    assert not none and len(host)>len(pairs)+len(rad)
    print('catalogue',len(g),'rank',len(pairs)*2,'radical',len(rad))
    dom=[x for a in pairs for x in a]+rad
    target=[x for a in host[:len(pairs)]for x in a]+[a[0]for a in host[len(pairs):len(pairs)+len(rad)]]
    n,solve=span(dom);assert n==len(g)
    E=[lin(target,solve(unit(i))[1])for i in range(n)]
    w,A,F,H,d=bank()
    toactor=lambda x:mask(raw(i)for i in bits(x))
    Q=[unit(i)|(v&(unit(i)-1)) for i,v in enumerate(H)]
    q=lambda x:par(fold(Q[i]for i in bits(x))&x)
    u,v=host[-1]
    bias=next(toactor(t)for t in [u,v,u^v]if q(toactor(t)))
    E=[toactor(t)for t in E]
    E=[x^(bias*(1-q(x)))for x in E]
    Y=[lin(A,x)for x in E];Yf=[row(x,d)for x in Y]
    assert all(q(x)for x in E)and span(Yf)[0]==len(Y)
    assert g==[mask(j for j,y in enumerate(Y)if par(f&y))for f in Yf]
    # Dual list for compiling the positive/negative comparison gate from turn and other
    _,decoder=span([mask(j for j,f in enumerate(Yf)if f>>i&1) for i in range(2*d+3)])
    dual=[decoder(unit(i))[1]for i in range(n)]
    assert all(mask(j for j,f in enumerate(Yf)if par(x&f))==unit(i)for i,x in enumerate(dual))
    checked=0;profiles=set()
    for k in 'HDP-':
        for col in range(3):
            off=col*N;poff=(col-1)%3*N
            for u,v,guard in rules(k):
                i,j=off+ix[u],off+ix[v]
                actor=E[i]^E[j];profiles.add(actor)
                assert q(actor) and (g[i]^g[j])>>off&((1<<N)-1)==unit(ix[u])^unit(ix[v])
                if guard is not None:
                    z=dual[i]^fold(dual[t]for t in range(poff,poff+N))
                    assert all(par(z&f)for f in Yf[poff:poff+N]) and par(z&(Yf[i]^Yf[j]))
                checked+=1
    print('full payload pairing',n*n,'rule instances',checked,'distinct displacement profiles',len(profiles))
    print('charge one on all tags and displacement actors, rank of comparison profiles',len(Y))
    return dict(tags=TAGS,gram=[hex(x) for x in g],physical=[hex(x)for x in Y],actors=[hex(x)for x in E],dual=[hex(x)for x in dual])
if __name__=='__main__':
    f=Path('embedding.json')
    s=json.dumps(construct(),separators=(',',':'))+'\n'
    if '--write'in sys.argv:f.write_text(s)
    assert f.read_text()==s
